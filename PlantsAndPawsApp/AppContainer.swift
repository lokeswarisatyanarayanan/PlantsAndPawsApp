//
//  AppContainer.swift
//  PlantsAndPawsApp
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Data
import Domain
import ExampleFeature
import Foundation
import Storage

final class AppContainer {
    let settings: SettingsStore
    let featureFlags: FeatureFlags
    let analytics: any Analytics

    private let environment: AppEnvironment
    private let items: any Repository<Item>

    init(environment: AppEnvironment, arguments: [String] = ProcessInfo.processInfo.arguments) {
        let mockBehaviour = MockBehaviour(arguments: arguments)
        self.environment = environment
        self.items = ItemMemoryRepository(behaviour: mockBehaviour)
        self.settings = SettingsStore(defaults: .standard)
        self.featureFlags = environment.featureFlags
        self.analytics = NoAnalytics()
    }

    func makeExampleViewModel() -> ExampleViewModel {
        return ExampleViewModel(dependencies: makeExampleDependencies())
    }

    func makeExampleDetailViewModel(id: UUID) -> ExampleDetailViewModel {
        return ExampleDetailViewModel(id: id, dependencies: makeExampleDependencies())
    }

    private func makeExampleDependencies() -> ExampleDependencies {
        return ExampleDependencies(
            items: items,
            now: {
                return Date()
            },
            makeID: {
                return UUID()
            }
        )
    }
}
