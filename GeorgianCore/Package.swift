// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "GeorgianCore",
    platforms: [
        .iOS(.v17),
        .watchOS(.v10),
        .macOS(.v14)
    ],
    products: [
        .library(name: "GeorgianCore", targets: ["GeorgianCore"])
    ],
    targets: [
        .target(name: "GeorgianCore"),
        .testTarget(name: "GeorgianCoreTests", dependencies: ["GeorgianCore"])
    ]
)
