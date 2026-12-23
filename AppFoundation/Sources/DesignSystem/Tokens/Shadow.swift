//
//  Shadow.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import CoreGraphics

public enum Shadow {
    public static let sticker = HardShadow(offset: CGSize(width: 2, height: 3), opacity: 0.85)
    public static let chosen = HardShadow(offset: CGSize(width: 2.5, height: 4), opacity: 1)
    public static let chosenTile = HardShadow(offset: CGSize(width: 4, height: 6), opacity: 1)
}
