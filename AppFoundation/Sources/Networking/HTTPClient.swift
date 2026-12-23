//
//  HTTPClient.swift
//  Networking
//
//  Created by Sindhu on 23/12/26.
//

public protocol HTTPClient: Sendable {
    func send<Response>(_ request: Request<Response>) async throws(NetworkError) -> Response
}
