//
//  ChoosableTilt.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

public enum ChoosableTilt: Sendable {
    case left
    case right

    func degrees(for shape: ChoosableShape) -> Double {
        return self == .left ? -shape.tiltDegrees : shape.tiltDegrees
    }
}
