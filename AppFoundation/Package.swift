// swift-tools-version: 6.4

import Foundation
import PackageDescription

let strict: [SwiftSetting] =
    ProcessInfo.processInfo.environment["STRICT_WARNINGS"] == "1" ? [.treatAllWarnings(as: .error)] : []

let nonisolated: [SwiftSetting] =
    [
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableUpcomingFeature("InferIsolatedConformances"),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("MemberImportVisibility"),
    ] + strict

let mainActor: [SwiftSetting] = nonisolated + [.defaultIsolation(MainActor.self)]

let package = Package(
    name: "AppFoundation",
    defaultLocalization: "en",
    platforms: [.iOS(.v27)],
    products: [
        .library(name: "Core", targets: ["Core"]),
        .library(name: "Networking", targets: ["Networking"]),
        .library(name: "Storage", targets: ["Storage"]),
        .library(name: "DesignSystem", targets: ["DesignSystem"]),
        .library(name: "FeatureKit", targets: ["FeatureKit"]),
        .library(name: "TestSupport", targets: ["TestSupport"]),
    ],
    dependencies: [
        .package(url: "https://github.com/pointfreeco/swift-snapshot-testing", from: "1.18.0")
    ],
    targets: [
        .target(name: "Core", swiftSettings: nonisolated),
        .target(name: "Networking", dependencies: ["Core"], swiftSettings: nonisolated),
        .target(name: "Storage", dependencies: ["Core"], swiftSettings: nonisolated),
        .target(
            name: "DesignSystem",
            dependencies: ["Core"],
            resources: [.process("Resources")],
            swiftSettings: nonisolated
        ),
        .target(name: "FeatureKit", dependencies: ["Core", "DesignSystem"], swiftSettings: mainActor),
        .target(name: "TestSupport", dependencies: ["Core"], swiftSettings: nonisolated),
        .testTarget(name: "CoreTests", dependencies: ["Core"], swiftSettings: nonisolated),
        .testTarget(name: "TestSupportTests", dependencies: ["TestSupport", "Core"], swiftSettings: nonisolated),
        .testTarget(name: "NetworkingTests", dependencies: ["Networking"], swiftSettings: nonisolated),
        .testTarget(name: "StorageTests", dependencies: ["Storage", "Core"], swiftSettings: nonisolated),
        .testTarget(
            name: "DesignSystemTests",
            dependencies: [
                "DesignSystem",
                .product(name: "SnapshotTesting", package: "swift-snapshot-testing"),
            ],
            exclude: ["__Snapshots__"],
            swiftSettings: mainActor
        ),
        .testTarget(name: "FeatureKitTests", dependencies: ["FeatureKit"], swiftSettings: mainActor),
    ],
    swiftLanguageModes: [.v6]
)
