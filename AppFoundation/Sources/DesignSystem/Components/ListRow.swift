//
//  ListRow.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct ListRow: View {
    @Environment(\.theme) private var theme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private let title: String
    private let detail: String
    private let image: Image?
    private let trailing: ListRowTrailing
    private let isDone: Bool

    public init(
        title: String,
        detail: String,
        image: Image? = nil,
        trailing: ListRowTrailing = .nothing,
        isDone: Bool = false
    ) {
        self.title = title
        self.detail = detail
        self.image = image
        self.trailing = trailing
        self.isDone = isDone
    }

    public var body: some View {
        layout {
            picture
            words
            trailingPiece
        }
        .padding(.vertical, Spacing.xSmall)
        .frame(maxWidth: .infinity, minHeight: Size.row, alignment: .leading)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }

    private var picture: some View {
        image?
            .resizable()
            .scaledToFit()
            .frame(width: Size.face, height: Size.face)
            .opacity(isDone ? Fade.off : 1)
            .accessibilityHidden(true)
    }

    private var words: some View {
        VStack(alignment: .leading, spacing: 0) {
            titleLine
            detailLine
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var titleLine: some View {
        Text(verbatim: title)
            .textStyle(Typography.row)
            .strikethrough(isDone)
            .foregroundStyle(isDone ? theme.inkSoft : theme.ink)
    }

    private var detailLine: some View {
        Text(verbatim: detail)
            .textStyle(Typography.detail)
            .foregroundStyle(theme.inkSoft)
    }

    private var trailingPiece: some View {
        ListRowTrailingView(trailing: trailing)
    }

    private var layout: AnyLayout {
        if dynamicTypeSize.isAccessibilitySize {
            return AnyLayout(VStackLayout(alignment: .leading, spacing: Spacing.small))
        }
        return AnyLayout(HStackLayout(spacing: Spacing.medium))
    }
}

#Preview("Normal") {
    ListRowPreview()
}

#Preview("Very large text") {
    ListRowPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct ListRowPreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                ListRow(
                    title: PreviewWords.play, detail: PreviewWords.playDetail, image: Art.nila.image,
                    trailing: .image(Icon.walk.image(.flat)))
                ListRow(
                    title: PreviewWords.medicine, detail: PreviewWords.medicineDetail, image: Art.cartney.image,
                    trailing: .tag(PreviewWords.later, .late))
                ListRow(
                    title: PreviewWords.dinner, detail: PreviewWords.dinnerTime, image: Icon.food.image(.sticker),
                    trailing: .chevron)
                ListRow(
                    title: PreviewWords.breakfast, detail: PreviewWords.breakfastTime, image: Art.georgie.image,
                    trailing: .text(PreviewWords.done), isDone: true)
                ListRow(title: PreviewWords.rowTitle, detail: PreviewWords.anyTime)
            }
            .padding(Spacing.medium)
        }
        .background(theme.page)
    }
}
