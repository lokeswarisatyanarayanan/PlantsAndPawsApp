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
    name: "AppModules",
    defaultLocalization: "en",
    platforms: [.iOS(.v27)],
    products: [
        .library(name: "Domain", targets: ["Domain"]),
        .library(name: "Data", targets: ["Data"]),
        .library(name: "ExampleFeature", targets: ["ExampleFeature"]),
    ],
    dependencies: [
        .package(path: "../AppFoundation")
    ],
    targets: [
        .target(
            name: "Domain",
            dependencies: [.product(name: "Core", package: "AppFoundation")],
            swiftSettings: nonisolated
        ),
        .target(
            name: "Data",
            dependencies: [
                "Domain",
                .product(name: "Core", package: "AppFoundation"),
            ],
            swiftSettings: nonisolated
        ),
        .target(
            name: "ExampleFeature",
            dependencies: [
                "Domain",
                .product(name: "Core", package: "AppFoundation"),
                .product(name: "DesignSystem", package: "AppFoundation"),
                .product(name: "FeatureKit", package: "AppFoundation"),
            ],
            swiftSettings: mainActor
        ),
        .testTarget(name: "DomainTests", dependencies: ["Domain"], swiftSettings: nonisolated),
        .testTarget(
            name: "DataTests",
            dependencies: ["Data", "Domain", .product(name: "Core", package: "AppFoundation")],
            swiftSettings: nonisolated
        ),
        .testTarget(
            name: "ExampleFeatureTests",
            dependencies: [
                "ExampleFeature",
                "Domain",
                .product(name: "Core", package: "AppFoundation"),
                .product(name: "FeatureKit", package: "AppFoundation"),
                .product(name: "TestSupport", package: "AppFoundation"),
            ],
            swiftSettings: mainActor
        ),
    ],
    swiftLanguageModes: [.v6]
)
