//
//  ExampleAction.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

nonisolated public enum ExampleAction: Equatable, Sendable {
    case observe
    case retry
    case add(title: String)
    case delete(id: UUID)
    case alertDismissed
}
