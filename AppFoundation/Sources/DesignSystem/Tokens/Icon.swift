//
//  Icon.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public enum Icon: String, CaseIterable, Sendable {
    case today
    case family
    case reminders
    case records
    case food
    case water
    case walk
    case medicine
    case brush
    case vet
    case repot
    case mist

    public func image(_ look: IconLook) -> Image {
        return Image(assetName(look), bundle: .module)
    }

    func assetName(_ look: IconLook) -> String {
        return rawValue + "_" + look.rawValue
    }
}
