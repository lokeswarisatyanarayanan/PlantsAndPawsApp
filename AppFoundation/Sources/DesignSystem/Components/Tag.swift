//
//  Tag.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct Tag: View {
    @Environment(\.theme) private var theme

    private let title: String
    private let kind: TagKind

    public init(title: String, kind: TagKind = .plain) {
        self.title = title
        self.kind = kind
    }

    public var body: some View {
        Text(verbatim: title)
            .textStyle(Typography.tag)
            .foregroundStyle(wordColour)
            .padding(.vertical, Spacing.xSmall)
            .padding(.horizontal, Spacing.small)
            .background(fillColour, in: RoundedRectangle(cornerRadius: Radius.small))
            .overlay {
                RoundedRectangle(cornerRadius: Radius.small)
                    .strokeBorder(theme.green, lineWidth: Stroke.field)
                    .opacity(kind == .sorted ? 1 : 0)
            }
    }

    private var wordColour: Color {
        switch kind {
        case .now:
            return theme.onGreen
        case .late:
            return theme.onPink
        case .sorted, .plain:
            return theme.ink
        }
    }

    private var fillColour: Color {
        switch kind {
        case .now:
            return theme.green
        case .late:
            return theme.pink
        case .sorted:
            return theme.card
        case .plain:
            return theme.sand
        }
    }
}

#Preview("Normal") {
    TagPreview()
}

#Preview("Very large text") {
    TagPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct TagPreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.medium) {
            Tag(title: PreviewWords.today, kind: .now)
            Tag(title: PreviewWords.later, kind: .late)
            Tag(title: PreviewWords.done, kind: .sorted)
            Tag(title: PreviewWords.anyTime)
        }
        .padding(Spacing.medium)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.page)
    }
}
