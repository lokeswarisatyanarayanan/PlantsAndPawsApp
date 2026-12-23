//
//  SettingKey.swift
//  Storage
//
//  Created by Sindhu on 23/12/26.
//

public struct SettingKey<Value: Codable & Sendable>: Sendable {
    public let name: String
    public let defaultValue: Value

    public init(name: String, defaultValue: Value) {
        self.name = name
        self.defaultValue = defaultValue
    }
}
