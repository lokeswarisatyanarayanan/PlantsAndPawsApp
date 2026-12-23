//
//  ItemQuery.swift
//  Domain
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

public struct ItemQuery: Equatable, Sendable {
    public var filter: ItemFilter
    public var sort: ItemSort
    public var limit: Int?

    public init(filter: ItemFilter = .all, sort: ItemSort = .newestFirst, limit: Int? = nil) {
        self.filter = filter
        self.sort = sort
        self.limit = limit
    }

    public func apply(to items: [Item]) -> [Item] {
        let filtered = items.filter { item in
            switch filter {
            case .all:
                return true
            case .id(let id):
                return item.id == id
            case .titleContains(let text):
                return item.title.localizedStandardContains(text)
            }
        }
        let sorted = filtered.sorted { first, second in
            switch sort {
            case .newestFirst:
                return first.createdAt > second.createdAt
            case .title:
                return first.title.localizedStandardCompare(second.title) == .orderedAscending
            }
        }
        guard let limit else {
            return sorted
        }
        return Array(sorted.prefix(max(limit, 0)))
    }
}
