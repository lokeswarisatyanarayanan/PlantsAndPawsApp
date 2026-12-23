//
//  KeychainError.swift
//  Storage
//
//  Created by Sindhu on 23/12/26.
//

public enum KeychainError: Error, Equatable, Sendable {
    case unexpectedStatus(Int32)
}
