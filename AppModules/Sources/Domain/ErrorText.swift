//
//  ErrorText.swift
//  Domain
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Foundation

public enum ErrorText {
    public static var loadingFailed: String {
        return String(localized: "error.loadingFailed", bundle: .module)
    }

    public static func message(for error: any Error) -> String {
        if let titleError = error as? ItemTitleError {
            return message(for: titleError)
        }
        if let appError = error as? AppError {
            return message(for: appError)
        }
        return String(localized: "error.server", bundle: .module)
    }

    private static func message(for error: ItemTitleError) -> String {
        switch error {
        case .empty:
            return String(localized: "error.titleEmpty", bundle: .module)
        case .tooLong(let maximum):
            return String(localized: "error.titleTooLong \(maximum)", bundle: .module)
        }
    }

    private static func message(for error: AppError) -> String {
        switch error {
        case .offline:
            return String(localized: "error.offline", bundle: .module)
        case .unreachable:
            return String(localized: "error.server", bundle: .module)
        case .storage:
            return String(localized: "error.notSaved", bundle: .module)
        case .unexpected:
            return String(localized: "error.server", bundle: .module)
        }
    }
}
