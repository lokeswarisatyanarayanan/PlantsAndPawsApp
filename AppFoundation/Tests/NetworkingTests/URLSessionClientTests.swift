//
//  URLSessionClientTests.swift
//  NetworkingTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Networking
import Testing

struct URLSessionClientTests {
    typealias Greeting = FakeServer.Greeting

    @Test func goodResponseDecodes() async throws {
        let server = FakeServer(.response(status: 200, body: #"{"message":"hello"}"#))

        let greeting = try await server.client.send(Request<Greeting>(path: "/greeting"))

        #expect(greeting == Greeting(message: "hello"))
    }

    @Test func getSendsQueryItemsAndNoBody() async throws {
        let server = FakeServer(.response(status: 200, body: #"{"message":"hello"}"#))
        let request = Request<Greeting>(
            path: "/greeting", method: .get(query: [URLQueryItem(name: "page", value: "2")]))

        _ = try await server.client.send(request)

        let sent = try #require(server.requests.first)
        #expect(sent.url?.absoluteString == "https://\(server.host)/greeting?page=2")
        #expect(sent.httpMethod == "GET")
        #expect(sent.value(forHTTPHeaderField: "Content-Type") == nil)
    }

    @Test func postSendsJSONHeadersAndCustomHeaders() async throws {
        let server = FakeServer(.response(status: 201, body: #"{"message":"created"}"#))
        let request = Request<Greeting>(
            path: "/greeting", method: .post(body: Data("{}".utf8)), headers: ["X-Trace": "1"])

        _ = try await server.client.send(request)

        let sent = try #require(server.requests.first)
        #expect(sent.httpMethod == "POST")
        #expect(sent.value(forHTTPHeaderField: "Content-Type") == "application/json")
        #expect(sent.value(forHTTPHeaderField: "X-Trace") == "1")
    }

    @Test(arguments: [400, 401, 404, 500, 503])
    func badStatusIsReported(status: Int) async {
        let server = FakeServer(.response(status: status, body: ""))

        await #expect(throws: NetworkError.badStatus(status)) {
            try await server.client.send(Request<Greeting>(path: "/greeting"))
        }
    }

    @Test func unreadableBodyIsReported() async {
        let server = FakeServer(.response(status: 200, body: "not json"))

        await #expect(throws: NetworkError.unreadable) {
            try await server.client.send(Request<Greeting>(path: "/greeting"))
        }
    }

    @Test(arguments: [
        (URLError.Code.notConnectedToInternet, NetworkError.offline),
        (URLError.Code.networkConnectionLost, NetworkError.offline),
        (URLError.Code.timedOut, NetworkError.unreachable),
        (URLError.Code.cannotFindHost, NetworkError.unreachable),
        (URLError.Code.cancelled, NetworkError.cancelled),
    ])
    func transportFailuresAreMapped(code: URLError.Code, expected: NetworkError) async {
        let server = FakeServer(.failure(code))

        await #expect(throws: expected) {
            try await server.client.send(Request<Greeting>(path: "/greeting"))
        }
    }

    @Test func pathWithoutLeadingSlashIsInvalid() async {
        let server = FakeServer(.response(status: 200, body: "{}"))

        await #expect(throws: NetworkError.invalidRequest) {
            try await server.client.send(Request<Greeting>(path: "greeting"))
        }
        #expect(server.requests.isEmpty)
    }
}
