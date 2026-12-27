// swift-tools-version:5.9
// Swift Package for the HiTechCloud ID (OAuth 2.0 / OpenID Connect) SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudId",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudId", targets: ["HiTechCloudId"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudId",
            path: "swift/Sources/HiTechCloudId"
        ),
        .testTarget(
            name: "HiTechCloudIdTests",
            dependencies: ["HiTechCloudId"],
            path: "swift/Tests/HiTechCloudIdTests"
        ),
        .executableTarget(
            name: "HiTechCloudIdExample",
            dependencies: ["HiTechCloudId"],
            path: "swift/Examples/Basic"
        ),
    ]
)
