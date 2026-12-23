//
//  NetworkError.swift
//  Networking
//
//  Created by Sindhu on 23/12/26.
//

public enum NetworkError: Error, Equatable, Sendable {
    case invalidRequest
    case offline
    case cancelled
    case unreachable
    case badStatus(Int)
    case unreadable
}
