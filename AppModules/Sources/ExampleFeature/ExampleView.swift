//
//  ExampleView.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import DesignSystem
import FeatureKit
import SwiftUI

public struct ExampleView: View {
    @Environment(\.theme) private var theme

    @State private var isAdding = false
    @State private var draftTitle = ""

    private let viewModel: ExampleViewModel
    private let onSelect: (UUID) -> Void

    public init(viewModel: ExampleViewModel, onSelect: @escaping (UUID) -> Void) {
        self.viewModel = viewModel
        self.onSelect = onSelect
    }

    public var body: some View {
        LoadableView(state: viewModel.state.list, retry: retry) { rows in
            ExampleContent(rows: rows, onSelect: onSelect, onDelete: delete)
        }
        .background(theme.page)
        .navigationTitle(Text("example.title", bundle: .module))
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                addButton
            }
        }
        .alert(Text("example.new.title", bundle: .module), isPresented: $isAdding) {
            titleField
            confirmAddButton
            cancelButton
        }
        .alert(String(localized: "example.alert.title", bundle: .module), item: alert) { _ in
            okayButton
        } message: { alert in
            Text(verbatim: alert.message)
        }
        .task(id: viewModel.state.loadAttempt) {
            await viewModel.send(.observe)
        }
    }

    private var addButton: some View {
        Button {
            draftTitle = ""
            isAdding = true
        } label: {
            Label {
                Text("example.add", bundle: .module)
            } icon: {
                Image(systemName: "plus")
            }
        }
        .disabled(viewModel.state.isSaving)
    }

    private var titleField: some View {
        TextField(text: $draftTitle) {
            Text("example.new.field", bundle: .module)
        }
    }

    private var confirmAddButton: some View {
        Button {
            addItemFromDraft()
        } label: {
            Text(verbatim: CommonWords.add)
        }
    }

    private var cancelButton: some View {
        Button(role: .cancel) {
        } label: {
            Text(verbatim: CommonWords.cancel)
        }
    }

    private var okayButton: some View {
        Button(role: .cancel) {
        } label: {
            Text(verbatim: CommonWords.okay)
        }
    }

    private var alert: Binding<ExampleAlert?> {
        return Binding(
            get: {
                return viewModel.state.alert
            },
            set: { _ in
                Task {
                    await viewModel.send(.alertDismissed)
                }
            }
        )
    }

    private func addItemFromDraft() {
        let title = draftTitle
        Task {
            await viewModel.send(.add(title: title))
        }
    }

    private func delete(id: UUID) {
        Task {
            await viewModel.send(.delete(id: id))
        }
    }

    private func retry() async {
        await viewModel.send(.retry)
    }
}
