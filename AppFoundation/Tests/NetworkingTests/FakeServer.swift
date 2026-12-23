//
//  FakeServer.swift
//  NetworkingTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Networking

struct FakeServer {
    struct Greeting: Decodable, Equatable, Sendable {
        let message: String
    }

    let host = "\(UUID().uuidString.lowercased()).test"

    init(_ stubs: Stub...) {
        StubURLProtocol.serve(stubs, on: host)
    }

    var client: URLSessionClient {
        return URLSessionClient(host: host, session: StubURLProtocol.makeSession())
    }

    var requests: [URLRequest] {
        return StubURLProtocol.requests(on: host)
    }
}
