// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
import PackageDescription

let package = Package(
    name: "JitsiMeetSDK",
    platforms: [.iOS("15.1")],
    products: [
        .library(
            name: "JitsiMeetSDK",
            targets: ["JitsiMeetSDKWrapper"]
        ),
        .library(
            name: "JitsiMeetSDKLite",
            targets: ["JitsiMeetSDKLiteWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/jitsi/webrtc", from: "155.0.1"),
        .package(url: "https://github.com/Giphy/giphy-ios-sdk", exact: "2.2.16")
    ],
    targets: [
        .binaryTarget(
            name: "JitsiMeetSDK",
            path: "Frameworks/JitsiMeetSDK.xcframework"
        ),
        .binaryTarget(
            name: "hermes",
            path: "Frameworks/hermesvm.xcframework"
        ),
        .target(
            name: "JitsiMeetSDKWrapper",
            dependencies: [
                .target(name: "JitsiMeetSDK"),
                .target(name: "hermes"),
                .product(name: "WebRTC", package: "webrtc"),
                .product(name: "GiphyUISDK", package: "giphy-ios-sdk")
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "JitsiMeetSDKLite",
            path: "lite/Frameworks/JitsiMeetSDK.xcframework"
        ),
        .binaryTarget(
            name: "hermesLite",
            path: "lite/Frameworks/hermesvm.xcframework"
        ),
        .target(
            name: "JitsiMeetSDKLiteWrapper",
            dependencies: [
                .target(name: "JitsiMeetSDKLite"),
                .target(name: "hermesLite"),
                .product(name: "WebRTC", package: "webrtc")
            ],
            path: "lite/Sources"
        )
    ]
)
