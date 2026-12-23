//
//  AuthenticatedClient.swift
//  Networking
//
//  Created by Sindhu on 23/12/26.
//

public struct AuthenticatedClient: HTTPClient {
    private let client: any HTTPClient
    private let token: @Sendable () async -> String?

    public init(wrapping client: any HTTPClient, token: @escaping @Sendable () async -> String?) {
        self.client = client
        self.token = token
    }

    public func send<Response>(_ request: Request<Response>) async throws(NetworkError) -> Response {
        var authenticated = request
        if let token = await token() {
            authenticated.headers["Authorization"] = "Bearer \(token)"
        }
        return try await client.send(authenticated)
    }
}
