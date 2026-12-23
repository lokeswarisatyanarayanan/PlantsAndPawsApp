//
//  ItemTitleError.swift
//  Domain
//
//  Created by Sindhu on 23/12/26.
//

public enum ItemTitleError: Error, Equatable, Sendable {
    case empty
    case tooLong(maximum: Int)
}
