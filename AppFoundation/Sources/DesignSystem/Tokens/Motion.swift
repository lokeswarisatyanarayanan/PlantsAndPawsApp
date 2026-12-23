//
//  Motion.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public enum Motion {
    public static let tap: Animation = .easeOut(duration: 0.12)
    public static let quick: Animation = .snappy(duration: 0.2)
    public static let standard: Animation = .smooth(duration: 0.35)
    public static let stick: Animation = .spring(duration: 0.34, bounce: 0.45)
    public static let sheet: Animation = .spring(duration: 0.34, bounce: 0)

    public static func animation(_ animation: Animation, reduceMotion: Bool) -> Animation? {
        return reduceMotion ? nil : animation
    }
}
