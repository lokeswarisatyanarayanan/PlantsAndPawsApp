//
//  ItemQueryTests.swift
//  DomainTests
//
//  Created by Sindhu on 23/12/26.
//

import Domain
import Foundation
import Testing

struct ItemQueryTests {
    private let apple = Item(id: UUID(), title: "Apple", createdAt: Date(timeIntervalSince1970: 100))
    private let banana = Item(id: UUID(), title: "banana", createdAt: Date(timeIntervalSince1970: 300))
    private let cherry = Item(id: UUID(), title: "Cherry 10", createdAt: Date(timeIntervalSince1970: 200))

    private var items: [Item] {
        return [apple, banana, cherry]
    }

    @Test func defaultQueryReturnsNewestFirst() {
        #expect(ItemQuery().apply(to: items) == [banana, cherry, apple])
    }

    @Test func sortsByTitleIgnoringCase() {
        #expect(ItemQuery(sort: .title).apply(to: items) == [apple, banana, cherry])
    }

    @Test func filtersById() {
        #expect(ItemQuery(filter: .id(cherry.id)).apply(to: items) == [cherry])
    }

    @Test(arguments: [("an", 1), ("AN", 1), ("e", 2), ("zzz", 0)])
    func filtersByTitle(text: String, expectedCount: Int) {
        #expect(ItemQuery(filter: .titleContains(text)).apply(to: items).count == expectedCount)
    }

    @Test(arguments: [(0, 0), (2, 2), (10, 3), (-1, 0)])
    func limits(limit: Int, expectedCount: Int) {
        #expect(ItemQuery(limit: limit).apply(to: items).count == expectedCount)
    }
}
