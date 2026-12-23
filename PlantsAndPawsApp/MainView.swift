//
//  MainView.swift
//  PlantsAndPawsApp
//
//  Created by Sindhu on 23/12/26.
//

import ExampleFeature
import FeatureKit
import Storage
import SwiftUI

struct MainView: View {
    let container: AppContainer
    @Bindable var router: Router<Route>

    var body: some View {
        NavigationStack(path: $router.path) {
            ModelHost(make: container.makeExampleViewModel) { viewModel in
                ExampleView(viewModel: viewModel) { id in
                    router.push(.itemDetail(id))
                }
            }
            .navigationDestination(for: Route.self) { route in
                destination(for: route)
            }
        }
        .environment(container.settings)
    }

    @ViewBuilder
    private func destination(for route: Route) -> some View {
        switch route {
        case .itemDetail(let id):
            ModelHost {
                return container.makeExampleDetailViewModel(id: id)
            } content: { viewModel in
                ExampleDetailView(viewModel: viewModel)
            }
        }
    }
}
