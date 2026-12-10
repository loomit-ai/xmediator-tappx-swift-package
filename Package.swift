// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorTappx",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorTappx", targets: ["XMediatorTappxTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/tappx-com/TappxSDK-swift-package-manager.git", exact: "4.2.17"),
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", .upToNextMajor(from: "1.163.0")),
    ],
    targets: [
        .target(
            name: "XMediatorTappxTarget",
            dependencies: [
                .target(name: "XMediatorTappx"),
                .product(name: "XMediator", package: "xmediator-swift-package"),
                .product(name: "TappxSDK", package: "TappxSDK-swift-package-manager"),
            ],
            path: "XMediatorTappxTarget",
            linkerSettings: []
        ),
        .binaryTarget(
            name: "XMediatorTappx",
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorTappx/XMediatorTappx-4.2.17.0.zip",
            checksum: "734179c633aa2e8dde3e1b3ffc4d33e3937deecb440cf30c8c44f75ec8b64e83"
        ),
    ]
)
