// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ScreenShotX",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(
            name: "ScreenShotX",
            targets: ["ScreenShotX"]
        )
    ],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "ScreenShotX",
            dependencies: [],
            path: "Sources"
        ),
        .testTarget(
            name: "ScreenShotXTests",
            dependencies: ["ScreenShotX"],
            path: "Tests"
        )
    ]
)
