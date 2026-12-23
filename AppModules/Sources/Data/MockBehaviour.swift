//
//  MockBehaviour.swift
//  Data
//
//  Created by Sindhu on 23/12/26.
//

import Core

public enum MockBehaviour: String, CaseIterable, Sendable {
    case normal
    case slow
    case offline
    case failing
    case empty

    public static let launchArgument = "-mock"
    public static let slowDelay: Duration = .seconds(2)

    public init(arguments: [String]) {
        guard let flagIndex = arguments.firstIndex(of: MockBehaviour.launchArgument) else {
            self = .normal
            return
        }
        let valueIndex = arguments.index(after: flagIndex)
        guard valueIndex < arguments.endIndex, let behaviour = MockBehaviour(rawValue: arguments[valueIndex]) else {
            self = .normal
            return
        }
        self = behaviour
    }

    public var failure: AppError? {
        switch self {
        case .offline:
            return .offline
        case .failing:
            return .unreachable
        case .normal, .slow, .empty:
            return nil
        }
    }
}
