//
//  AppEnvironment.swift
//  PlantsAndPawsApp
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Foundation

nonisolated struct AppEnvironment: Equatable, Sendable {
    enum Name: String, Sendable {
        case dev
        case prod
    }

    let name: Name
    let apiHost: String?
    let urlScheme: String?
    let featureFlags: FeatureFlags

    init(info: [String: Any]) {
        let text = { (key: String) -> String? in
            guard let value = info[key] as? String, !value.isEmpty else {
                return nil
            }
            return value
        }
        self.name = text("AppEnvironment").flatMap(Name.init(rawValue:)) ?? .prod
        self.apiHost = text("APIHost")
        self.urlScheme = text("AppURLScheme")
        self.featureFlags = FeatureFlags(list: text("FeatureFlags") ?? "")
    }

    static var current: AppEnvironment {
        return AppEnvironment(info: Bundle.main.infoDictionary ?? [:])
    }
}
