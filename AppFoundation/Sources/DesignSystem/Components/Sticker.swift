//
//  Sticker.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct Sticker: View {
    @Environment(\.theme) private var theme

    private let image: Image
    private let description: String?

    public init(image: Image, description: String? = nil) {
        self.image = image
        self.description = description
    }

    public var body: some View {
        image
            .resizable()
            .scaledToFit()
            .shadow(
                color: theme.ink.opacity(Shadow.sticker.opacity), radius: 0,
                x: Shadow.sticker.offset.width, y: Shadow.sticker.offset.height
            )
            .accessibilityHidden(description == nil)
            .accessibilityLabel(Text(verbatim: description ?? ""))
    }
}

#Preview("Normal") {
    StickerPreview()
}

#Preview("Very large text") {
    StickerPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct StickerPreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: Spacing.large) {
            Sticker(image: Art.lennon.image, description: PreviewWords.petName)
                .frame(maxHeight: .infinity)
            HStack(spacing: Spacing.medium) {
                Sticker(image: Art.potsHello.image)
                Sticker(image: Art.olive.image)
                Sticker(image: Icon.food.image(.sticker))
            }
            .frame(height: Size.face)
        }
        .padding(Spacing.large)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.page)
    }
}
