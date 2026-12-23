//
//  ExampleAlert.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

nonisolated public struct ExampleAlert: Equatable, Sendable {
    public let message: String

    public init(message: String) {
        self.message = message
    }
}
