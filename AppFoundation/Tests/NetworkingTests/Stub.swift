//
//  Stub.swift
//  NetworkingTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

enum Stub: Sendable {
    case response(status: Int, body: String)
    case failure(URLError.Code)
}
