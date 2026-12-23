//
//  AuthenticatedClientTests.swift
//  NetworkingTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Networking
import Testing

struct AuthenticatedClientTests {
    typealias Greeting = FakeServer.Greeting

    @Test func addsTheBearerToken() async throws {
        let server = FakeServer(.response(status: 200, body: #"{"message":"hello"}"#))
        let client = AuthenticatedClient(wrapping: server.client) {
            return "secret"
        }

        _ = try await client.send(Request<Greeting>(path: "/greeting"))

        #expect(server.requests.first?.value(forHTTPHeaderField: "Authorization") == "Bearer secret")
    }

    @Test func sendsNoHeaderWithoutAToken() async throws {
        let server = FakeServer(.response(status: 200, body: #"{"message":"hello"}"#))
        let client = AuthenticatedClient(wrapping: server.client) {
            return nil
        }

        _ = try await client.send(Request<Greeting>(path: "/greeting"))

        #expect(server.requests.first?.value(forHTTPHeaderField: "Authorization") == nil)
    }
}
