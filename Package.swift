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
            .upToNextMinor(from: "15.21.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-IronSource/releases/download/15.21.0/TPIronSourceAdapter-15.21.0.xcframework.zip",
            checksum: "3c39371bb26dddc1959feb015acd66325cc2c09527921f352303e751b6eb0c33"
        ),
    ]
)
