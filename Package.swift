// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "MD360Player4iOS",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "MD360Player4iOS",
            targets: ["MD360Player4iOS"]
        )
    ],
    targets: [
        .target(
            name: "MD360Player4iOS",
            path: "MDVRLibrary/MDVRLibrary",
            resources: [
                .copy("vrlibraw.bundle")
            ],
            publicHeadersPath: ".",
            cSettings: [
                .define("GLES_SILENCE_DEPRECATION")
            ],
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("AVKit"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("Foundation"),
                .linkedFramework("GLKit"),
                .linkedFramework("OpenGLES"),
                .linkedFramework("UIKit")
            ]
        )
    ]
)
