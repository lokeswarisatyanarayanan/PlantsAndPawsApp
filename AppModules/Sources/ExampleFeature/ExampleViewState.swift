//
//  ExampleViewState.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import FeatureKit

nonisolated public struct ExampleViewState: Equatable, Sendable {
    public var list: Loadable<[ExampleRow]> = .loading
    public var loadAttempt = 0
    public var isSaving = false
    public var alert: ExampleAlert?

    public init() {}
}
