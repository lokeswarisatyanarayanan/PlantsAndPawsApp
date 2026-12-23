//
//  SettingsStore.swift
//  Storage
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Foundation
import Observation
import os

@MainActor
@Observable
public final class SettingsStore {
    private var changedValues: [String: any Sendable] = [:]

    @ObservationIgnored private var loadedValues: [String: any Sendable] = [:]
    @ObservationIgnored private let defaults: UserDefaults
    @ObservationIgnored private let logger = Log.logger(category: "Settings")

    public init(defaults: UserDefaults) {
        self.defaults = defaults
    }

    public subscript<Value>(key: SettingKey<Value>) -> Value {
        get {
            if let changed = changedValues[key.name] as? Value {
                return changed
            }
            if let loaded = loadedValues[key.name] as? Value {
                return loaded
            }
            let stored = storedValue(for: key) ?? key.defaultValue
            loadedValues[key.name] = stored
            return stored
        }
        set {
            changedValues[key.name] = newValue
            do {
                defaults.set(try JSONEncoder().encode(newValue), forKey: key.name)
            } catch {
                logger.error("Saving setting \(key.name, privacy: .public) failed")
            }
        }
    }

    private func storedValue<Value>(for key: SettingKey<Value>) -> Value? {
        guard let data = defaults.data(forKey: key.name) else {
            return nil
        }
        do {
            return try JSONDecoder().decode(Value.self, from: data)
        } catch {
            logger.error("Setting \(key.name, privacy: .public) is unreadable, using its default")
            return nil
        }
    }
}
