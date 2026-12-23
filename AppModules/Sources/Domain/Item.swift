//
//  Item.swift
//  Domain
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Foundation

public struct Item: Storable {
    public typealias Query = ItemQuery

    public let id: UUID
    public var title: String
    public var createdAt: Date

    public init(id: UUID, title: String, createdAt: Date) {
        self.id = id
        self.title = title
        self.createdAt = createdAt
    }
}
