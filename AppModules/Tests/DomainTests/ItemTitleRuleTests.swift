//
//  ItemTitleRuleTests.swift
//  DomainTests
//
//  Created by Sindhu on 23/12/26.
//

import Domain
import Testing

struct ItemTitleRuleTests {
    private let rule = ItemTitleRule()

    @Test(arguments: [
        ("Water the fern", "Water the fern"),
        ("  padded  ", "padded"),
        ("\nline\n", "line"),
        (String(repeating: "a", count: 80), String(repeating: "a", count: 80)),
    ])
    func acceptsAndTrims(input: String, expected: String) throws {
        #expect(try rule.validated(input) == expected)
    }

    @Test(arguments: ["", "   ", "\n\t"])
    func rejectsEmptyTitles(input: String) {
        #expect(throws: ItemTitleError.empty) {
            try rule.validated(input)
        }
    }

    @Test(arguments: [81, 200])
    func rejectsLongTitles(length: Int) {
        #expect(throws: ItemTitleError.tooLong(maximum: 80)) {
            try rule.validated(String(repeating: "a", count: length))
        }
    }
}
