//
//  DeepLink.swift
//  PlantsAndPawsApp
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

nonisolated enum DeepLink {
    static func routes(for url: URL) -> [Route]? {
        guard url.host() == "items" else {
            return nil
        }
        let parts = url.pathComponents.filter { part in
            return part != "/"
        }
        guard let first = parts.first else {
            return []
        }
        guard parts.count == 1, let id = UUID(uuidString: first) else {
            return nil
        }
        return [.itemDetail(id)]
    }
}
