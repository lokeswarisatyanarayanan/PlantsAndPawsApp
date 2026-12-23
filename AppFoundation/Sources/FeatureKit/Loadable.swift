//
//  Loadable.swift
//  FeatureKit
//
//  Created by Sindhu on 23/12/26.
//

nonisolated public enum Loadable<Value> {
    case loading
    case loaded(Value)
    case failed(String)

    public var value: Value? {
        if case .loaded(let value) = self {
            return value
        }
        return nil
    }
}

extension Loadable: Equatable where Value: Equatable {}

extension Loadable: Sendable where Value: Sendable {}
