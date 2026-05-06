// swift-tools-version: 5.7

import PackageDescription

let package = Package(
  name: "Tun2SocksKit_catalystAdded",
  platforms: [.iOS(.v12), .macOS(.v12), .macCatalyst(.v13)],
  products: [
    .library(
        name: "Tun2SocksKit",
        targets: ["Tun2SocksKit"]
    )
  ],
  targets: [
    .target(
        name: "Tun2SocksKit",
        dependencies: ["Tun2SocksKitC", "HevSocks5Tunnel"]
    ),
    .target(
        name: "Tun2SocksKitC",
        publicHeadersPath: "."
    ),
    .binaryTarget(
        name: "HevSocks5Tunnel",
        // Use local xcframework in the package root so you can provide your own build.
        // Replace the relative path below if your framework is located elsewhere.
        path: "./HevSocks5Tunnel.xcframework"
    )
  ]
)
