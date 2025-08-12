// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CowboyVideoPlayer",
    platforms: [
        .macOS(.v26)
    ],
    products: [
        .executable(name: "CowboyVideoPlayer", targets: ["CowboyVideoPlayer"])
    ],
    dependencies: [
        .package(url: "https://github.com/rhx/SwiftGtk.git", branch: "gtk4"),
        .package(url: "https://github.com/apple/swift-log", from: "1.6.4")
    ],
    targets: [
        .systemLibrary(
            name: "CGStreamer",
            pkgConfig: "gstreamer-1.0",
            providers: [
                .brew(["gstreamer"]),
                .apt(["libgstreamer1.0-dev"])
            ]
        ),
        .executableTarget(
            name: "CowboyVideoPlayer",
            dependencies: [
                "CGStreamer",
                .product(name: "Gtk", package: "SwiftGtk"),
                .product(name: "Logging", package: "swift-log")
            ],
            path: "Sources/CowboyVideoPlayer"
        ),
    ]
)
