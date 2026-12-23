//
//  RootView.swift
//  PlantsAndPawsApp
//
//  Created by Sindhu on 23/12/26.
//

import FeatureKit
import SwiftUI

struct RootView: View {
    let stage: AppStage
    let container: AppContainer?
    let router: Router<Route>
    let retry: () async -> Void

    var body: some View {
        LoadableView(state: launchState, retry: retry) { container in
            MainView(container: container, router: router)
        }
    }

    private var launchState: Loadable<AppContainer> {
        switch stage {
        case .launching:
            return .loading
        case .failed(let message):
            return .failed(message)
        case .ready:
            guard let container else {
                return .loading
            }
            return .loaded(container)
        }
    }
}
