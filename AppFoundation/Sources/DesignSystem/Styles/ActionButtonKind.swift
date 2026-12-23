//
//  ActionButtonKind.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

public enum ActionButtonKind: Sendable {
    case main
    case quiet
    case pink
    case text
    case danger
    case dangerFilled

    var hasFill: Bool {
        return self != .text && self != .danger
    }
}
