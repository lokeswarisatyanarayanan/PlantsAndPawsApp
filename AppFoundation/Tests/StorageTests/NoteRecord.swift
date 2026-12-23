//
//  NoteRecord.swift
//  StorageTests
//
//  Created by Sindhu on 23/12/26.
//

import SwiftData

@Model
final class NoteRecord {
    var number: Int = 0
    var text: String = ""

    init(number: Int, text: String) {
        self.number = number
        self.text = text
    }
}
