//
//  Typography.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import CoreGraphics

public enum Typography {
    public static let day = TextStyle(
        size: 84, lineHeight: 76, weight: 800, width: 78, trackingPerPoint: -0.02, largestScale: 1.1)
    public static let title = TextStyle(
        size: 52, lineHeight: 48, weight: 800, width: 78, trackingPerPoint: -0.02, largestScale: 1.17)
    public static let now = TextStyle(
        size: 44, lineHeight: 41, weight: 800, width: 78, trackingPerPoint: -0.018, largestScale: 1.17)
    public static let heading = TextStyle(
        size: 32, lineHeight: 33, weight: 800, width: 80, trackingPerPoint: -0.012, largestScale: 1.25)
    public static let row = TextStyle(
        size: 21, lineHeight: 25, weight: 800, width: 84, trackingPerPoint: -0.005, largestScale: 1.33)
    public static let body = TextStyle(size: 17, lineHeight: 24, weight: 500, width: 100, largestScale: 2)
    public static let label = TextStyle(size: 16, lineHeight: 22, weight: 700, width: 100, largestScale: 2)
    public static let detail = TextStyle(size: 15, lineHeight: 20, weight: 500, width: 100, largestScale: 2)

    public static let button = TextStyle(size: 20, lineHeight: 24, weight: 800, width: 84, largestScale: 1.25)
    public static let link = TextStyle(size: 18, lineHeight: 24, weight: 800, width: 84, largestScale: 1.25)
    public static let smallButton = TextStyle(size: 17, lineHeight: 22, weight: 800, width: 84, largestScale: 1.25)
    public static let tile = TextStyle(size: 16, lineHeight: 19, weight: 800, width: 84, largestScale: 1.3)
    public static let tag = TextStyle(size: 14, lineHeight: 18, weight: 700, width: 100, largestScale: 2)
    public static let field = TextStyle(size: 19, lineHeight: 26, weight: 600, width: 100, largestScale: 2)
}
