// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "sector",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Sector", targets: ["Sector"])
    ],
    traits: [
        .trait(name: "Cyclic", description: "Cyclic integration"),
        .trait(name: "Orthant", description: "Orthant integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/cyclic", branch: "main"),
        .package(url: "https://github.com/rule-codes/orthant", branch: "main"),
    ],
    targets: [
        .target(
            name: "Sector",
            dependencies: [
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Cyclic", package: "cyclic"),
                .product(name: "Orthant", package: "orthant"),
            ],
            path: "Sources/Sector"
        ),
        .testTarget(
            name: "Sector Tests",
            dependencies: [
                .target(name: "Sector")
            ],
            path: "Tests/Sector Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
