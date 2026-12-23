//
//  LoadableTests.swift
//  FeatureKitTests
//
//  Created by Sindhu on 23/12/26.
//

import FeatureKit
import Testing

struct LoadableTests {
    @Test func valueIsOnlyPresentWhenLoaded() {
        #expect(Loadable.loaded(3).value == 3)
        #expect(Loadable<Int>.loading.value == nil)
        #expect(Loadable<Int>.failed("message").value == nil)
    }
}
