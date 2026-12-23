//
//  ActionButton.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct ActionButton: View {
    private let title: String
    private let kind: ActionButtonKind
    private let isSmall: Bool
    private let image: Image?
    private let isLoading: Bool
    private let action: () -> Void

    public init(
        title: String,
        kind: ActionButtonKind = .main,
        isSmall: Bool = false,
        image: Image? = nil,
        isLoading: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.kind = kind
        self.isSmall = isSmall
        self.image = image
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.small) {
                loaderOrPicture
                words
            }
        }
        .buttonStyle(ActionButtonStyle(kind: kind, isSmall: isSmall))
        .allowsHitTesting(!isLoading)
    }

    @ViewBuilder private var loaderOrPicture: some View {
        if isLoading {
            BallLoader()
        } else {
            picture
        }
    }

    private var picture: some View {
        image?
            .resizable()
            .scaledToFit()
            .frame(width: Size.icon, height: Size.icon)
            .accessibilityHidden(true)
    }

    private var words: some View {
        Text(verbatim: title)
    }
}

#Preview("Normal") {
    ActionButtonPreview()
}

#Preview("Very large text") {
    ActionButtonPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct ActionButtonPreview: View {
    @Environment(\.theme) private var theme

    private let kinds: [ActionButtonKind] = [.main, .quiet, .pink, .text, .danger, .dangerFilled]

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.small) {
                ForEach(kinds, id: \.self) { kind in
                    ActionButton(title: PreviewWords.mainButton, kind: kind, action: {})
                    ActionButton(title: PreviewWords.loadingButton, kind: kind, isLoading: true, action: {})
                    ActionButton(title: PreviewWords.next, kind: kind, action: {})
                        .disabled(true)
                    HStack(spacing: Spacing.small) {
                        ActionButton(title: PreviewWords.add, kind: kind, isSmall: true, action: {})
                        ActionButton(title: PreviewWords.save, kind: kind, isSmall: true, isLoading: true, action: {})
                        ActionButton(title: PreviewWords.later, kind: kind, isSmall: true, action: {})
                            .disabled(true)
                    }
                }
                ActionButton(title: PreviewWords.breakfast, kind: .quiet, image: Icon.food.image(.flat), action: {})
            }
            .padding(Spacing.medium)
        }
        .background(theme.page)
    }
}
