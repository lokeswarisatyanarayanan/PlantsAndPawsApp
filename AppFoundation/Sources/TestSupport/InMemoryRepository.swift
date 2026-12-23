//
//  InMemoryRepository.swift
//  TestSupport
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Foundation

@MainActor
public final class InMemoryRepository<Entity: Storable>: Repository {
    private typealias Continuation = AsyncThrowingStream<[Entity], any Error>.Continuation

    private struct Subscriber {
        let query: Entity.Query
        let continuation: Continuation
    }

    private var entities: [Entity]
    private let apply: (Entity.Query, [Entity]) -> [Entity]
    private var subscribers: [UUID: Subscriber] = [:]
    private var failure: (any Error)?
    private var isHoldingSaves = false
    private var heldSaves: [CheckedContinuation<Void, Never>] = []

    public init(entities: [Entity] = [], apply: @escaping (Entity.Query, [Entity]) -> [Entity]) {
        self.entities = entities
        self.apply = apply
    }

    public func fail(with error: any Error) {
        failure = error
        for subscriber in subscribers.values {
            subscriber.continuation.finish(throwing: error)
        }
        subscribers.removeAll()
    }

    public func recover() {
        failure = nil
    }

    public func holdSaves() {
        isHoldingSaves = true
    }

    public func releaseSaves() {
        isHoldingSaves = false
        let waiting = heldSaves
        heldSaves.removeAll()
        for continuation in waiting {
            continuation.resume()
        }
    }

    public func fetch(_ query: Entity.Query) async throws -> [Entity] {
        try throwIfFailing()
        return apply(query, entities)
    }

    public func save(_ entity: Entity) async throws {
        if isHoldingSaves {
            await withCheckedContinuation { continuation in
                heldSaves.append(continuation)
            }
        }
        try throwIfFailing()
        if let index = entities.firstIndex(where: { existing in
            return existing.id == entity.id
        }) {
            entities[index] = entity
        } else {
            entities.append(entity)
        }
        publish()
    }

    public func delete(id: Entity.ID) async throws {
        try throwIfFailing()
        entities.removeAll { existing in
            return existing.id == id
        }
        publish()
    }

    public func changes(_ query: Entity.Query) -> AsyncThrowingStream<[Entity], any Error> {
        let (stream, continuation) = AsyncThrowingStream<[Entity], any Error>.makeStream()
        if let failure {
            continuation.finish(throwing: failure)
            return stream
        }
        let token = UUID()
        subscribers[token] = Subscriber(query: query, continuation: continuation)
        continuation.onTermination = { [weak self] _ in
            Task { @MainActor in
                self?.subscribers[token] = nil
            }
        }
        continuation.yield(apply(query, entities))
        return stream
    }

    private func throwIfFailing() throws {
        if let failure {
            throw failure
        }
    }

    private func publish() {
        for subscriber in subscribers.values {
            subscriber.continuation.yield(apply(subscriber.query, entities))
        }
    }
}
