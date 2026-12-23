//
//  ListRowTrailingView.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

struct ListRowTrailingView: View {
    @Environment(\.theme) private var theme

    let trailing: ListRowTrailing

    var body: some View {
        switch trailing {
        case .nothing:
            EmptyView()
        case .chevron:
            Image(systemName: "chevron.right")
                .textStyle(Typography.label)
                .foregroundStyle(theme.inkSoft)
                .accessibilityHidden(true)
        case .image(let image):
            image
                .resizable()
                .scaledToFit()
                .frame(width: Size.icon, height: Size.icon)
                .accessibilityHidden(true)
        case .text(let text):
            Text(verbatim: text)
                .textStyle(Typography.label)
                .foregroundStyle(theme.inkSoft)
        case .tag(let title, let kind):
            Tag(title: title, kind: kind)
        }
    }
}
