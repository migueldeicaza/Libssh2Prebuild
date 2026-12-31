// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "CSSH",
    products: [
        .library(name: "CSSH", targets: ["CSSH"])
    ],
    targets: [
        .binaryTarget(name: "CSSH",
                      url: "https://github.com/migueldeicaza/Libssh2Prebuild/releases/download/1.11.2-dev.xibbon%2Bgd81f5ae16d1c.openssl-3.5.6/CSSH-1.11.2-dev.xibbon%2Bgd81f5ae16d1c.openssl-3.5.6.xcframework.zip",
                      checksum: "cf0d5f532360327aacf73e77e8fbace13f455de6c6c19aeaf3b7fbddd47cb1a1")
    ]
)
