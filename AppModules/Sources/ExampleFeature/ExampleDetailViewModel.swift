//
//  ExampleDetailViewModel.swift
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
public final class ExampleDetailViewModel: ViewModel {
    public private(set) var state: Loadable<ExampleRow> = .loading

    private let id: UUID
    private let dependencies: ExampleDependencies
    private let logger = Log.logger(category: "Example")
    private var isLoading = false

    public init(id: UUID, dependencies: ExampleDependencies) {
        self.id = id
        self.dependencies = dependencies
    }

    public func send(_ action: ExampleDetailAction) async {
        switch action {
        case .load:
            await load()
        }
    }

    private func load() async {
        guard !isLoading else {
            return
        }
        isLoading = true
        state = .loading
        defer {
            isLoading = false
        }
        do {
            let items = try await dependencies.items.fetch(ItemQuery(filter: .id(id), limit: 1))
            if let item = items.first {
                state = .loaded(ExampleRow(item: item))
            } else {
                state = .failed(String(localized: "example.detail.missing", bundle: .module))
            }
        } catch {
            guard !(error is CancellationError), !Task.isCancelled else {
                return
            }
            logger.error("Loading an item failed: \(String(describing: error), privacy: .public)")
            state = .failed(ErrorText.message(for: error))
        }
    }
}
