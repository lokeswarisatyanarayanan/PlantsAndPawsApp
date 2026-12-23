//
//  RetryingClientTests.swift
//  NetworkingTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Networking
import Testing

struct RetryingClientTests {
    typealias Greeting = FakeServer.Greeting

    private let good = Stub.response(status: 200, body: #"{"message":"hello"}"#)

    private func retrying(_ server: FakeServer, recorder: DelayRecorder = DelayRecorder()) -> RetryingClient {
        return RetryingClient(wrapping: server.client, maximumAttempts: 3, firstDelay: .milliseconds(100)) { delay in
            recorder.record(delay)
        }
    }

    @Test func retriesAGetWithAGrowingDelay() async throws {
        let server = FakeServer(.failure(.notConnectedToInternet), .response(status: 503, body: ""), good)
        let recorder = DelayRecorder()

        let greeting = try await retrying(server, recorder: recorder).send(Request<Greeting>(path: "/greeting"))

        #expect(greeting == Greeting(message: "hello"))
        #expect(server.requests.count == 3)
        #expect(recorder.delays == [.milliseconds(100), .milliseconds(200)])
    }

    @Test func stopsAtTheLimit() async {
        let server = FakeServer(.failure(.timedOut))

        await #expect(throws: NetworkError.unreachable) {
            try await retrying(server).send(Request<Greeting>(path: "/greeting"))
        }
        #expect(server.requests.count == 3)
    }

    @Test func neverRetriesAPost() async {
        let server = FakeServer(.failure(.timedOut), good)
        let request = Request<Greeting>(path: "/greeting", method: .post(body: Data("{}".utf8)))

        await #expect(throws: NetworkError.unreachable) {
            try await retrying(server).send(request)
        }
        #expect(server.requests.count == 1)
    }

    @Test(arguments: [400, 404])
    func neverRetriesAClientError(status: Int) async {
        let server = FakeServer(.response(status: status, body: ""), good)

        await #expect(throws: NetworkError.badStatus(status)) {
            try await retrying(server).send(Request<Greeting>(path: "/greeting"))
        }
        #expect(server.requests.count == 1)
    }
}
