//
//  InMemoryRepositoryTests.swift
//  TestSupportTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import TestSupport
import Testing

@MainActor
struct InMemoryRepositoryTests {
    struct Note: Storable {
        struct Query: Sendable {
            var limit: Int?
        }

        let id: Int
        var text: String
    }

    private func makeRepository(_ notes: [Note] = []) -> InMemoryRepository<Note> {
        return InMemoryRepository(entities: notes) { query, notes in
            let sorted = notes.sorted { first, second in
                return first.id < second.id
            }
            return Array(sorted.prefix(query.limit ?? sorted.count))
        }
    }

    @Test func savingTwiceUpdates() async throws {
        let repository = makeRepository()

        try await repository.save(Note(id: 1, text: "first"))
        try await repository.save(Note(id: 1, text: "second"))

        let notes = try await repository.fetch(Note.Query())
        #expect(notes == [Note(id: 1, text: "second")])
    }

    @Test func fetchAppliesTheQuery() async throws {
        let repository = makeRepository([Note(id: 2, text: "b"), Note(id: 1, text: "a"), Note(id: 3, text: "c")])

        let notes = try await repository.fetch(Note.Query(limit: 2))

        #expect(
            notes.map { note in
                return note.id
            } == [1, 2]
        )
    }

    @Test func deleteRemoves() async throws {
        let repository = makeRepository([Note(id: 1, text: "a")])

        try await repository.delete(id: 1)

        #expect(try await repository.fetch(Note.Query()).isEmpty)
    }

    @Test func changesEmitsCurrentValueThenUpdates() async throws {
        let repository = makeRepository([Note(id: 1, text: "a")])
        var iterator = repository.changes(Note.Query()).makeAsyncIterator()

        let initial = try await iterator.next()
        try await repository.save(Note(id: 2, text: "b"))
        let updated = try await iterator.next()

        #expect(initial?.count == 1)
        #expect(updated?.count == 2)
    }

    @Test func failingThrowsEverywhere() async throws {
        let repository = makeRepository()
        repository.fail(with: AppError.storage)

        await #expect(throws: AppError.storage) {
            try await repository.fetch(Note.Query())
        }
        await #expect(throws: AppError.storage) {
            try await repository.save(Note(id: 1, text: "a"))
        }
        await #expect(throws: AppError.storage) {
            var iterator = repository.changes(Note.Query()).makeAsyncIterator()
            _ = try await iterator.next()
        }
    }

    @Test func heldSavesWaitUntilReleased() async throws {
        let repository = makeRepository()
        repository.holdSaves()

        let saving = Task {
            try await repository.save(Note(id: 1, text: "a"))
        }
        await Task.yield()
        #expect(try await repository.fetch(Note.Query()).isEmpty)

        repository.releaseSaves()
        try await saving.value
        #expect(try await repository.fetch(Note.Query()).count == 1)
    }
}
