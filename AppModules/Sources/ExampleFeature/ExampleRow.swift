//
//  ExampleRow.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import Domain
import Foundation

nonisolated public struct ExampleRow: Identifiable, Equatable, Sendable {
    public let id: UUID
    public let title: String
    public let subtitle: String

    public init(id: UUID, title: String, subtitle: String) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
    }

    init(item: Item) {
        self.id = item.id
        self.title = item.title
        self.subtitle = item.createdAt.formatted(date: .abbreviated, time: .shortened)
    }
}
