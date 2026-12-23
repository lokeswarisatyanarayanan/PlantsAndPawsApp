//
//  Theme.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct Theme: Sendable {
    public var page: Color
    public var card: Color
    public var sand: Color
    public var line: Color
    public var edge: Color
    public var ink: Color
    public var inkSoft: Color
    public var green: Color
    public var onGreen: Color
    public var pink: Color
    public var onPink: Color
    public var danger: Color
    public var onDanger: Color
    public var dangerSoft: Color

    public init(
        page: Color,
        card: Color,
        sand: Color,
        line: Color,
        edge: Color,
        ink: Color,
        inkSoft: Color,
        green: Color,
        onGreen: Color,
        pink: Color,
        onPink: Color,
        danger: Color,
        onDanger: Color,
        dangerSoft: Color
    ) {
        self.page = page
        self.card = card
        self.sand = sand
        self.line = line
        self.edge = edge
        self.ink = ink
        self.inkSoft = inkSoft
        self.green = green
        self.onGreen = onGreen
        self.pink = pink
        self.onPink = onPink
        self.danger = danger
        self.onDanger = onDanger
        self.dangerSoft = dangerSoft
    }

    public static let standard = Theme(
        page: Color("Page", bundle: .module),
        card: Color("Card", bundle: .module),
        sand: Color("Sand", bundle: .module),
        line: Color("Line", bundle: .module),
        edge: Color("Edge", bundle: .module),
        ink: Color("Ink", bundle: .module),
        inkSoft: Color("InkSoft", bundle: .module),
        green: Color("Green", bundle: .module),
        onGreen: Color("OnGreen", bundle: .module),
        pink: Color("Pink", bundle: .module),
        onPink: Color("OnPink", bundle: .module),
        danger: Color("Danger", bundle: .module),
        onDanger: Color("OnDanger", bundle: .module),
        dangerSoft: Color("DangerSoft", bundle: .module)
    )
}

extension EnvironmentValues {
    @Entry public var theme: Theme = .standard
}
