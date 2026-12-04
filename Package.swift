// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SnowOfwModule",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SnowOfwModule",
            targets: ["SnowOfwModule", "SnowOfwModuleTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/adison-ads/adison-offerwall-ios-sdk", exact: "5.5.2")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .binaryTarget(
            name: "SnowOfwModule",
            url: "https://github.com/adison-ads/adison-ofw-module-snow-ios/releases/download/0.14.0/SnowOfwModule.zip",
            checksum: "491952e10e033bbd0c8565bd1ba5c7e8e73391a8a16026010ae89586e9d2e203"
        ),
        .target(
            name: "SnowOfwModuleTarget",
            dependencies: [.product(name: "AdisonOfferwallSDK", package: "adison-offerwall-ios-sdk")],
            path: "Sources"
        )
    ]
)
