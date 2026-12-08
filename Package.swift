// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "CSSH",
    products: [
        .library(name: "CSSH", targets: ["CSSH"])
    ],
    targets: [
        .binaryTarget(name: "CSSH",
                      url: "https://github.com/migueldeicaza/Libssh2Prebuild/releases/download/1.11.2-dev.xibbon%2Bgbe18f13e8e02.openssl-3.5.6/CSSH-1.11.2-dev.xibbon%2Bgbe18f13e8e02.openssl-3.5.6.xcframework.zip",
                      checksum: "f68e2abeb1de7f2ba2a14587c29e5d7e90e9bc3843ec56a7db382e3026dbcac8")
    ]
)
