//
//  StubURLProtocol.swift
//  NetworkingTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Synchronization

final class StubURLProtocol: URLProtocol {
    struct Server {
        var stubs: [Stub]
        var received: [URLRequest] = []
    }

    private static let servers = Mutex<[String: Server]>([:])

    static func makeSession() -> URLSession {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubURLProtocol.self]
        return URLSession(configuration: configuration)
    }

    static func serve(_ stubs: [Stub], on host: String) {
        servers.withLock { servers in
            servers[host] = Server(stubs: stubs)
        }
    }

    static func requests(on host: String) -> [URLRequest] {
        return servers.withLock { servers in
            return servers[host]?.received ?? []
        }
    }

    private static func nextStub(for request: URLRequest) -> Stub? {
        guard let host = request.url?.host() else {
            return nil
        }
        return servers.withLock { servers in
            guard var server = servers[host], let stub = server.stubs.first else {
                return nil
            }
            server.received.append(request)
            if server.stubs.count > 1 {
                server.stubs.removeFirst()
            }
            servers[host] = server
            return stub
        }
    }

    override class func canInit(with request: URLRequest) -> Bool {
        return true
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        return request
    }

    override func startLoading() {
        guard let url = request.url, let stub = StubURLProtocol.nextStub(for: request) else {
            client?.urlProtocol(self, didFailWithError: URLError(.unsupportedURL))
            return
        }
        switch stub {
        case .failure(let code):
            client?.urlProtocol(self, didFailWithError: URLError(code))
        case .response(let status, let body):
            guard let response = HTTPURLResponse(url: url, statusCode: status, httpVersion: nil, headerFields: nil)
            else {
                client?.urlProtocol(self, didFailWithError: URLError(.badServerResponse))
                return
            }
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: Data(body.utf8))
            client?.urlProtocolDidFinishLoading(self)
        }
    }

    override func stopLoading() {}
}
