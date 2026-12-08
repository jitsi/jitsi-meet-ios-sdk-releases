# Jitsi Meet iOS SDK releases

This repository contains the binaries for the **[Jitsi Meet] iOS SDK**. Each
release is tagged in this repository and contains the following frameworks:

- Full SDK: `Frameworks/JitsiMeetSDK.xcframework` and `Frameworks/hermesvm.xcframework`
- Lite SDK: `lite/Frameworks/JitsiMeetSDK.xcframework` and `lite/Frameworks/hermesvm.xcframework`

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

### Swift Package Manager (SPM)

In Xcode, select **File > Add Package Dependencies…** and enter this URL:
`https://github.com/jitsi/jitsi-meet-ios-sdk-releases.git`.
Then add the `JitsiMeetSDK` product to your app target.

In a `Package.swift` file, add the package and the product:

```swift
dependencies: [
    .package(url: "https://github.com/jitsi/jitsi-meet-ios-sdk-releases.git", from: "13.4.0")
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

Swift Package Manager also adds the WebRTC and Giphy dependencies of the SDK.

Choose **only one** product: `JitsiMeetSDK` **or** `JitsiMeetSDKLite`.
**Do not add both products to the same target/app.**

#### **JitsiMeetSDKLite**

For `13.4.0` and earlier releases, the full release tag (for example `13.4.0`)
contains the Lite build of the previous release in `lite/Frameworks`.
To get the correct Lite build, use the matching `-lite` tag as an exact version:

```swift
.package(url: "https://github.com/jitsi/jitsi-meet-ios-sdk-releases.git", exact: "13.4.0-lite")
```

In Xcode, set **Dependency Rule** to **Exact Version** and enter `13.4.0-lite`.

Do not use a version range, for example `from: "13.4.0"` or **Up to Next Major Version**.
SwiftPM sorts `13.4.0-lite` before `13.4.0`, so a range selects the full tag `13.4.0`,
which contains the previous Lite build.

### Project setup

After you add the SDK with CocoaPods or Swift Package Manager, configure your project:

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

The API is documented [here](https://jitsi.github.io/handbook/docs/dev-guide/dev-guide-ios-sdk).

## Issues

Please report all issues related to this SDK to the [Jitsi Meet] repository.

[CocoaPods]: https://cocoapods.org
[Jitsi Meet]: https://github.com/jitsi/jitsi-meet

## Release notes
Latest release notes:
https://github.com/jitsi/jitsi-meet-release-notes/blob/master/CHANGELOG-MOBILE-SDKS.md#ios
