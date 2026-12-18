// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "CraftedToast",
    platforms: [.iOS("18.6"), .macOS("15.6"), .visionOS("26.5")],
    products: [.library(name: "CraftedToast", targets: ["CraftedToast"])],
    targets: [
        .binaryTarget(name: "CraftedToast", url: "https://github.com/mdabirhossain-dev/CraftedToast/releases/download/1.0.0/CraftedToast.xcframework.zip",
                      checksum: "e7c8fcc70098911c62420f703f576b98177b5124bb38805b8073ffe0f19b5551")
    ]
)
