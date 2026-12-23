//
//  TextStyleModifier.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct TextStyleModifier: ViewModifier {
    @ScaledMetric(relativeTo: .body) private var textScale: CGFloat = 1

    private let style: TextStyle

    public init(style: TextStyle) {
        self.style = style
    }

    public func body(content: Content) -> some View {
        let scale = style.scale(for: textScale)
        let size = style.size * scale
        return
            content
            .font(BundledFont.font(size: size, weight: style.weight, width: style.width))
            .tracking(style.trackingPerPoint * size)
            .lineHeight(.exact(points: style.lineHeight * scale))
    }
}

extension View {
    public func textStyle(_ style: TextStyle) -> some View {
        return modifier(TextStyleModifier(style: style))
    }
}

#Preview("Normal") {
    TextStyleModifierPreview()
}

#Preview("Very large text") {
    TextStyleModifierPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct TextStyleModifierPreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.medium) {
                Text(verbatim: PreviewWords.day).textStyle(Typography.day)
                Text(verbatim: PreviewWords.title).textStyle(Typography.title)
                Text(verbatim: PreviewWords.now).textStyle(Typography.now)
                Text(verbatim: PreviewWords.heading).textStyle(Typography.heading)
                Text(verbatim: PreviewWords.rowTitle).textStyle(Typography.row)
                Text(verbatim: PreviewWords.body).textStyle(Typography.body)
                Text(verbatim: PreviewWords.label).textStyle(Typography.label)
                Text(verbatim: PreviewWords.hint).textStyle(Typography.detail)
            }
            .foregroundStyle(theme.ink)
            .padding(Spacing.medium)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(theme.page)
    }
}
