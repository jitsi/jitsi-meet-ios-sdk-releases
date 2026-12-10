# Jitsi Meet iOS SDK releases

This repository contains the binaries for the **[Jitsi Meet] iOS SDK**. Each
release is tagged in this repository and contains the following frameworks:

- Full SDK: `Frameworks/JitsiMeetSDK.xcframework` and `Frameworks/hermesvm.xcframework`
- Lite SDK: `lite/Frameworks/JitsiMeetSDK.xcframework` and `lite/Frameworks/hermesvm.xcframework`

The minimum iOS version is 15.1.

## Using the SDK

> [!IMPORTANT]
> Starting December 2, 2026, we do not distribute the iOS SDK with CocoaPods.
> To add the SDK to your app, use SwiftPM.

### Swift Package Manager (SwiftPM)

The package has two products: `JitsiMeetSDK` (full SDK) and `JitsiMeetSDKLite` (Lite SDK).
Choose **only one** product. **Do not add both products to the same target or app.**

Always use an exact version, with the tag that matches your product:

| Product | Tag | Example |
|---|---|---|
| `JitsiMeetSDK` | `X.Y.Z` | `13.4.0` |
| `JitsiMeetSDKLite` | `X.Y.Z-lite` | `13.4.0-lite` |

In Xcode:

1. Select **File > Add Package Dependencies…**.
2. Enter this URL: `https://github.com/jitsi/jitsi-meet-ios-sdk-releases.git`.
3. Set **Dependency Rule** to **Exact Version** and enter the tag.
4. Add the product to your app target.

In a `Package.swift` file, set the iOS platform to 15.1 or later, and add the package and the product:

```swift
platforms: [
    .iOS("15.1")
],
dependencies: [
    .package(url: "https://github.com/jitsi/jitsi-meet-ios-sdk-releases.git", exact: "13.4.0")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "JitsiMeetSDK", package: "jitsi-meet-ios-sdk-releases")
        ]
    )
]
```

For the Lite SDK, use `exact: "13.4.0-lite"` and the `JitsiMeetSDKLite` product:

```swift
.product(name: "JitsiMeetSDKLite", package: "jitsi-meet-ios-sdk-releases")
```

To upgrade, change the exact version to the new tag.

SwiftPM also adds the WebRTC dependency of the SDK, and the Giphy dependency for the full SDK.

> [!WARNING]
> **Known issue in SDK `13.4.0`:** with SwiftPM, the full SDK crashes when the app starts.
> SwiftPM selects Giphy `2.4.0`, but the SDK needs Giphy `2.2.16`.
> The crash log shows `Symbol not found` in `GiphyUISDK`.
> The Lite SDK does not use Giphy, so this issue does not affect it.
>
> To prevent the crash, add Giphy `2.2.16` to your app with an exact version.
>
> In Xcode:
>
> 1. Select **File > Add Package Dependencies…**.
> 2. Enter this URL: `https://github.com/Giphy/giphy-ios-sdk`.
> 3. Set **Dependency Rule** to **Exact Version** and enter `2.2.16`.
> 4. Add the `GiphyUISDK` product to your app target.
>
> In a `Package.swift` file, add the package and the product:
>
> ```swift
> .package(url: "https://github.com/Giphy/giphy-ios-sdk", exact: "2.2.16")
> ```
>
> ```swift
> .product(name: "GiphyUISDK", package: "giphy-ios-sdk")
> ```
>
> The next SDK release fixes this issue.
> When you upgrade to that release, remove the Giphy dependency from your app.

#### Why an exact version

Both products come from the same package, so SwiftPM puts all tags in one version list.
SwiftPM sorts `13.4.0-lite` before `13.4.0`, so a version range never selects a `-lite` tag.
Examples of a version range are `from: "13.4.0"` and **Up to Next Major Version** in Xcode.
Also, for releases `13.3.2` to `13.4.0`, the full tag contains the Lite build of the previous release.
An exact version gives each product the build from its own tag.

### Project setup

After you add the SDK with SwiftPM, configure your project.

Bitcode is not supported, so turn it off for your project.

The SDK uses Swift code, so make sure you select `Always Embed Swift Standard Libraries`
in your project.

Since the SDK requests camera and microphone access, make sure to include the
required entries for `NSCameraUsageDescription` and `NSMicrophoneUsageDescription`
in your `Info.plist` file.

In order for app to properly work in the background, select the "audio" and "voip"
background modes.

Last, since the SDK shows and hides the status bar based on the conference state,
you may want to set `UIViewControllerBasedStatusBarAppearance` to `NO` in your
`Info.plist` file.

## API

The API is documented in the [iOS SDK guide](https://jitsi.github.io/handbook/docs/dev-guide/dev-guide-ios-sdk).

## Issues

Please report all issues related to this SDK to the [Jitsi Meet] repository.

## Release notes

See the [iOS SDK release notes](https://github.com/jitsi/jitsi-meet-release-notes/blob/master/CHANGELOG-MOBILE-SDKS.md#ios).

[Jitsi Meet]: https://github.com/jitsi/jitsi-meet
