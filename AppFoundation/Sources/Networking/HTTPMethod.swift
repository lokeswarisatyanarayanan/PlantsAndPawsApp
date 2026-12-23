//
//  HTTPMethod.swift
//  Networking
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

public enum HTTPMethod: Equatable, Sendable {
    case get(query: [URLQueryItem] = [])
    case post(body: Data)
    case put(body: Data)
    case patch(body: Data)
    case delete

    var name: String {
        switch self {
        case .get:
            return "GET"
        case .post:
            return "POST"
        case .put:
            return "PUT"
        case .patch:
            return "PATCH"
        case .delete:
            return "DELETE"
        }
    }

    var queryItems: [URLQueryItem] {
        if case .get(let query) = self {
            return query
        }
        return []
    }

    var body: Data? {
        switch self {
        case .post(let body), .put(let body), .patch(let body):
            return body
        case .get, .delete:
            return nil
        }
    }

    var isSafeToRetry: Bool {
        if case .get = self {
            return true
        }
        return false
    }
}
