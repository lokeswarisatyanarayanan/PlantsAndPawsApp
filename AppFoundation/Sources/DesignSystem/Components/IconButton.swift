//
//  IconButton.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public struct IconButton: View {
    private let image: Image
    private let spokenName: String
    private let isLoading: Bool
    private let action: () -> Void

    public init(image: Image, spokenName: String, isLoading: Bool = false, action: @escaping () -> Void) {
        self.image = image
        self.spokenName = spokenName
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            ZStack {
                symbol
                loader
            }
        }
        .buttonStyle(.floatingGlass)
        .allowsHitTesting(!isLoading)
        .accessibilityLabel(Text(verbatim: spokenName))
    }

    private var symbol: some View {
        image
            .resizable()
            .scaledToFit()
            .fontWeight(.bold)
            .frame(width: Size.smallIcon, height: Size.smallIcon)
            .opacity(isLoading ? 0 : 1)
    }

    private var loader: some View {
        BallLoader()
            .opacity(isLoading ? 1 : 0)
    }
}

#Preview("Normal") {
    IconButtonPreview()
}

#Preview("Very large text") {
    IconButtonPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct IconButtonPreview: View {
    private let backSymbol = Image(systemName: "chevron.left")
    private let closeSymbol = Image(systemName: "xmark")
    private let shareSymbol = Image(systemName: "square.and.arrow.up")
    private let editSymbol = Image(systemName: "pencil")
    private let moreSymbol = Image(systemName: "ellipsis")

    var body: some View {
        VStack(spacing: Spacing.large) {
            readyButtons
            busyAndOffButtons
            wordButton
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            leafBehind
        }
    }

    private var readyButtons: some View {
        HStack(spacing: Spacing.medium) {
            IconButton(image: backSymbol, spokenName: CommonWords.back, action: {})
            IconButton(image: closeSymbol, spokenName: CommonWords.close, action: {})
            IconButton(image: shareSymbol, spokenName: CommonWords.share, action: {})
            IconButton(image: editSymbol, spokenName: CommonWords.edit, action: {})
            IconButton(image: moreSymbol, spokenName: CommonWords.more, action: {})
        }
    }

    private var busyAndOffButtons: some View {
        HStack(spacing: Spacing.medium) {
            IconButton(image: shareSymbol, spokenName: CommonWords.share, isLoading: true, action: {})
            IconButton(image: moreSymbol, spokenName: CommonWords.more, action: {})
                .disabled(true)
        }
    }

    private var wordButton: some View {
        Button(action: {}) {
            Text(verbatim: PreviewWords.add)
        }
        .buttonStyle(.floatingGlass)
    }

    private var leafBehind: some View {
        Art.leaf.image
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
    }
}
