//
//  Log.swift
//  Core
//
//  Created by Sindhu on 23/12/26.
//

import Foundation
import os

public enum Log {
    public static func logger(category: String) -> Logger {
        return Logger(subsystem: subsystem, category: category)
    }

    public static func signposter(category: String) -> OSSignposter {
        return OSSignposter(subsystem: subsystem, category: category)
    }

    private static var subsystem: String {
        return Bundle.main.bundleIdentifier ?? "app"
    }
}
