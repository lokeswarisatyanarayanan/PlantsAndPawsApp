//
//  AppState.swift
//  PlantsAndPawsApp
//
//  Created by Sindhu on 23/12/26.
//

import Observation

@Observable
final class AppState {
    private(set) var stage: AppStage = .launching

    func startLaunching() {
        stage = .launching
    }

    func finishLaunching() {
        stage = .ready
    }

    func failLaunching(with message: String) {
        stage = .failed(message)
    }
}
