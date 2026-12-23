//
//  ChoosableModifier.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct ChoosableModifier: ViewModifier {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let isChosen: Bool
    private let shape: ChoosableShape
    private let tilt: ChoosableTilt

    public init(isChosen: Bool, shape: ChoosableShape, tilt: ChoosableTilt) {
        self.isChosen = isChosen
        self.shape = shape
        self.tilt = tilt
    }

    public func body(content: Content) -> some View {
        return
            content
            .background {
                ChoosableBackground(isChosen: isChosen, shape: shape)
            }
            .rotationEffect(.degrees(isChosen ? tilt.degrees(for: shape) : 0))
            .zIndex(isChosen ? 1 : 0)
            .animation(Motion.animation(Motion.stick, reduceMotion: reduceMotion), value: isChosen)
            .accessibilityAddTraits(isChosen ? .isSelected : [])
    }
}

extension View {
    public func choosable(isChosen: Bool, shape: ChoosableShape, tilt: ChoosableTilt = .left) -> some View {
        return modifier(ChoosableModifier(isChosen: isChosen, shape: shape, tilt: tilt))
    }
}

#Preview("Normal") {
    ChoosableModifierPreview()
}

#Preview("Very large text") {
    ChoosableModifierPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct ChoosableModifierPreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: Spacing.large) {
            Text(verbatim: PreviewWords.firstChoice)
                .padding(Spacing.large)
                .choosable(isChosen: false, shape: .tile)
            Text(verbatim: PreviewWords.secondChoice)
                .padding(Spacing.large)
                .choosable(isChosen: true, shape: .tile)
            Text(verbatim: PreviewWords.thirdChoice)
                .padding(Spacing.medium)
                .choosable(isChosen: true, shape: .chip)
            Text(verbatim: PreviewWords.rowTitle)
                .padding(Spacing.medium)
                .frame(maxWidth: .infinity, alignment: .leading)
                .choosable(isChosen: true, shape: .row)
        }
        .textStyle(Typography.label)
        .foregroundStyle(theme.ink)
        .padding(Spacing.large)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.page)
    }
}
