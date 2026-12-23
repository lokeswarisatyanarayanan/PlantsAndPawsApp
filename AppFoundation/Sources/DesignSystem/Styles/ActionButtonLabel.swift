//
//  ActionButtonLabel.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

struct ActionButtonLabel: View {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .body) private var textScale: CGFloat = 1

    let kind: ActionButtonKind
    let isSmall: Bool
    let configuration: ButtonStyleConfiguration

    var body: some View {
        configuration.label
            .textStyle(textStyle)
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: isSmall, vertical: true)
            .foregroundStyle(wordColour)
            .overlay(alignment: .bottom) {
                Rectangle()
                    .fill(wordColour)
                    .frame(height: Stroke.field)
                    .offset(y: Spacing.xSmall)
                    .opacity(kind == .text ? 1 : 0)
            }
            .padding(.vertical, Spacing.small)
            .padding(.horizontal, sidePadding)
            .frame(maxWidth: isWide ? .infinity : nil, minHeight: smallestHeight)
            .background(fillColour, in: shape)
            .contentShape(shape)
            .opacity(opacity)
            .scaleEffect(configuration.isPressed && !reduceMotion ? Press.scale : 1)
            .animation(Motion.animation(Motion.tap, reduceMotion: reduceMotion), value: configuration.isPressed)
    }

    private var shape: RoundedRectangle {
        return RoundedRectangle(cornerRadius: isSmall ? Radius.chip : Radius.control)
    }

    private var textStyle: TextStyle {
        if isSmall {
            return Typography.smallButton
        }
        return kind == .text ? Typography.link : Typography.button
    }

    private var isWide: Bool {
        return !isSmall && kind != .text
    }

    private var sidePadding: CGFloat {
        guard kind.hasFill else {
            return Spacing.small
        }
        return isSmall ? Spacing.medium : Spacing.large
    }

    private var smallestHeight: CGFloat {
        let height = isSmall || kind == .text ? Size.tap : Size.button
        return height * Typography.button.scale(for: textScale)
    }

    private var wordColour: Color {
        guard isEnabled else {
            return theme.inkSoft
        }
        switch kind {
        case .main:
            return theme.onGreen
        case .quiet, .text:
            return theme.ink
        case .pink:
            return theme.onPink
        case .danger:
            return theme.danger
        case .dangerFilled:
            return theme.onDanger
        }
    }

    private var fillColour: Color {
        guard kind.hasFill else {
            return Color.clear
        }
        guard isEnabled else {
            return theme.sand
        }
        switch kind {
        case .main:
            return theme.green
        case .pink:
            return theme.pink
        case .dangerFilled:
            return theme.danger
        case .quiet, .text, .danger:
            return theme.sand
        }
    }

    private var opacity: Double {
        guard isEnabled else {
            return Fade.off
        }
        if configuration.isPressed && reduceMotion {
            return Fade.pressed
        }
        return 1
    }
}
