//
//  ButtonSnapshotTests.swift
//  DesignSystemTests
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI
import Testing

@testable import DesignSystem

struct ButtonSnapshotTests {
    @Test(arguments: SnapshotVariant.allCases)
    func actionButtonKinds(variant: SnapshotVariant) {
        let view = VStack(spacing: Spacing.small) {
            ActionButton(title: PreviewWords.mainButton, action: {})
            ActionButton(title: PreviewWords.add, kind: .quiet, action: {})
            ActionButton(title: PreviewWords.save, kind: .pink, action: {})
            ActionButton(title: PreviewWords.textButton, kind: .text, action: {})
            ActionButton(title: PreviewWords.cancel, kind: .danger, action: {})
            ActionButton(title: PreviewWords.cancel, kind: .dangerFilled, action: {})
            ActionButton(title: PreviewWords.breakfast, kind: .quiet, image: Icon.food.image(.flat), action: {})
        }

        checkSnapshot(of: view, variant: variant, height: 480)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func actionButtonStates(variant: SnapshotVariant) {
        let view = VStack(spacing: Spacing.small) {
            ActionButton(title: PreviewWords.loadingButton, isLoading: true, action: {})
            ActionButton(title: PreviewWords.next, action: {})
                .disabled(true)
            ActionButton(title: PreviewWords.cancel, kind: .danger, action: {})
                .disabled(true)
            HStack(spacing: Spacing.small) {
                ActionButton(title: PreviewWords.add, isSmall: true, action: {})
                ActionButton(title: PreviewWords.save, kind: .quiet, isSmall: true, isLoading: true, action: {})
                ActionButton(title: PreviewWords.later, isSmall: true, action: {})
                    .disabled(true)
            }
        }
        .environment(\.isMotionFrozen, true)

        checkSnapshot(of: view, variant: variant, height: 320)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func iconButton(variant: SnapshotVariant) {
        let view = HStack(spacing: Spacing.small) {
            IconButton(image: Image(systemName: "chevron.left"), spokenName: CommonWords.back, action: {})
            IconButton(image: Image(systemName: "xmark"), spokenName: CommonWords.close, action: {})
            IconButton(
                image: Image(systemName: "square.and.arrow.up"), spokenName: CommonWords.share, isLoading: true,
                action: {})
            IconButton(image: Image(systemName: "ellipsis"), spokenName: CommonWords.more, action: {})
                .disabled(true)
            Button(action: {}) {
                Text(verbatim: PreviewWords.add)
            }
            .buttonStyle(.floatingGlass)
        }
        .environment(\.isMotionFrozen, true)

        checkSnapshot(of: view, variant: variant, height: 160)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func ballLoader(variant: SnapshotVariant) {
        let view = HStack(spacing: Spacing.large) {
            BallLoaderFrame(size: 34, bounce: 0, roll: 0)
            BallLoaderFrame(size: 34, bounce: 0.12, roll: 0.1)
            BallLoaderFrame(size: 34, bounce: 0.52, roll: 0.3)
            BallLoaderFrame(size: 34, bounce: 0.8, roll: 0.4)
        }
        .foregroundStyle(Theme.standard.ink)

        checkSnapshot(of: view, variant: variant, height: 160)
    }

    @Test(arguments: SnapshotVariant.allCases)
    func sticker(variant: SnapshotVariant) {
        let view = HStack(spacing: Spacing.medium) {
            Sticker(image: Art.lennon.image)
            Sticker(image: Art.potsHello.image)
            Sticker(image: Icon.food.image(.sticker))
        }
        .frame(height: 120)

        checkSnapshot(of: view, variant: variant, height: 200)
    }
}
