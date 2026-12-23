//
//  FloatingGlassButtonStyle.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct FloatingGlassButtonStyle: ButtonStyle {
    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        return FloatingGlassButtonLabel(configuration: configuration)
    }
}

extension ButtonStyle where Self == FloatingGlassButtonStyle {
    public static var floatingGlass: FloatingGlassButtonStyle {
        return FloatingGlassButtonStyle()
    }
}

private struct FloatingGlassButtonLabel: View {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    let configuration: ButtonStyleConfiguration

    var body: some View {
        if reduceTransparency {
            label
                .background(theme.page, in: shape)
                .overlay {
                    shape.strokeBorder(theme.sand, lineWidth: Stroke.line)
                }
                .opacity(configuration.isPressed ? Fade.pressed : 1)
        } else {
            label
                .glassEffect(.regular.interactive(), in: shape)
        }
    }

    private var shape: RoundedRectangle {
        return RoundedRectangle(cornerRadius: Radius.control)
    }

    private var label: some View {
        configuration.label
            .textStyle(Typography.smallButton)
            .foregroundStyle(theme.ink)
            .padding(.horizontal, Spacing.compact)
            .frame(minWidth: Size.tap, minHeight: Size.tap)
            .contentShape(shape)
            .opacity(isEnabled ? 1 : Fade.off)
    }
}

#Preview("Normal") {
    FloatingGlassButtonStylePreview()
}

#Preview("Very large text") {
    FloatingGlassButtonStylePreview()
        .dynamicTypeSize(.accessibility5)
}

private struct FloatingGlassButtonStylePreview: View {
    var body: some View {
        HStack(spacing: Spacing.medium) {
            Button(action: {}) {
                Text(verbatim: PreviewWords.add)
            }
            Button(action: {}) {
                Text(verbatim: PreviewWords.later)
            }
            .disabled(true)
        }
        .buttonStyle(.floatingGlass)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Art.leaf.image
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
    }
}
