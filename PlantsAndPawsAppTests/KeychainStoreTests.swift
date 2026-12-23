//
//  KeychainStoreTests.swift
//  PlantsAndPawsAppTests
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import Storage
import Testing

struct KeychainStoreTests {
    private let keychain = KeychainStore(service: "KeychainStoreTests.\(UUID().uuidString)")

    @Test func missingValueIsNil() throws {
        #expect(try keychain.data(for: "token") == nil)
    }

    @Test func setThenReadThenRemove() throws {
        try keychain.set(Data("first".utf8), for: "token")
        try keychain.set(Data("second".utf8), for: "token")

        #expect(try keychain.data(for: "token") == Data("second".utf8))

        try keychain.remove("token")
        #expect(try keychain.data(for: "token") == nil)
    }

    @Test func removingAMissingValueSucceeds() throws {
        try keychain.remove("never stored")
    }
}
