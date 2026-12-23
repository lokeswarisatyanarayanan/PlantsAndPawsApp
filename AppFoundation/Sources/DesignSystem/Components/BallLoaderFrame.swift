//
//  BallLoaderFrame.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

private enum BallBounce {
    static let squashEnd: Double = 0.12
    static let peak: Double = 0.52
    static let squashed = CGSize(width: 1.16, height: 0.82)
    static let stretched = CGSize(width: 0.96, height: 1.05)
    static let round = CGSize(width: 1, height: 1)
    static let heightShare: CGFloat = 1.62
    static let liftShare: CGFloat = 0.58
    static let floorGap: CGFloat = 3
    static let floorWidthShare: CGFloat = 0.72
    static let floorWidthNear: Double = 1.1
    static let floorWidthFar: Double = 0.55
    static let floorOpacityFar: Double = 0.2
    static let fullTurn: Double = 360
}

struct BallLoaderFrame: View {
    let size: CGFloat
    let bounce: Double
    let roll: Double

    var body: some View {
        ZStack(alignment: .bottom) {
            Capsule()
                .fill(.foreground)
                .frame(width: size * BallBounce.floorWidthShare, height: Stroke.chosen)
                .scaleEffect(x: blend(from: BallBounce.floorWidthNear, to: BallBounce.floorWidthFar, by: lift))
                .opacity(blend(from: Fade.off, to: BallBounce.floorOpacityFar, by: lift))
            Icon.walk.image(.solid)
                .resizable()
                .scaledToFit()
                .rotationEffect(.degrees(roll * BallBounce.fullTurn))
                .frame(width: size, height: size)
                .scaleEffect(x: squash.width, y: squash.height, anchor: .bottom)
                .offset(y: -BallBounce.floorGap - lift * size * BallBounce.liftShare)
        }
        .frame(width: size, height: size * BallBounce.heightShare, alignment: .bottom)
        .accessibilityHidden(true)
    }

    private var rising: Double {
        return (bounce - BallBounce.squashEnd) / (BallBounce.peak - BallBounce.squashEnd)
    }

    private var falling: Double {
        return (bounce - BallBounce.peak) / (1 - BallBounce.peak)
    }

    private var lift: Double {
        if bounce < BallBounce.squashEnd {
            return 0
        }
        if bounce < BallBounce.peak {
            return 1 - (1 - rising) * (1 - rising)
        }
        return 1 - falling * falling
    }

    private var squash: CGSize {
        if bounce < BallBounce.squashEnd {
            return blend(from: BallBounce.squashed, to: BallBounce.stretched, by: bounce / BallBounce.squashEnd)
        }
        if bounce < BallBounce.peak {
            return blend(from: BallBounce.stretched, to: BallBounce.round, by: rising)
        }
        return blend(from: BallBounce.round, to: BallBounce.squashed, by: falling * falling * falling)
    }

    private func blend(from start: Double, to end: Double, by amount: Double) -> Double {
        return start + (end - start) * amount
    }

    private func blend(from start: CGSize, to end: CGSize, by amount: Double) -> CGSize {
        return CGSize(
            width: blend(from: start.width, to: end.width, by: amount),
            height: blend(from: start.height, to: end.height, by: amount)
        )
    }
}
