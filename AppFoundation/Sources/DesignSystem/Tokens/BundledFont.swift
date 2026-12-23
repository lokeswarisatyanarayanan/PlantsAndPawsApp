//
//  BundledFont.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import Core
import CoreText
import SwiftUI
import os

enum BundledFont {
    static let familyName = "Bricolage Grotesque"
    private static let fileName = "BricolageGrotesque"
    private static let weightAxis = 2_003_265_652
    private static let widthAxis = 2_003_072_104
    private static let opticalSizeAxis = 1_869_640_570
    private static let opticalSizeRange: ClosedRange<CGFloat> = 12...96

    static let isRegistered: Bool = register()

    static func font(size: CGFloat, weight: CGFloat, width: CGFloat) -> Font {
        guard let font = coreTextFont(size: size, weight: weight, width: width) else {
            return Font.custom(familyName, fixedSize: size)
        }
        return Font(font)
    }

    static func coreTextFont(size: CGFloat, weight: CGFloat, width: CGFloat) -> CTFont? {
        guard isRegistered else {
            return nil
        }
        let opticalSize = min(max(size, opticalSizeRange.lowerBound), opticalSizeRange.upperBound)
        let variation: [Int: CGFloat] = [weightAxis: weight, widthAxis: width, opticalSizeAxis: opticalSize]
        let equalWidthNumbers: [CFString: Int] = [
            kCTFontFeatureTypeIdentifierKey: kNumberSpacingType,
            kCTFontFeatureSelectorIdentifierKey: kMonospacedNumbersSelector,
        ]
        let attributes: [CFString: Any] = [
            kCTFontFamilyNameAttribute: familyName,
            kCTFontVariationAttribute: variation,
            kCTFontFeatureSettingsAttribute: [equalWidthNumbers],
        ]
        let descriptor = CTFontDescriptorCreateWithAttributes(attributes as CFDictionary)
        return CTFontCreateWithFontDescriptor(descriptor, size, nil)
    }

    private static func register() -> Bool {
        guard let url = Bundle.module.url(forResource: fileName, withExtension: "ttf") else {
            Log.logger(category: "DesignSystem").error("The bundled font file is missing.")
            return false
        }
        let didRegister = CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        if !didRegister {
            Log.logger(category: "DesignSystem").error("The bundled font could not be registered.")
        }
        return didRegister
    }
}
