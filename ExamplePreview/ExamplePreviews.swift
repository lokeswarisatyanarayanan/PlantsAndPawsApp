//
//  ExamplePreviews.swift
//  ExamplePreview
//
//  Created by Sindhu on 23/12/26.
//

import Core
import ExampleFeature
import SwiftUI

#Preview("List") {
    ExamplePreviewScreen(dependencies: PreviewDependencies.make(items: PreviewDependencies.sampleItems))
}

#Preview("Empty") {
    ExamplePreviewScreen(dependencies: PreviewDependencies.make(items: []))
}

#Preview("Failed") {
    ExamplePreviewScreen(dependencies: PreviewDependencies.make(items: [], failure: AppError.storage))
}

#Preview("Very large text") {
    ExamplePreviewScreen(dependencies: PreviewDependencies.make(items: PreviewDependencies.sampleItems))
        .dynamicTypeSize(.accessibility5)
}

private struct ExamplePreviewScreen: View {
    @State private var viewModel: ExampleViewModel

    init(dependencies: ExampleDependencies) {
        self.viewModel = ExampleViewModel(dependencies: dependencies)
    }

    var body: some View {
        NavigationStack {
            ExampleView(viewModel: viewModel) { _ in
            }
        }
    }
}
