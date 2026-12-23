//
//  ExamplePreviews.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import DesignSystem
import SwiftUI

#Preview("List") {
    ExampleContentPreview(rows: ExamplePreviewSamples.rows)
}

#Preview("Empty") {
    ExampleContentPreview(rows: [])
}

#Preview("Very large text") {
    ExampleContentPreview(rows: ExamplePreviewSamples.rows)
        .dynamicTypeSize(.accessibility5)
}

private struct ExampleContentPreview: View {
    @Environment(\.theme) private var theme

    let rows: [ExampleRow]

    var body: some View {
        NavigationStack {
            ExampleContent(rows: rows, onSelect: ignoreTap, onDelete: ignoreTap)
                .background(theme.page)
        }
    }

    private func ignoreTap(on id: UUID) {
    }
}
