// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationGromoreAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "TPNMediationGromoreAdapter",
            targets: ["TPNMediationGromoreAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "8.0.2")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkGromoreAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkGromoreAdapter/80002.2.0/AnyThinkGromoreAdapter-80002.2.0.zip",
            checksum: "71d93db1a3b94b93c52ddf439067965f46efaba9310627fc5d99a10735a2f7af"
        ),
        .target(
            name: "TPNMediationGromoreAdapterTarget",
            dependencies: [
                "AnyThinkGromoreAdapter",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "BUAdSDK", package: "Ads-CN"),
                .product(name: "CSJMediation", package: "Ads-CN")
            ],
            path: "Sources/TPNMediationGromoreAdapterTarget"
        )
    ]
)
