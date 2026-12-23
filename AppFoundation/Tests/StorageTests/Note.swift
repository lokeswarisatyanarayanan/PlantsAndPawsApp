//
//  Note.swift
//  StorageTests
//
//  Created by Sindhu on 23/12/26.
//

import Core

struct Note: Storable {
    struct Query: Sendable {
        var limit: Int?
    }

    let id: Int
    var text: String
}
