//
//  ChoosableBackground.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

struct ChoosableBackground: View {
    @Environment(\.theme) private var theme

    let isChosen: Bool
    let shape: ChoosableShape

    var body: some View {
        ZStack {
            outerShape
                .fill(theme.pink.opacity(shape.shadow.opacity))
                .padding(-shape.edgeWidth)
                .offset(shape.shadow.offset)
                .opacity(isChosen ? 1 : 0)
            outerShape
                .fill(theme.ink)
                .padding(-shape.edgeWidth)
                .opacity(isChosen ? 1 : 0)
            innerShape
                .fill(theme.card)
            innerShape
                .strokeBorder(theme.line, lineWidth: Stroke.line)
                .opacity(isChosen ? 0 : 1)
        }
    }

    private var innerShape: RoundedRectangle {
        return RoundedRectangle(cornerRadius: shape.cornerRadius)
    }

    private var outerShape: RoundedRectangle {
        return RoundedRectangle(cornerRadius: shape.cornerRadius + shape.edgeWidth)
    }
}
