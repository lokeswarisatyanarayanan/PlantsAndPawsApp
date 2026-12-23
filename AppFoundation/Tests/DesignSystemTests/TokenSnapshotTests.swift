//
//  TokenSnapshotTests.swift
//  DesignSystemTests
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI
import Testing

@testable import DesignSystem

struct TokenSnapshotTests {
    @Test(arguments: SnapshotVariant.allCases)
    func textStyles(variant: SnapshotVariant) {
        let view = VStack(alignment: .leading, spacing: Spacing.small) {
            Text(verbatim: PreviewWords.day).textStyle(Typography.day)
            Text(verbatim: PreviewWords.title).textStyle(Typography.title)
            Text(verbatim: PreviewWords.now).textStyle(Typography.now)
            Text(verbatim: PreviewWords.heading).textStyle(Typography.heading)
            Text(verbatim: PreviewWords.rowTitle).textStyle(Typography.row)
            Text(verbatim: PreviewWords.body).textStyle(Typography.body)
            Text(verbatim: PreviewWords.time).textStyle(Typography.label)
            Text(verbatim: PreviewWords.hint).textStyle(Typography.detail)
        }
        .foregroundStyle(Theme.standard.ink)

        checkSnapshot(of: view, variant: variant, height: 480)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func card(variant: SnapshotVariant) {
        let view = Text(verbatim: PreviewWords.body)
            .textStyle(Typography.body)
            .card()

        checkSnapshot(of: view, variant: variant)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func iconLooks(variant: SnapshotVariant) {
        let view = VStack(spacing: Spacing.small) {
            ForEach(IconLook.allCases, id: \.self) { look in
                HStack(spacing: Spacing.xSmall) {
                    ForEach(Icon.allCases, id: \.self) { icon in
                        icon.image(look)
                            .resizable()
                            .scaledToFit()
                    }
                }
            }
        }
        .foregroundStyle(Theme.standard.ink)

        checkSnapshot(of: view, variant: variant, height: 200)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func pictures(variant: SnapshotVariant) {
        let columns = Array(repeating: GridItem(.flexible()), count: 5)
        let view = LazyVGrid(columns: columns) {
            ForEach(Art.allCases, id: \.self) { art in
                art.image
                    .resizable()
                    .scaledToFit()
                    .frame(height: 70)
            }
        }

        checkSnapshot(of: view, variant: variant, height: 360)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func tag(variant: SnapshotVariant) {
        let view = VStack(alignment: .leading, spacing: Spacing.small) {
            Tag(title: PreviewWords.today, kind: .now)
            Tag(title: PreviewWords.later, kind: .late)
            Tag(title: PreviewWords.done, kind: .sorted)
            Tag(title: PreviewWords.anyTime)
        }

        checkSnapshot(of: view, variant: variant)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func listRow(variant: SnapshotVariant) {
        let view = VStack(spacing: 0) {
            ListRow(
                title: PreviewWords.play, detail: PreviewWords.playDetail, image: Art.nila.image,
                trailing: .image(Icon.walk.image(.flat)))
            ListRow(
                title: PreviewWords.medicine, detail: PreviewWords.medicineDetail,
                trailing: .tag(PreviewWords.later, .late))
            ListRow(
                title: PreviewWords.dinner, detail: PreviewWords.dinnerTime, image: Icon.food.image(.sticker),
                trailing: .chevron)
            ListRow(
                title: PreviewWords.breakfast, detail: PreviewWords.breakfastTime, image: Art.georgie.image,
                trailing: .text(PreviewWords.done), isDone: true)
        }

        checkSnapshot(of: view, variant: variant, height: 520)
    }
}
