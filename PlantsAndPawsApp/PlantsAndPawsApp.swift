//
//  PlantsAndPawsApp.swift
//  PlantsAndPawsApp
//
//  Created by Sindhu on 23/12/26.
//

import FeatureKit
import SwiftUI

@main
struct PlantsAndPawsApp: App {
    @State private var appState = AppState()
    @State private var router = Router<Route>()
    @State private var container: AppContainer?

    private let environment = AppEnvironment.current

    var body: some Scene {
        WindowGroup {
            RootView(stage: appState.stage, container: container, router: router, retry: launch)
                .task {
                    await launch()
                }
                .onOpenURL { url in
                    open(url)
                }
        }
    }

    private func launch() async {
        guard container == nil else {
            return
        }
        appState.startLaunching()
        container = AppContainer(environment: environment)
        appState.finishLaunching()
    }

    private func open(_ url: URL) {
        guard let routes = DeepLink.routes(for: url) else {
            return
        }
        router.replace(with: routes)
    }
}
