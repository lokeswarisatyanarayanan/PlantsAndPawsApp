//
//  NoAnalytics.swift
//  Core
//
//  Created by Sindhu on 23/12/26.
//

public struct NoAnalytics: Analytics {
    public init() {}

    public func track(_ event: String, properties: [String: String]) {}
}
