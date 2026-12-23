//
//  ActionButtonStyle.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct ActionButtonStyle: ButtonStyle {
    private let kind: ActionButtonKind
    private let isSmall: Bool

    public init(kind: ActionButtonKind, isSmall: Bool = false) {
        self.kind = kind
        self.isSmall = isSmall
    }

    public func makeBody(configuration: Configuration) -> some View {
        return ActionButtonLabel(kind: kind, isSmall: isSmall, configuration: configuration)
    }
}

extension ButtonStyle where Self == ActionButtonStyle {
    public static var main: ActionButtonStyle {
        return ActionButtonStyle(kind: .main)
    }

    public static var quiet: ActionButtonStyle {
        return ActionButtonStyle(kind: .quiet)
    }

    public static var pink: ActionButtonStyle {
        return ActionButtonStyle(kind: .pink)
    }

    public static var text: ActionButtonStyle {
        return ActionButtonStyle(kind: .text)
    }

    public static var danger: ActionButtonStyle {
        return ActionButtonStyle(kind: .danger)
    }

    public static var dangerFilled: ActionButtonStyle {
        return ActionButtonStyle(kind: .dangerFilled)
    }

    public static func small(_ kind: ActionButtonKind) -> ActionButtonStyle {
        return ActionButtonStyle(kind: kind, isSmall: true)
    }
}

#Preview("Normal") {
    ActionButtonStylePreview()
}

#Preview("Very large text") {
    ActionButtonStylePreview()
        .dynamicTypeSize(.accessibility5)
}

private struct ActionButtonStylePreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.small) {
                Button(action: {}) {
                    Text(verbatim: PreviewWords.mainButton)
                }
                .buttonStyle(.main)
                Button(action: {}) {
                    Text(verbatim: PreviewWords.cancel)
                }
                .buttonStyle(.quiet)
                .disabled(true)
                Button(action: {}) {
                    Text(verbatim: PreviewWords.add)
                }
                .buttonStyle(.small(.pink))
                Button(action: {}) {
                    Text(verbatim: PreviewWords.textButton)
                }
                .buttonStyle(.text)
            }
            .padding(Spacing.medium)
        }
        .background(theme.page)
    }
}
