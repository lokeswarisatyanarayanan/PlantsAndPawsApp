//
//  DeepLinkTests.swift
//  PlantsAndPawsAppTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Testing

@testable import PlantsAndPawsApp

struct DeepLinkTests {
    private let id = UUID()

    @Test(arguments: ["plantsandpaws://items", "plantsandpaws-dev://items", "plantsandpaws://items/"])
    func itemListLinksOpenTheRoot(link: String) throws {
        let url = try #require(URL(string: link))

        #expect(DeepLink.routes(for: url) == [])
    }

    @Test func itemLinksOpenTheDetail() throws {
        let url = try #require(URL(string: "plantsandpaws://items/\(id.uuidString)"))

        #expect(DeepLink.routes(for: url) == [.itemDetail(id)])
    }

    @Test(arguments: [
        "plantsandpaws://unknown",
        "plantsandpaws://items/not-an-id",
        "plantsandpaws://items/one/two",
        "plantsandpaws://",
    ])
    func unknownLinksAreIgnored(link: String) throws {
        let url = try #require(URL(string: link))

        #expect(DeepLink.routes(for: url) == nil)
    }
}
