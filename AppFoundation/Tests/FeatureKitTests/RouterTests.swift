//
//  RouterTests.swift
//  FeatureKitTests
//
//  Created by Sindhu on 23/12/26.
//

import FeatureKit
import Testing

struct RouterTests {
    enum Route: Hashable {
        case first
        case second
    }

    @Test func pushAndPop() {
        let router = Router<Route>()

        router.push(.first)
        router.push(.second)
        router.pop()

        #expect(router.path == [.first])
    }

    @Test func popOnEmptyPathDoesNothing() {
        let router = Router<Route>()

        router.pop()

        #expect(router.path.isEmpty)
    }

    @Test func popToRootClearsThePath() {
        let router = Router<Route>(path: [.first, .second])

        router.popToRoot()

        #expect(router.path.isEmpty)
    }

    @Test func replaceSetsTheWholePath() {
        let router = Router<Route>(path: [.first])

        router.replace(with: [.second, .first])

        #expect(router.path == [.second, .first])
    }
}
