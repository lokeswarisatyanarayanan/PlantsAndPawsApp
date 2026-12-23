//
//  MainFlowUITests.swift
//  PlantsAndPawsAppUITests
//
//  Created by Sindhu on 23/12/26.
//

import XCTest

final class MainFlowUITests: XCTestCase {
    @MainActor
    func testAddingAnItemShowsItInTheList() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["No Items Yet"].waitForExistence(timeout: 15))

        app.buttons["Add Item"].firstMatch.tap()
        let titleField = app.textFields["Title"]
        XCTAssertTrue(titleField.waitForExistence(timeout: 5))
        titleField.typeText("Water the fern")
        app.buttons["Add"].firstMatch.tap()

        let newRow = app.descendants(matching: .any)
            .matching(NSPredicate(format: "label CONTAINS %@", "Water the fern"))
            .firstMatch
        XCTAssertTrue(newRow.waitForExistence(timeout: 5))
    }
}
