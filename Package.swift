// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "CSSH",
    products: [
        .library(name: "CSSH", targets: ["CSSH"])
    ],
    targets: [
        .binaryTarget(name: "CSSH",
                      url: "https://github.com/migueldeicaza/Libssh2Prebuild/releases/download/1.11.2-dev.xibbon%2Bg1034d5622686.openssl-3.5.6/CSSH-1.11.2-dev.xibbon%2Bg1034d5622686.openssl-3.5.6.xcframework.zip",
                      checksum: "506dfd4748d03f884dd5f17f88ac4ffe61c0b964ab7cfbbb1e8399b9765003af")
    ]
)
