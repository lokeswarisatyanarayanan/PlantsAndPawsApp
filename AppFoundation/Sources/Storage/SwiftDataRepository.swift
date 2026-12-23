//
//  SwiftDataRepository.swift
//  Storage
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Foundation
import Observation
import SwiftData
import os

@MainActor
public final class SwiftDataRepository<Entity: Storable, Record: PersistentModel>: Repository {
    private let container: ModelContainer
    private let context: ModelContext
    private let descriptorForQuery: (Entity.Query) -> FetchDescriptor<Record>
    private let descriptorForID: (Entity.ID) -> FetchDescriptor<Record>
    private let entityFromRecord: (Record) -> Entity
    private let recordFromEntity: (Entity) -> Record
    private let copyEntityIntoRecord: (Record, Entity) -> Void
    private let logger = Log.logger(category: "Storage")

    public init(
        container: ModelContainer,
        fetching descriptorForQuery: @escaping (Entity.Query) -> FetchDescriptor<Record>,
        finding descriptorForID: @escaping (Entity.ID) -> FetchDescriptor<Record>,
        reading entityFromRecord: @escaping (Record) -> Entity,
        creating recordFromEntity: @escaping (Entity) -> Record,
        updating copyEntityIntoRecord: @escaping (Record, Entity) -> Void
    ) {
        self.container = container
        self.context = container.mainContext
        self.descriptorForQuery = descriptorForQuery
        self.descriptorForID = descriptorForID
        self.entityFromRecord = entityFromRecord
        self.recordFromEntity = recordFromEntity
        self.copyEntityIntoRecord = copyEntityIntoRecord
    }

    public func fetch(_ query: Entity.Query) async throws -> [Entity] {
        do {
            return try context.fetch(descriptorForQuery(query)).map(entityFromRecord)
        } catch {
            throw storageError(from: error, during: "fetch")
        }
    }

    public func save(_ entity: Entity) async throws {
        do {
            var matching = descriptorForID(entity.id)
            matching.fetchLimit = 1
            if let existing = try context.fetch(matching).first {
                copyEntityIntoRecord(existing, entity)
            } else {
                context.insert(recordFromEntity(entity))
            }
            try context.save()
        } catch {
            context.rollback()
            throw storageError(from: error, during: "save")
        }
    }

    public func delete(id: Entity.ID) async throws {
        do {
            for existing in try context.fetch(descriptorForID(id)) {
                context.delete(existing)
            }
            try context.save()
        } catch {
            context.rollback()
            throw storageError(from: error, during: "delete")
        }
    }

    public func changes(_ query: Entity.Query) -> AsyncThrowingStream<[Entity], any Error> {
        let (stream, continuation) = AsyncThrowingStream<[Entity], any Error>.makeStream()
        let observing = Task { @MainActor in
            do {
                let observer = try ResultsObserver<Record, Never>(
                    fetchDescriptor: descriptorForQuery(query),
                    modelContext: context
                )
                let entityFromRecord = self.entityFromRecord
                let snapshots = Observations { @MainActor in
                    return observer.results.map(entityFromRecord)
                }
                for await snapshot in snapshots {
                    continuation.yield(snapshot)
                }
                continuation.finish()
            } catch {
                continuation.finish(throwing: storageError(from: error, during: "observe"))
            }
        }
        continuation.onTermination = { _ in
            observing.cancel()
        }
        return stream
    }

    private func storageError(from error: any Error, during operation: String) -> AppError {
        logger.error("Storage \(operation, privacy: .public) failed: \(String(describing: error), privacy: .public)")
        return AppError.storage
    }
}
