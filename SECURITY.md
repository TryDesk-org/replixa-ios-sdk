# Security policy

## Reporting a vulnerability

Please report security issues in the Replixa iOS SDK, its distribution (package manifest, podspec, release assets) or
the Replixa service privately by email to **support@replixa.io**, with "Security" in the subject. Do not open a
public GitHub issue for a vulnerability.

Include, where you can:

- the SDK version (`Replixa.version`) and iOS version;
- what you found and its impact;
- steps or a minimal project to reproduce it.

We will acknowledge your report, keep you informed while we investigate and credit you in the release notes if you
wish. Please give us reasonable time to fix the issue before you disclose it.

## Supported versions

Each SDK version is supported for at least 12 months after the release of the version that replaces it (Replixa SDK
License, section 7). Security fixes are released as new patch or minor versions; update to the latest release.

## Verifying a release

- Swift Package Manager checks the downloaded `Replixa-<version>.xcframework.zip` against the `checksum` in
  `Package.swift` of the release tag and refuses a mismatch.
- CocoaPods checks the same zip against the `sha256` in `Replixa.podspec`.
- Download the SDK only from the releases of `https://github.com/TryDesk-org/replixa-ios-sdk`.

## What the SDK holds

The SDK contains no secret: the only credential in your app is your workspace's public widget key. Never put your
workspace's identity secret in an app; compute user signatures on your server. The visitor token is stored in the
iOS Keychain, on this device only, per widget key, and deleted by `Replixa.reset()`. All traffic uses TLS.
