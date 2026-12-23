//
//  ExamplePreviewApp.swift
//  ExamplePreview
//
//  Created by Sindhu on 23/12/26.
//

import ExampleFeature
import FeatureKit
import SwiftUI

@main
struct ExamplePreviewApp: App {
    @State private var dependencies = PreviewDependencies.make(items: PreviewDependencies.sampleItems)
    @State private var router = Router<UUID>()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                ModelHost {
                    return ExampleViewModel(dependencies: dependencies)
                } content: { viewModel in
                    ExampleView(viewModel: viewModel) { id in
                        router.push(id)
                    }
                }
                .navigationDestination(for: UUID.self) { id in
                    ModelHost {
                        return ExampleDetailViewModel(id: id, dependencies: dependencies)
                    } content: { viewModel in
                        ExampleDetailView(viewModel: viewModel)
                    }
                }
            }
        }
    }
}
