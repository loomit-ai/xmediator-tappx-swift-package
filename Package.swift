// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorTappx",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorTappx", targets: ["XMediatorTappxTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/tappx-com/TappxSDK-swift-package-manager.git", exact: "4.2.16"),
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
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorTappx/XMediatorTappx-4.2.16.0.zip",
            checksum: "ae114993b43b092d6cd4958fba6b3e176dc91939fdfb0385d5ca241cadc0b40d"
        ),
    ]
)
