//
//  SettingsStoreTests.swift
//  StorageTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Storage
import Testing

@MainActor
struct SettingsStoreTests {
    private let suiteName = "SettingsStoreTests.\(UUID().uuidString)"
    private let launchCount = SettingKey(name: "launchCount", defaultValue: 0)
    private let nickname = SettingKey<String?>(name: "nickname", defaultValue: nil)

    private func makeDefaults() throws -> UserDefaults {
        return try #require(UserDefaults(suiteName: suiteName))
    }

    @Test func returnsTheDefaultWhenNothingIsStored() throws {
        let store = SettingsStore(defaults: try makeDefaults())

        #expect(store[launchCount] == 0)
        #expect(store[nickname] == nil)
    }

    @Test func keepsWrittenValuesInMemory() throws {
        let store = SettingsStore(defaults: try makeDefaults())

        store[launchCount] = 3
        store[nickname] = "Fern"

        #expect(store[launchCount] == 3)
        #expect(store[nickname] == "Fern")
    }

    @Test func writesThroughToUserDefaults() throws {
        let defaults = try makeDefaults()
        SettingsStore(defaults: defaults)[launchCount] = 7

        let reopened = SettingsStore(defaults: defaults)

        #expect(reopened[launchCount] == 7)
    }

    @Test func brokenStoredDataFallsBackToTheDefault() throws {
        let defaults = try makeDefaults()
        defaults.set(Data("not a number".utf8), forKey: launchCount.name)

        let store = SettingsStore(defaults: defaults)

        #expect(store[launchCount] == 0)
    }

    @Test func wrongStoredTypeFallsBackToTheDefault() throws {
        let defaults = try makeDefaults()
        defaults.set("seven", forKey: launchCount.name)

        let store = SettingsStore(defaults: defaults)

        #expect(store[launchCount] == 0)
    }
}
