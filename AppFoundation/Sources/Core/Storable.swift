//
//  Storable.swift
//  Core
//
//  Created by Sindhu on 23/12/26.
//

public protocol Storable: Identifiable, Equatable, Sendable where ID: Sendable {
    associatedtype Query: Sendable
}
