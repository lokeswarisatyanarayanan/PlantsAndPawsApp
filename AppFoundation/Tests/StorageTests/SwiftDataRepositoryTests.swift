//
//  SwiftDataRepositoryTests.swift
//  StorageTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Foundation
import Storage
import SwiftData
import Testing

@MainActor
struct SwiftDataRepositoryTests {
    private func makeRepository() throws -> SwiftDataRepository<Note, NoteRecord> {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: NoteRecord.self, configurations: configuration)
        return SwiftDataRepository(
            container: container,
            fetching: { query in
                var descriptor = FetchDescriptor<NoteRecord>(sortBy: [SortDescriptor(\NoteRecord.number)])
                descriptor.fetchLimit = query.limit
                return descriptor
            },
            finding: { id in
                return FetchDescriptor<NoteRecord>(
                    predicate: #Predicate<NoteRecord> { record in
                        return record.number == id
                    }
                )
            },
            reading: { record in
                return Note(id: record.number, text: record.text)
            },
            creating: { note in
                return NoteRecord(number: note.id, text: note.text)
            },
            updating: { record, note in
                record.text = note.text
            }
        )
    }

    @Test func keepsItsDatabaseAliveOnItsOwn() async throws {
        let repository = try makeRepository()

        try await repository.save(Note(id: 1, text: "kept"))

        #expect(try await repository.fetch(Note.Query()).count == 1)
    }

    @Test func savingTwiceUpdates() async throws {
        let repository = try makeRepository()

        try await repository.save(Note(id: 1, text: "first"))
        try await repository.save(Note(id: 1, text: "second"))

        #expect(try await repository.fetch(Note.Query()) == [Note(id: 1, text: "second")])
    }

    @Test func fetchSortsAndLimitsInTheDatabase() async throws {
        let repository = try makeRepository()
        for number in [3, 1, 2] {
            try await repository.save(Note(id: number, text: "note \(number)"))
        }

        let notes = try await repository.fetch(Note.Query(limit: 2))

        #expect(
            notes.map { note in
                return note.id
            } == [1, 2]
        )
    }

    @Test func deleteRemoves() async throws {
        let repository = try makeRepository()
        try await repository.save(Note(id: 1, text: "a"))

        try await repository.delete(id: 1)

        #expect(try await repository.fetch(Note.Query()).isEmpty)
    }

    @Test func changesEmitsCurrentValueThenEveryUpdate() async throws {
        let repository = try makeRepository()
        try await repository.save(Note(id: 1, text: "a"))
        var iterator = repository.changes(Note.Query()).makeAsyncIterator()

        let initial = try await iterator.next()
        try await repository.save(Note(id: 2, text: "b"))
        let afterSave = try await iterator.next()
        try await repository.delete(id: 1)
        let afterDelete = try await iterator.next()

        #expect(initial == [Note(id: 1, text: "a")])
        #expect(afterSave == [Note(id: 1, text: "a"), Note(id: 2, text: "b")])
        #expect(afterDelete == [Note(id: 2, text: "b")])
    }
}
