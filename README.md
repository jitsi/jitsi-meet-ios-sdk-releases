# Jitsi Meet iOS SDK releases

This repository contains the binaries for the **[Jitsi Meet] iOS SDK**. Each
release is tagged in this repository and contains the following frameworks:

- Full SDK: `Frameworks/JitsiMeetSDK.xcframework` and `Frameworks/hermesvm.xcframework`
- Lite SDK: `lite/Frameworks/JitsiMeetSDK.xcframework` and `lite/Frameworks/hermesvm.xcframework`

The minimum iOS version is 15.1.

## Using the SDK

### CocoaPods

[CocoaPods] Trunk became read-only on December 2, 2026.
Releases after `13.3.4` are not on Trunk, so `pod 'JitsiMeetSDK'` alone cannot install them.
To use a newer release, point the pod at the podspec in the release tag.
Add the `JitsiMeetSDK` dependency to your existing `Podfile`, or create a new one from this example:

```
platform :ios, '15.1'

workspace 'JitsiMeetSDKTest.xcworkspace'

target 'JitsiMeetSDKTest' do
  project 'JitsiMeetSDKTest.xcodeproj'

  pod 'JitsiMeetSDK', :podspec => 'https://raw.githubusercontent.com/jitsi/jitsi-meet-ios-sdk-releases/13.4.0/JitsiMeetSDK.podspec'
end
```

Replace `JitsiMeetSDKTest` with your project and target names.
Replace `13.4.0` with the release that you want.

To upgrade, change the version in the URL and run `pod install`.
`pod update` does not find new releases.

For the Lite SDK, use `JitsiMeetSDKLite` and the matching `-lite` tag:

```
pod 'JitsiMeetSDKLite', :podspec => 'https://raw.githubusercontent.com/jitsi/jitsi-meet-ios-sdk-releases/13.4.0-lite/JitsiMeetSDKLite.podspec'
```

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

#### Why an exact version

Both products come from the same package, so SwiftPM puts all tags in one version list.
SwiftPM sorts `13.4.0-lite` before `13.4.0`, so a version range never selects a `-lite` tag.
Examples of a version range are `from: "13.4.0"` and **Up to Next Major Version** in Xcode.
Also, for releases `13.3.2` to `13.4.0`, the full tag contains the Lite build of the previous release.
An exact version gives each product the build from its own tag.

### Project setup

After you add the SDK with CocoaPods or SwiftPM, configure your project.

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

[CocoaPods]: https://cocoapods.org
[Jitsi Meet]: https://github.com/jitsi/jitsi-meet
