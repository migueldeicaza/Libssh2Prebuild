// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "CSSH",
    products: [
        .library(name: "CSSH", targets: ["CSSH"])
    ],
    targets: [
        .binaryTarget(name: "CSSH",
                      url: "https://github.com/migueldeicaza/Libssh2Prebuild/releases/download/1.10.1-dev.xibbon%2Bg293e451dcd34.openssl-3.5.6.visionos/CSSH-1.10.1-dev.xibbon%2Bg293e451dcd34.openssl-3.5.6.visionos.xcframework.zip",
                      checksum: "32cb67d01fcf9ffe267d5de42e0a019994012880b49c06f73bb56cf3ae2d866b")
    ]
)
