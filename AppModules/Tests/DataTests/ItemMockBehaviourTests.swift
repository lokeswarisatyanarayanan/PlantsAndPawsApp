//
//  ItemMockBehaviourTests.swift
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
struct ItemMockBehaviourTests {
    private static let shortDelay: Duration = .milliseconds(60)

    private func makeRepository(_ behaviour: MockBehaviour) -> ItemMemoryRepository {
        return ItemMemoryRepository(items: ItemSamples.all, behaviour: behaviour, delay: Self.shortDelay)
    }

    private func firstChange(from repository: ItemMemoryRepository) async throws -> [Item]? {
        for try await items in repository.changes(ItemQuery()) {
            return items
        }
        return nil
    }

    @Test(arguments: MockBehaviour.allCases)
    func theLaunchArgumentPicksTheBehaviour(behaviour: MockBehaviour) {
        let arguments = ["PlantsAndPawsApp", MockBehaviour.launchArgument, behaviour.rawValue]

        let picked = MockBehaviour(arguments: arguments)

        #expect(picked == behaviour)
    }

    @Test(arguments: [["PlantsAndPawsApp"], ["PlantsAndPawsApp", "-mock"], ["PlantsAndPawsApp", "-mock", "sideways"]])
    func aMissingOrUnknownArgumentMeansNormal(arguments: [String]) {
        let picked = MockBehaviour(arguments: arguments)

        #expect(picked == .normal)
    }

    @Test func normalAnswersWithItsItems() async throws {
        let repository = makeRepository(.normal)

        let fetched = try await repository.fetch(ItemQuery())

        #expect(fetched == ItemQuery().apply(to: ItemSamples.all))
    }

    @Test func slowWaitsBeforeAnswering() async throws {
        let repository = makeRepository(.slow)
        let clock = ContinuousClock()

        let start = clock.now
        let fetched = try await repository.fetch(ItemQuery())
        let waited = clock.now - start

        #expect(waited >= Self.shortDelay)
        #expect(fetched.count == ItemSamples.all.count)
    }

    @Test func slowWaitsBeforeTheFirstChange() async throws {
        let repository = makeRepository(.slow)
        let clock = ContinuousClock()

        let start = clock.now
        let items = try await firstChange(from: repository)
        let waited = clock.now - start

        #expect(waited >= Self.shortDelay)
        #expect(items?.count == ItemSamples.all.count)
    }

    @Test func offlineFailsEveryCallAsOffline() async {
        let repository = makeRepository(.offline)

        await #expect(throws: AppError.offline) {
            try await repository.fetch(ItemQuery())
        }
        await #expect(throws: AppError.offline) {
            try await repository.save(ItemSamples.apple)
        }
        await #expect(throws: AppError.offline) {
            try await repository.delete(id: ItemSamples.apple.id)
        }
        await #expect(throws: AppError.offline) {
            try await firstChange(from: repository)
        }
    }

    @Test func failingFailsEveryCallAsTheServer() async {
        let repository = makeRepository(.failing)

        await #expect(throws: AppError.unreachable) {
            try await repository.fetch(ItemQuery())
        }
        await #expect(throws: AppError.unreachable) {
            try await repository.save(ItemSamples.apple)
        }
        await #expect(throws: AppError.unreachable) {
            try await repository.delete(id: ItemSamples.apple.id)
        }
        await #expect(throws: AppError.unreachable) {
            try await firstChange(from: repository)
        }
    }

    @Test func emptyStartsWithNothingAndStillSaves() async throws {
        let repository = makeRepository(.empty)

        let before = try await repository.fetch(ItemQuery())
        try await repository.save(ItemSamples.apple)
        let after = try await repository.fetch(ItemQuery())

        #expect(before.isEmpty)
        #expect(after == [ItemSamples.apple])
    }
}
