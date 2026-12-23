//
//  ItemRepositoryTests.swift
//  DataTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Data
import Domain
import Foundation
import Testing

@MainActor
struct ItemRepositoryTests {
    private func makeRepository(with items: [Item] = []) async throws -> any Repository<Item> {
        let repository = ItemMemoryRepository()
        for item in items {
            try await repository.save(item)
        }
        return repository
    }

    @Test(arguments: ItemSamples.queries)
    func queriesMatchTheDomainRules(query: ItemQuery) async throws {
        let repository = try await makeRepository(with: ItemSamples.all)

        let fetched = try await repository.fetch(query)

        #expect(fetched == query.apply(to: ItemSamples.all))
    }

    @Test func savingTwiceUpdates() async throws {
        let repository = try await makeRepository(with: [ItemSamples.apple])
        var renamed = ItemSamples.apple
        renamed.title = "Apricot"

        try await repository.save(renamed)

        #expect(try await repository.fetch(ItemQuery()) == [renamed])
    }

    @Test func deleteRemovesOnlyThatItem() async throws {
        let repository = try await makeRepository(with: [ItemSamples.apple, ItemSamples.banana])

        try await repository.delete(id: ItemSamples.apple.id)

        #expect(try await repository.fetch(ItemQuery()) == [ItemSamples.banana])
    }

    @Test func changesStayLiveAfterEverySaveAndDelete() async throws {
        let repository = try await makeRepository()
        var iterator = repository.changes(ItemQuery(sort: .title)).makeAsyncIterator()

        let initial = try await iterator.next()
        try await repository.save(ItemSamples.banana)
        let afterFirstSave = try await iterator.next()
        try await repository.save(ItemSamples.apple)
        let afterSecondSave = try await iterator.next()
        try await repository.delete(id: ItemSamples.banana.id)
        let afterDelete = try await iterator.next()

        #expect(initial == [])
        #expect(afterFirstSave == [ItemSamples.banana])
        #expect(afterSecondSave == [ItemSamples.apple, ItemSamples.banana])
        #expect(afterDelete == [ItemSamples.apple])
    }
}
