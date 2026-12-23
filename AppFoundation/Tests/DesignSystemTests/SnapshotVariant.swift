//
//  SnapshotVariant.swift
//  DesignSystemTests
//
//  Created by Sindhu on 23/12/26.
//

import UIKit

enum SnapshotVariant: String, CaseIterable, Sendable {
    case normal
    case veryLargeText

    var traits: UITraitCollection {
        return UITraitCollection { traits in
            traits.userInterfaceStyle = .light
            traits.preferredContentSizeCategory = self == .veryLargeText ? .accessibilityExtraExtraExtraLarge : .large
        }
    }

    var heightScale: CGFloat {
        return self == .veryLargeText ? 2 : 1
    }
}
