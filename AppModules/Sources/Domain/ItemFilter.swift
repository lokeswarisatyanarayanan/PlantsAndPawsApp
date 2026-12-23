//
//  ItemFilter.swift
//  Domain
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

public enum ItemFilter: Equatable, Sendable {
    case all
    case id(UUID)
    case titleContains(String)
}
