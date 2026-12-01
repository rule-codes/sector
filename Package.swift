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
        .library(name: "Sector", targets: ["Sector"]),

        .library(name: "Sector Foundation Integration", targets: ["Sector Foundation Integration"]),
        .library(name: "Sector Test Support", targets: ["Sector Test Support"]),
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
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Cyclic"])),
                .product(name: "Cyclic", package: "cyclic", condition: .when(traits: ["Cyclic"])),
                .product(name: "Orthant", package: "orthant", condition: .when(traits: ["Orthant"])),

            ],
            path: "Sources/Sector"
        ),

        .target(
            name: "Sector Foundation Integration",
            dependencies: [
                .target(name: "Sector")
            ],
            path: "Sources/Sector Foundation Integration"
        ),
        .target(
            name: "Sector Test Support",
            dependencies: [
                .target(name: "Sector")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Sector Tests",
            dependencies: [
                .target(name: "Sector"),
                .target(name: "Sector Test Support"),
            ],
            path: "Tests/Sector Tests"
        ),
        .testTarget(
            name: "Sector Orthant Tests",
            dependencies: [
                .target(name: "Sector"),
                .product(name: "Orthant", package: "orthant", condition: .when(traits: ["Orthant"])),
            ],
            path: "Tests/Sector Orthant Tests"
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
