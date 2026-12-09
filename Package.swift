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
            .exact("15.19.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-IronSource/releases/download/15.19.0/TPIronSourceAdapter-15.19.0.xcframework.zip",
            checksum: "787c1add09ad9c16fd1624257f4959e9e0a06965c6e6667735ca316c4bb3e655"
        ),
    ]
)
