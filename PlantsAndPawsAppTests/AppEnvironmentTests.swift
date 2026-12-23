//
//  AppEnvironmentTests.swift
//  PlantsAndPawsAppTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Testing

@testable import PlantsAndPawsApp

struct AppEnvironmentTests {
    @Test func readsEveryValue() {
        let info: [String: Any] = [
            "AppEnvironment": "dev",
            "APIHost": "api.example.com",
            "AppURLScheme": "plantsandpaws-dev",
            "FeatureFlags": "alpha beta",
        ]

        let environment = AppEnvironment(info: info)

        #expect(environment.name == .dev)
        #expect(environment.apiHost == "api.example.com")
        #expect(environment.urlScheme == "plantsandpaws-dev")
        #expect(environment.featureFlags.isEnabled("alpha"))
        #expect(environment.featureFlags.isEnabled("beta"))
    }

    @Test func missingOrEmptyValuesFallBackSafely() {
        let environment = AppEnvironment(info: ["APIHost": "", "AppEnvironment": "staging"])

        #expect(environment.name == .prod)
        #expect(environment.apiHost == nil)
        #expect(environment.urlScheme == nil)
        #expect(environment.featureFlags == FeatureFlags())
    }

    @Test func theBuiltAppCarriesItsEnvironment() {
        let environment = AppEnvironment.current

        #expect(environment.name == .dev)
        #expect(environment.urlScheme == "plantsandpaws-dev")
        #expect(environment.apiHost == nil)
    }
}
