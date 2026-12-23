//
//  ItemMemoryRepository.swift
//  Data
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Domain
import Foundation

@MainActor
public final class ItemMemoryRepository: Repository {
    private var items: [Item]
    private let liveUpdates = ItemLiveUpdates()
    private let behaviour: MockBehaviour
    private let delay: Duration

    public init(items: [Item] = [], behaviour: MockBehaviour = .normal, delay: Duration = MockBehaviour.slowDelay) {
        self.items = behaviour == .empty ? [] : items
        self.behaviour = behaviour
        self.delay = delay
    }

    public func fetch(_ query: ItemQuery) async throws -> [Item] {
        try await waitIfSlow()
        try failIfBroken()
        return query.apply(to: items)
    }

    public func save(_ item: Item) async throws {
        try await waitIfSlow()
        try failIfBroken()
        let existingIndex = items.firstIndex { existing in
            return existing.id == item.id
        }
        if let existingIndex {
            items[existingIndex] = item
        } else {
            items.append(item)
        }
        liveUpdates.send(items)
    }

    public func delete(id: UUID) async throws {
        try await waitIfSlow()
        try failIfBroken()
        items.removeAll { existing in
            return existing.id == id
        }
        liveUpdates.send(items)
    }

    public func changes(_ query: ItemQuery) -> AsyncThrowingStream<[Item], any Error> {
        let listener = ItemListener(query: query)
        if let failure = behaviour.failure {
            listener.finish(with: failure)
        } else if behaviour == .slow {
            startLater(listener)
        } else {
            liveUpdates.start(listener, with: items)
        }
        return listener.stream
    }

    private func waitIfSlow() async throws {
        guard behaviour == .slow else {
            return
        }
        try await Task.sleep(for: delay)
    }

    private func failIfBroken() throws {
        if let failure = behaviour.failure {
            throw failure
        }
    }

    private func startLater(_ listener: ItemListener) {
        Task {
            try? await Task.sleep(for: delay)
            liveUpdates.start(listener, with: items)
        }
    }
}
