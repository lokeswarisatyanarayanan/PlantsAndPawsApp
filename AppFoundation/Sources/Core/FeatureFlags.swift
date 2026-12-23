//
//  FeatureFlags.swift
//  Core
//
//  Created by Sindhu on 23/12/26.
//

public struct FeatureFlags: Equatable, Sendable {
    private let enabled: Set<String>

    public init(enabled: Set<String> = []) {
        self.enabled = enabled
    }

    public init(list: String) {
        let names = list.split(whereSeparator: { character in
            return character == "," || character.isWhitespace
        })
        self.enabled = Set(
            names.map { name in
                return String(name)
            }
        )
    }

    public func isEnabled(_ name: String) -> Bool {
        return enabled.contains(name)
    }
}
