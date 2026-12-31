// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "CSSH",
    products: [
        .library(name: "CSSH", targets: ["CSSH"])
    ],
    targets: [
        .binaryTarget(name: "CSSH",
                      url: "https://github.com/migueldeicaza/Libssh2Prebuild/releases/download/1.11.2-dev.xibbon%2Bg21f85443af14.openssl-3.5.6/CSSH-1.11.2-dev.xibbon%2Bg21f85443af14.openssl-3.5.6.xcframework.zip",
                      checksum: "6aa8e685eba08b51c9ceb4ca1d89e7537792c9831b3dfc6beb9a84dc4669baf0")
    ]
)
