//
//  ExampleDetailView.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import DesignSystem
import FeatureKit
import SwiftUI

public struct ExampleDetailView: View {
    @Environment(\.theme) private var theme

    private let viewModel: ExampleDetailViewModel

    public init(viewModel: ExampleDetailViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        LoadableView(state: viewModel.state, retry: load) { row in
            ScrollView {
                ListRow(title: row.title, detail: row.subtitle)
                    .card()
                    .padding(Spacing.medium)
            }
            .background(theme.page)
        }
        .navigationTitle(Text("example.detail.title", bundle: .module))
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.send(.load)
        }
    }

    private func load() async {
        await viewModel.send(.load)
    }
}
