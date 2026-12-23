//
//  ExampleContent.swift
//  ExampleFeature
//
//  Created by Sindhu on 23/12/26.
//

import DesignSystem
import SwiftUI

struct ExampleContent: View {
    let rows: [ExampleRow]
    let onSelect: (UUID) -> Void
    let onDelete: (UUID) -> Void

    var body: some View {
        List(rows) { row in
            rowButton(for: row)
                .swipeActions {
                    deleteButton(for: row)
                }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .overlay {
            emptyMessage
        }
    }

    private var emptyMessage: some View {
        ContentUnavailableView {
            Label {
                Text("example.empty.title", bundle: .module)
            } icon: {
                Image(systemName: "tray")
            }
        } description: {
            Text("example.empty.detail", bundle: .module)
        }
        .opacity(rows.isEmpty ? 1 : 0)
        .accessibilityHidden(!rows.isEmpty)
    }

    private func rowButton(for row: ExampleRow) -> some View {
        return Button {
            onSelect(row.id)
        } label: {
            ListRow(title: row.title, detail: row.subtitle, trailing: .chevron)
        }
        .listRowBackground(Color.clear)
        .listRowSeparator(.hidden)
    }

    private func deleteButton(for row: ExampleRow) -> some View {
        return Button(role: .destructive) {
            onDelete(row.id)
        } label: {
            Label {
                Text(verbatim: CommonWords.delete)
            } icon: {
                Image(systemName: "trash")
            }
        }
    }
}
