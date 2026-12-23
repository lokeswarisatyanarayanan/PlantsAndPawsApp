//
//  ResourceTests.swift
//  DesignSystemTests
//
//  Created by Sindhu on 23/12/26.
//

import CoreText
import Testing
import UIKit

@testable import DesignSystem

struct ResourceTests {
    @Test func theBundledFontLoads() throws {
        let font = try #require(BundledFont.coreTextFont(size: 17, weight: 500, width: 100))

        let familyName = CTFontCopyFamilyName(font) as String

        #expect(familyName == BundledFont.familyName)
    }

    @Test(arguments: Art.allCases)
    func everyPictureNameHasAPicture(art: Art) {
        let picture = UIImage(named: art.rawValue, in: ResourceBundle.designSystem, with: nil)

        #expect(picture != nil)
    }

    @Test(arguments: Icon.allCases)
    func everyIconNameHasAllFourLooks(icon: Icon) {
        let pictures = IconLook.allCases.map { look in
            return UIImage(named: icon.assetName(look), in: ResourceBundle.designSystem, with: nil)
        }
        let missing = pictures.filter { picture in
            return picture == nil
        }

        #expect(pictures.count == 4)
        #expect(missing.isEmpty)
    }

    @Test func everyKitPictureAndIconHasAName() {
        let kitPictureCount = 20
        let kitIconCount = 12

        #expect(Art.allCases.count == kitPictureCount)
        #expect(Icon.allCases.count == kitIconCount)
    }
}
