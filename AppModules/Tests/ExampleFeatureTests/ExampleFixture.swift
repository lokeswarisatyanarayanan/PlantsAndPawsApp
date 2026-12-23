//
//  ExampleFixture.swift
//  ExampleFeatureTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Domain
import ExampleFeature
import Foundation
import TestSupport

struct ExampleFixture {
    static let date = Date(timeIntervalSince1970: 1_000_000)

    let repository: InMemoryRepository<Item>
    let dependencies: ExampleDependencies

    init(items: [Item] = []) {
        let repository = InMemoryRepository<Item>(entities: items) { query, items in
            return query.apply(to: items)
        }
        self.repository = repository
        self.dependencies = ExampleDependencies(
            items: repository,
            now: {
                return ExampleFixture.date
            },
            makeID: {
                return UUID()
            }
        )
    }

    static func item(_ title: String, age: TimeInterval = 0) -> Item {
        return Item(id: UUID(), title: title, createdAt: date.addingTimeInterval(-age))
    }

    static func waitUntil(_ condition: () -> Bool) async {
        var attempts = 0
        while !condition() && attempts < 10_000 {
            attempts += 1
            await Task.yield()
        }
    }
}
