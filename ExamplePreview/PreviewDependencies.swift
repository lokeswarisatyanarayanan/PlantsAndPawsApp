//
//  PreviewDependencies.swift
//  ExamplePreview
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Domain
import ExampleFeature
import Foundation
import TestSupport

enum PreviewDependencies {
    static var sampleItems: [Item] {
        let now = Date()
        return [
            Item(id: UUID(), title: PreviewWords.firstItem, createdAt: now),
            Item(id: UUID(), title: PreviewWords.secondItem, createdAt: now.addingTimeInterval(-3_600)),
            Item(id: UUID(), title: PreviewWords.thirdItem, createdAt: now.addingTimeInterval(-86_400)),
        ]
    }

    static func make(items: [Item], failure: (any Error)? = nil) -> ExampleDependencies {
        let repository = InMemoryRepository<Item>(entities: items) { query, items in
            return query.apply(to: items)
        }
        if let failure {
            repository.fail(with: failure)
        }
        return ExampleDependencies(
            items: repository,
            now: {
                return Date()
            },
            makeID: {
                return UUID()
            }
        )
    }
}
