// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "CraftedToast",
    platforms: [.iOS("18.6"), .macOS("15.6"), .visionOS("26.5")],
    products: [.library(name: "CraftedToast", targets: ["CraftedToast"])],
    targets: [
        .binaryTarget(name: "CraftedToast", url: "https://github.com/mdabirhossain-dev/CraftedToast/releases/download/1.0.1/CraftedToast.xcframework.zip",
                      checksum: "1c1892ab7391c67c509954bbe36806434b0500c6daeeea7e1f079a838c26b3ff")
    ]
)
