//
//  ExampleViewModel.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Domain
import FeatureKit
import Foundation
import Observation
import os

@Observable
public final class ExampleViewModel: ViewModel {
    public private(set) var state = ExampleViewState()

    private static let mostRows = 200

    private let dependencies: ExampleDependencies
    private let titleRule = ItemTitleRule()
    private let logger = Log.logger(category: "Example")
    private let signposter = Log.signposter(category: "Example")
    private var isObserving = false
    private var deleting: Set<UUID> = []

    public init(dependencies: ExampleDependencies) {
        self.dependencies = dependencies
    }

    public func send(_ action: ExampleAction) async {
        switch action {
        case .observe:
            await observe()
        case .retry:
            retry()
        case .add(let title):
            await add(title: title)
        case .delete(let id):
            await delete(id: id)
        case .alertDismissed:
            state.alert = nil
        }
    }

    private func observe() async {
        guard !isObserving else {
            return
        }
        isObserving = true
        defer {
            isObserving = false
        }
        logger.info("Observing items")
        do {
            for try await items in dependencies.items.changes(ItemQuery(sort: .newestFirst, limit: Self.mostRows)) {
                state.list = .loaded(
                    items.map { item in
                        return ExampleRow(item: item)
                    }
                )
            }
        } catch {
            guard !isCancellation(error) else {
                return
            }
            logger.error("Observing items failed: \(String(describing: error), privacy: .public)")
            state.list = .failed(ErrorText.message(for: error))
        }
    }

    private func retry() {
        state.list = .loading
        state.loadAttempt += 1
    }

    private func add(title: String) async {
        guard !state.isSaving else {
            return
        }
        let validTitle: String
        do {
            validTitle = try titleRule.validated(title)
        } catch {
            state.alert = ExampleAlert(message: ErrorText.message(for: error))
            return
        }
        state.isSaving = true
        let interval = signposter.beginInterval("AddItem")
        defer {
            signposter.endInterval("AddItem", interval)
            state.isSaving = false
        }
        let item = Item(id: dependencies.makeID(), title: validTitle, createdAt: dependencies.now())
        do {
            try await dependencies.items.save(item)
            logger.notice("Saved an item")
        } catch {
            guard !isCancellation(error) else {
                return
            }
            logger.error("Saving an item failed: \(String(describing: error), privacy: .public)")
            state.alert = ExampleAlert(message: ErrorText.message(for: error))
        }
    }

    private func delete(id: UUID) async {
        guard !deleting.contains(id) else {
            return
        }
        deleting.insert(id)
        defer {
            deleting.remove(id)
        }
        do {
            try await dependencies.items.delete(id: id)
            logger.notice("Deleted an item")
        } catch {
            guard !isCancellation(error) else {
                return
            }
            logger.error("Deleting an item failed: \(String(describing: error), privacy: .public)")
            state.alert = ExampleAlert(message: ErrorText.message(for: error))
        }
    }

    private func isCancellation(_ error: any Error) -> Bool {
        return error is CancellationError || Task.isCancelled
    }
}
