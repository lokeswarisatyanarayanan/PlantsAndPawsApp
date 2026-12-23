//
//  PressableButtonStyle.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

struct PressableButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        return configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? Press.scale : 1)
            .opacity(opacity(isPressed: configuration.isPressed))
            .animation(Motion.animation(Motion.tap, reduceMotion: reduceMotion), value: configuration.isPressed)
    }

    private func opacity(isPressed: Bool) -> Double {
        guard isEnabled else {
            return Fade.off
        }
        if isPressed && reduceMotion {
            return Fade.pressed
        }
        return 1
    }
}

extension ButtonStyle where Self == PressableButtonStyle {
    static var pressable: PressableButtonStyle {
        return PressableButtonStyle()
    }
}
