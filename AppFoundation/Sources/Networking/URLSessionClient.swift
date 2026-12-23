//
//  URLSessionClient.swift
//  Networking
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

public struct URLSessionClient: HTTPClient {
    private let host: String
    private let session: URLSession

    public init(host: String, session: URLSession) {
        self.host = host
        self.session = session
    }

    public func send<Response>(_ request: Request<Response>) async throws(NetworkError) -> Response {
        let urlRequest = try urlRequest(for: request)
        let (data, response) = try await load(urlRequest)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.unreachable
        }
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkError.badStatus(httpResponse.statusCode)
        }
        return try await decode(Response.self, from: data)
    }

    private func urlRequest<Response>(for request: Request<Response>) throws(NetworkError) -> URLRequest {
        guard request.path.hasPrefix("/") else {
            throw NetworkError.invalidRequest
        }
        var components = URLComponents()
        components.scheme = "https"
        components.host = host
        components.path = request.path
        if !request.method.queryItems.isEmpty {
            components.queryItems = request.method.queryItems
        }
        guard let url = components.url, !host.isEmpty else {
            throw NetworkError.invalidRequest
        }
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.name
        urlRequest.httpBody = request.method.body
        if request.method.body != nil {
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        for (field, value) in request.headers {
            urlRequest.setValue(value, forHTTPHeaderField: field)
        }
        return urlRequest
    }

    private func load(_ urlRequest: URLRequest) async throws(NetworkError) -> (Data, URLResponse) {
        do {
            return try await session.data(for: urlRequest)
        } catch let error as URLError {
            throw networkError(for: error.code)
        } catch is CancellationError {
            throw NetworkError.cancelled
        } catch {
            throw NetworkError.unreachable
        }
    }

    private func networkError(for code: URLError.Code) -> NetworkError {
        switch code {
        case .cancelled:
            return NetworkError.cancelled
        case .notConnectedToInternet, .networkConnectionLost, .dataNotAllowed, .internationalRoamingOff:
            return NetworkError.offline
        default:
            return NetworkError.unreachable
        }
    }

    @concurrent
    private func decode<Response: Decodable & Sendable>(
        _ type: Response.Type,
        from data: Data
    ) async throws(NetworkError) -> Response {
        do {
            return try JSONDecoder().decode(type, from: data)
        } catch {
            throw NetworkError.unreadable
        }
    }
}
