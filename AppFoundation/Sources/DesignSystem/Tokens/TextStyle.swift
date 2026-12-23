//
//  TextStyle.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import CoreGraphics

public struct TextStyle: Sendable, Equatable {
    public var size: CGFloat
    public var lineHeight: CGFloat
    public var weight: CGFloat
    public var width: CGFloat
    public var trackingPerPoint: CGFloat
    public var largestScale: CGFloat

    public init(
        size: CGFloat,
        lineHeight: CGFloat,
        weight: CGFloat,
        width: CGFloat,
        trackingPerPoint: CGFloat = 0,
        largestScale: CGFloat
    ) {
        self.size = size
        self.lineHeight = lineHeight
        self.weight = weight
        self.width = width
        self.trackingPerPoint = trackingPerPoint
        self.largestScale = largestScale
    }

    public func scale(for textScale: CGFloat) -> CGFloat {
        return min(max(textScale, 1), largestScale)
    }
}
