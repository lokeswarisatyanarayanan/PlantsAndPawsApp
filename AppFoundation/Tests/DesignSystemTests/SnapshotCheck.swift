//
//  SnapshotCheck.swift
//  DesignSystemTests
//
//  Created by Sindhu on 23/12/26.
//

import DesignSystem
import SnapshotTesting
import SwiftUI

func checkSnapshot(
    of view: some View,
    variant: SnapshotVariant,
    height: CGFloat = 260,
    fileID: StaticString = #fileID,
    file filePath: StaticString = #filePath,
    testName: String = #function,
    line: UInt = #line,
    column: UInt = #column
) {
    let framed =
        view
        .padding(Spacing.medium)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.standard.page)
    let size = CGSize(width: 390, height: height * variant.heightScale)

    assertSnapshot(
        of: framed,
        as: .image(layout: .fixed(width: size.width, height: size.height), traits: variant.traits),
        named: variant.rawValue,
        fileID: fileID,
        file: filePath,
        testName: testName,
        line: line,
        column: column
    )
}
