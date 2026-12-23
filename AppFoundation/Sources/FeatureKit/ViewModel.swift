//
//  ViewModel.swift
//  FeatureKit
//
//  Created by Sindhu on 23/12/26.
//

import Observation

@MainActor
public protocol ViewModel: AnyObject, Observable {
    associatedtype ViewState
    associatedtype Action

    var state: ViewState { get }

    func send(_ action: Action) async
}
