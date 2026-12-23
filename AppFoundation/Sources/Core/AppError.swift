//
//  AppError.swift
//  Core
//
//  Created by Sindhu on 23/12/26.
//

public enum AppError: Error, Equatable, Sendable {
    case offline
    case unreachable
    case storage
    case unexpected
}
