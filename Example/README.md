# Replixa sample app

A minimal SwiftUI app that uses the Replixa iOS SDK through Swift Package Manager. Licensed under the MIT License
(`../LICENSE-SAMPLES`); the SDK itself is under the Replixa SDK License (`../LICENSE`).

It shows how to configure the SDK, open the chat full screen, in a sheet or embedded in a navigation stack, show the
unread count, switch the colour scheme, identify a user, sign out and listen to SDK events.

## Run it

1. Open `ReplixaSample.xcodeproj` in Xcode 26 or later. The project uses this repository's `Package.swift` as a
   local package, so Xcode downloads `Replixa.xcframework` from the matching GitHub release.
2. Select the `ReplixaSample` target, set your own **Team** and **Bundle Identifier** under Signing & Capabilities.
3. In the Replixa dashboard, add that bundle identifier to your workspace's list of mobile apps.
4. In `ReplixaSample/ReplixaSampleApp.swift`, replace `YOUR_WIDGET_KEY` with your workspace's widget key (`wk_...`).
5. Run on an iOS 16+ simulator or device.

Use a test workspace and test data while you try it.

## Use it outside this repository

Copy the two Swift files into a new iOS app project and add the package
`https://github.com/TryDesk-org/replixa-ios-sdk` (product **Replixa**) with **File > Add Package Dependencies...**.
