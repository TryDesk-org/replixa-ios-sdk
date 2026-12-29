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
let checksum = "5de2b3b3060963b4e51f3b36981f556059dac9c0982ab3f1ef6605c0039fbce1"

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
