//
//  Setting.swift
//  Storage
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

@MainActor
@propertyWrapper
public struct Setting<Value: Codable & Sendable>: DynamicProperty {
    @Environment(SettingsStore.self) private var store

    private let key: SettingKey<Value>

    public init(_ key: SettingKey<Value>) {
        self.key = key
    }

    public var wrappedValue: Value {
        get {
            return store[key]
        }
        nonmutating set {
            store[key] = newValue
        }
    }

    public var projectedValue: Binding<Value> {
        return Binding(
            get: {
                return store[key]
            },
            set: { newValue in
                store[key] = newValue
            }
        )
    }
}
