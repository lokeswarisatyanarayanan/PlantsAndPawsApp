//
//  BallLoader.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

private enum BallTiming {
    static let bounceSeconds: Double = 0.9
    static let rollSeconds: Double = 1.8
    static let restingBounce: Double = 0.12
}

public struct BallLoader: View {
    public static let usualSize: CGFloat = 17

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isMotionFrozen) private var isMotionFrozen
    @ScaledMetric(relativeTo: .body) private var textScale: CGFloat = 1

    private let size: CGFloat

    public init(size: CGFloat = BallLoader.usualSize) {
        self.size = size
    }

    public var body: some View {
        if reduceMotion || isMotionFrozen {
            BallLoaderFrame(size: scaledSize, bounce: BallTiming.restingBounce, roll: 0)
        } else {
            TimelineView(.animation) { timeline in
                let seconds = timeline.date.timeIntervalSinceReferenceDate
                BallLoaderFrame(
                    size: scaledSize,
                    bounce: part(of: seconds, every: BallTiming.bounceSeconds),
                    roll: part(of: seconds, every: BallTiming.rollSeconds)
                )
            }
        }
    }

    private func part(of seconds: Double, every length: Double) -> Double {
        return seconds.truncatingRemainder(dividingBy: length) / length
    }

    private var scaledSize: CGFloat {
        return size * Typography.button.scale(for: textScale)
    }
}

#Preview("Normal") {
    BallLoaderPreview()
}

#Preview("Very large text") {
    BallLoaderPreview()
        .dynamicTypeSize(.accessibility5)
}

private struct BallLoaderPreview: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: Spacing.large) {
            BallLoader()
            HStack(spacing: Spacing.small) {
                BallLoader()
                Text(verbatim: PreviewWords.loadingButton)
                    .textStyle(Typography.row)
            }
            BallLoader()
                .foregroundStyle(theme.page)
                .padding(Spacing.medium)
                .background(theme.ink, in: RoundedRectangle(cornerRadius: Radius.control))
            BallLoader(size: Size.icon)
                .foregroundStyle(theme.green)
        }
        .foregroundStyle(theme.ink)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(theme.page)
    }
}
