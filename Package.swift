// swift-tools-version:5.9
//
// Replixa iOS SDK: distribution package. This repository holds NO SDK source; the target below is the closed
// binary `Replixa.xcframework`, downloaded from the GitHub release of the same version and checked against
// `checksum` by Swift Package Manager.
//
// Release-managed: `version` and `checksum` are set by the release for every version (the checksum is printed by
// `swift package compute-checksum Replixa-<version>.xcframework.zip`). Do not edit them by hand.
import PackageDescription

let version = "1.0.0"
let checksum = "RELEASE_CHECKSUM_PLACEHOLDER"

let package = Package(
    name: "Replixa",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "Replixa", targets: ["Replixa"])
    ],
    targets: [
        .binaryTarget(
            name: "Replixa",
            url: "https://github.com/TryDesk-org/replixa-ios-sdk/releases/download/\(version)/Replixa-\(version).xcframework.zip",
            checksum: checksum
        )
    ]
)
