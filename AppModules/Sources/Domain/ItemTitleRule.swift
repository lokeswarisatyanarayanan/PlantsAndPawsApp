//
//  ItemTitleRule.swift
//  Domain
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

public struct ItemTitleRule: Sendable {
    public static let maximumLength = 80

    public init() {}

    public func validated(_ title: String) throws(ItemTitleError) -> String {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            throw ItemTitleError.empty
        }
        guard trimmed.count <= Self.maximumLength else {
            throw ItemTitleError.tooLong(maximum: Self.maximumLength)
        }
        return trimmed
    }
}
