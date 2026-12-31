// swift-tools-version:5.9
//
// Replixa iOS SDK: distribution package. This repository holds NO SDK source; the target below is the closed
// binary `Replixa.xcframework`, downloaded from the GitHub release of the same version and checked against
// `checksum` by Swift Package Manager.
//
// Release-managed: `version` and `checksum` are set by the release for every version (the checksum is printed by
// `swift package compute-checksum Replixa-<version>.xcframework.zip`). Do not edit them by hand.
import PackageDescription

let version = "1.0.1"
let checksum = "685a340d132a996c4d46afb21923541fbaa6d3389cbfe39dd72e6cafa5d3bd5d"

let package = Package(
    name: "Replixa",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "Replixa", targets: ["Replixa"])
    ],
    targets: [
        .binaryTarget(
            name: "Replixa",
            url: "https://github.com/replixaio/replixa-ios-sdk/releases/download/\(version)/Replixa-\(version).xcframework.zip",
            checksum: checksum
        )
    ]
)
