//
//  Router.swift
//  FeatureKit
//
//  Created by Sindhu on 23/12/26.
//

import Observation

@Observable
public final class Router<Route: Hashable> {
    public var path: [Route]

    public init(path: [Route] = []) {
        self.path = path
    }

    public func push(_ route: Route) {
        path.append(route)
    }

    public func pop() {
        if !path.isEmpty {
            path.removeLast()
        }
    }

    public func popToRoot() {
        path.removeAll()
    }

    public func replace(with routes: [Route]) {
        path = routes
    }
}
