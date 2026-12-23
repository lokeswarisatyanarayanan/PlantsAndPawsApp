//
//  ExamplePreviewSamples.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import Foundation

enum ExamplePreviewSamples {
    static var rows: [ExampleRow] {
        return [
            ExampleRow(id: UUID(), title: PreviewWords.firstItem, subtitle: PreviewWords.time),
            ExampleRow(id: UUID(), title: PreviewWords.secondItem, subtitle: PreviewWords.time),
            ExampleRow(id: UUID(), title: PreviewWords.thirdItem, subtitle: PreviewWords.time),
        ]
    }
}
