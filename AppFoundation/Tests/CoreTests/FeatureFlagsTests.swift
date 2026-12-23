//
//  FeatureFlagsTests.swift
//  CoreTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Testing

struct FeatureFlagsTests {
    @Test(arguments: ["alpha beta", "alpha,beta", " alpha ,  beta "])
    func parsesLists(list: String) {
        let flags = FeatureFlags(list: list)

        #expect(flags.isEnabled("alpha"))
        #expect(flags.isEnabled("beta"))
        #expect(!flags.isEnabled("gamma"))
    }

    @Test func emptyListEnablesNothing() {
        let flags = FeatureFlags(list: "")

        #expect(!flags.isEnabled("alpha"))
        #expect(flags == FeatureFlags())
    }
}
