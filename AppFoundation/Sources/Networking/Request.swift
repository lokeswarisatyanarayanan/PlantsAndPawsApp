//
//  Request.swift
//  Networking
//
//  Created by Sindhu on 23/12/26.
//

public struct Request<Response: Decodable & Sendable>: Sendable {
    public let path: String
    public let method: HTTPMethod
    public var headers: [String: String]

    public init(path: String, method: HTTPMethod = .get(), headers: [String: String] = [:]) {
        self.path = path
        self.method = method
        self.headers = headers
    }
}
