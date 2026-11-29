// swift-tools-version: 6.0
// zero-native's Lottie plugin for iOS, as a Swift package of their own so an app without that SDK never downloads it.
// It depends on zero-native at exactly this repo's version: add both at the same version.
// Made from the zero-native repo (ios/packages/lottie, plugins/<name>/ios) at its release 0.1.0: change the
// code there, not here.
import PackageDescription

let package = Package(
  name: "ZeroNativeLottie",
  platforms: [.iOS(.v17)],
  products: [
    .library(name: "ZnPluginLottie", targets: ["ZnPluginLottie"]),
  ],
  dependencies: [
    .package(url: "https://github.com/zero-native/zero-native.git", exact: "0.1.0"),
    .package(url: "https://github.com/airbnb/lottie-spm.git", from: "4.6.1"),
  ],
  targets: [
    .target(
      name: "ZnPluginLottie",
      dependencies: [.product(name: "ZnRuntime", package: "zero-native"), .product(name: "Lottie", package: "lottie-spm")],
      path: "Sources/ZnPluginLottie", swiftSettings: [.swiftLanguageMode(.v5)]),
  ]
)
