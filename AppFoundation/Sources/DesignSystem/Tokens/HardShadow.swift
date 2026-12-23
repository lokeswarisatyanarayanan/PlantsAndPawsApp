//
//  HardShadow.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import CoreGraphics

public struct HardShadow: Sendable, Equatable {
    public var offset: CGSize
    public var opacity: Double

    public init(offset: CGSize, opacity: Double) {
        self.offset = offset
        self.opacity = opacity
    }
}
