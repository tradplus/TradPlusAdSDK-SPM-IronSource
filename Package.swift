// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TradPlusIronSourceAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusIronSourceAdapter",
            targets: ["TradPlusIronSourceAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .exact("15.20.1")
        ),
        .package(
            url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package.git",
            .exact("9.8.0")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusIronSourceAdapter",
            dependencies: [
                .target(name: "TPIronSourceAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
            ],
            path: ".",
            sources: ["Sources/TradPlusIronSourceAdapter/TradPlusIronSourceAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPIronSourceAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-IronSource/releases/download/15.20.1/TPIronSourceAdapter-15.20.1.xcframework.zip",
            checksum: "9c4325e00042f9073233e4477f926f89f26ad06bb2d6bf5fa66530860a63c868"
        ),
    ]
)
