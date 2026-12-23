//
//  Art.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public enum Art: String, CaseIterable, Sendable {
    case caramel
    case cartney
    case catBlack = "cat_black"
    case catTux = "cat_tux"
    case disco
    case discoSpin = "disco_spin"
    case easy
    case georgie
    case leaf
    case lennon
    case mochi
    case nila
    case olive
    case potsGone = "pots_gone"
    case potsHappy = "pots_happy"
    case potsHello = "pots_hello"
    case potsPeek = "pots_peek"
    case potsSleep = "pots_sleep"
    case professor
    case swirl = "swirlv"

    public var image: Image {
        return Image(rawValue, bundle: .module)
    }
}
