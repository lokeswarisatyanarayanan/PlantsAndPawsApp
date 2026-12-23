//
//  CardModifier.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct CardModifier: ViewModifier {
    @Environment(\.theme) private var theme

    public init() {}

    public func body(content: Content) -> some View {
        return
            content
            .padding(Spacing.medium)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(theme.card, in: RoundedRectangle(cornerRadius: Radius.tile))
    }
}

extension View {
    public func card() -> some View {
        return modifier(CardModifier())
    }
}

#Preview("Normal") {
    CardModifierPreview()
}

#Preview("Very large text") {
    CardModifierPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct CardModifierPreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        Text(verbatim: PreviewWords.body)
            .textStyle(Typography.body)
            .foregroundStyle(theme.ink)
            .card()
            .padding(Spacing.medium)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(theme.page)
    }
}
