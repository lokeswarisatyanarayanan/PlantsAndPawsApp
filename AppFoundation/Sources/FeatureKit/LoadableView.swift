//
//  LoadableView.swift
//  FeatureKit
//
//  Created by Sindhu on 23/12/26.
//

import DesignSystem
import SwiftUI

public struct LoadableView<Value, Content: View>: View {
    private let state: Loadable<Value>
    private let retry: () async -> Void
    private let content: (Value) -> Content

    public init(
        state: Loadable<Value>,
        retry: @escaping () async -> Void,
        @ViewBuilder content: @escaping (Value) -> Content
    ) {
        self.state = state
        self.retry = retry
        self.content = content
    }

    public var body: some View {
        switch state {
        case .loading:
            ProgressView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .loaded(let value):
            content(value)
        case .failed(let message):
            ContentUnavailableView {
                Label {
                    Text(verbatim: CommonWords.somethingWentWrong)
                } icon: {
                    Image(systemName: "exclamationmark.triangle")
                }
            } description: {
                Text(verbatim: message)
            } actions: {
                Button {
                    Task {
                        await retry()
                    }
                } label: {
                    Text(verbatim: CommonWords.tryAgain)
                }
                .buttonStyle(.main)
                .padding(.horizontal, Spacing.xLarge)
            }
        }
    }
}

#Preview("Loading") {
    LoadableView(state: Loadable<String>.loading, retry: {}) { value in
        Text(verbatim: value)
    }
}

#Preview("Loaded") {
    LoadableView(state: Loadable.loaded(CommonWords.done), retry: {}) { value in
        Text(verbatim: value)
    }
}

#Preview("Failed") {
    LoadableView(state: Loadable<String>.failed(CommonWords.somethingWentWrong), retry: {}) { value in
        Text(verbatim: value)
    }
}
