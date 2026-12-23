//
//  ItemSamples.swift
//  DataTests
//
//  Created by Sindhu on 23/12/26.
//

import Domain
import Foundation

enum ItemSamples {
    static let apple = Item(id: UUID(), title: "Apple", createdAt: Date(timeIntervalSince1970: 100))
    static let banana = Item(id: UUID(), title: "banana", createdAt: Date(timeIntervalSince1970: 300))
    static let cherry = Item(id: UUID(), title: "Cherry 10", createdAt: Date(timeIntervalSince1970: 200))
    static let cherryTwo = Item(id: UUID(), title: "Cherry 2", createdAt: Date(timeIntervalSince1970: 400))

    static let all = [apple, banana, cherry, cherryTwo]

    static let queries: [ItemQuery] = [
        ItemQuery(),
        ItemQuery(sort: .title),
        ItemQuery(filter: .id(cherry.id)),
        ItemQuery(filter: .id(UUID())),
        ItemQuery(filter: .titleContains("an")),
        ItemQuery(filter: .titleContains("CHERRY"), sort: .title),
        ItemQuery(filter: .titleContains("zzz")),
        ItemQuery(limit: 2),
        ItemQuery(sort: .title, limit: 3),
        ItemQuery(limit: 0),
        ItemQuery(limit: -1),
        ItemQuery(limit: 10),
    ]
}
