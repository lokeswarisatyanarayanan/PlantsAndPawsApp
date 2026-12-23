//
//  ChoosableShape.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import CoreGraphics

public enum ChoosableShape: Sendable {
    case tile
    case chip
    case row

    var cornerRadius: CGFloat {
        switch self {
        case .tile:
            return Radius.tile
        case .chip:
            return Radius.chip
        case .row:
            return Radius.large
        }
    }

    var edgeWidth: CGFloat {
        return self == .tile ? Stroke.chosenTile : Stroke.chosen
    }

    var shadow: HardShadow {
        return self == .tile ? Shadow.chosenTile : Shadow.chosen
    }

    var tiltDegrees: Double {
        return self == .tile ? Tilt.chosenTile : 0
    }
}
