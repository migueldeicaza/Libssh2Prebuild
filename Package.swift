// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "CSSH",
    products: [
        .library(name: "CSSH", targets: ["CSSH"])
    ],
    targets: [
        .binaryTarget(name: "CSSH",
                      url: "https://github.com/migueldeicaza/Libssh2Prebuild/releases/download/1.11.2-dev.xibbon%2Bgb5743d406b0a.openssl-3.5.6/CSSH-1.11.2-dev.xibbon%2Bgb5743d406b0a.openssl-3.5.6.xcframework.zip",
                      checksum: "21ce4a2620d7f2b6764ffca9a4974e57ced90e90716aa6ea3205252109f9b6c7")
    ]
)
