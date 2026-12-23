//
//  ExampleDependencies.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Domain
import Foundation

public struct ExampleDependencies {
    public let items: any Repository<Item>
    public let now: () -> Date
    public let makeID: () -> UUID

    public init(items: any Repository<Item>, now: @escaping () -> Date, makeID: @escaping () -> UUID) {
        self.items = items
        self.now = now
        self.makeID = makeID
    }
}
