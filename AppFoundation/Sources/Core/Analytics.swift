//
//  Analytics.swift
//  Core
//
//  Created by Sindhu on 23/12/26.
//

public protocol Analytics: Sendable {
    func track(_ event: String, properties: [String: String])
}
