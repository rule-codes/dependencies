// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "dependencies",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Dependencies",
            targets: ["Dependencies"]
        ),
        .library(
            name: "Dependencies RFC 4122 Integration",
            targets: ["Dependencies RFC 4122 Integration"]
        ),
        .library(
            name: "Dependencies Time Integration",
            targets: ["Dependencies Time Integration"]
        ),
        .library(
            name: "Dependencies Foundation Integration",
            targets: ["Dependencies Foundation Integration"]
        ),
        .library(
            name: "Dependencies Environment Integration",
            targets: ["Dependencies Environment Integration"]
        ),
        .library(
            name: "Dependencies Test Support",
            targets: ["Dependencies Test Support"]
        ),
    ],
    traits: [
        .trait(name: "RFC4122", description: "RFC 4122 UUID integration"),
        .trait(name: "Time", description: "Time integration"),
        .trait(name: "FoundationExtensions", description: "Foundation Extensions integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/clock", branch: "main"),
        .package(url: "https://github.com/rule-codes/witnesses", branch: "main"),
        .package(url: "https://github.com/rule-codes/environment", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4122", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9945", branch: "main"),
        .package(url: "https://github.com/rule-codes/microsoft-windows-32", branch: "main"),
        .package(url: "https://github.com/rule-codes/foundation-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Dependencies",
            dependencies: [
                .product(name: "Clock Concurrency", package: "clock"),
                .product(name: "Witnesses", package: "witnesses"),
                .product(name: "Environment", package: "environment"),
            ],
            path: "Sources/Dependencies"
        ),
        .target(
            name: "Dependencies RFC 4122 Integration",
            dependencies: [
                .target(name: "Dependencies"),
                .product(name: "Witnesses", package: "witnesses"),
                .product(name: "RFC 4122", package: "ietf-rfc-4122"),
            ],
            path: "Sources/Dependencies RFC 4122 Integration"
        ),
        .target(
            name: "Dependencies Time Integration",
            dependencies: [
                .target(name: "Dependencies"),
                .product(name: "Witnesses", package: "witnesses"),
                .product(name: "Time", package: "time"),
                .product(
                    name: "ISO 9945 Kernel Time",
                    package: "iso-9945",
                    condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux])
                ),
                .product(
                    name: "Windows 32 Kernel Time",
                    package: "microsoft-windows-32",
                    condition: .when(platforms: [.windows])
                ),
            ],
            path: "Sources/Dependencies Time Integration"
        ),
        .target(
            name: "Dependencies Foundation Integration",
            dependencies: [
                .target(name: "Dependencies"),
                .product(name: "FoundationEssentials Extensions", package: "foundation-extensions"),
            ],
            path: "Sources/Dependencies Foundation Integration"
        ),
        .target(
            name: "Dependencies Environment Integration",
            dependencies: [
                .target(name: "Dependencies"),
                .product(name: "Environment", package: "environment"),
            ],
            path: "Sources/Dependencies Environment Integration"
        ),
        .target(
            name: "Dependencies Test Support",
            dependencies: [
                .target(name: "Dependencies")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Dependencies Tests",
            dependencies: [
                .target(name: "Dependencies"),
                .target(name: "Dependencies Test Support"),
                .product(name: "Witnesses", package: "witnesses"),
            ],
            path: "Tests/Dependencies Tests"
        ),
        .testTarget(
            name: "Dependencies Conformance Tests",
            dependencies: [
                .target(name: "Dependencies"),
                .product(name: "Clock Concurrency", package: "clock"),
                .target(name: "Dependencies Test Support"),
                .product(name: "Witnesses", package: "witnesses"),
            ],
            path: "Tests/Dependencies Conformance Tests"
        ),
        .testTarget(
            name: "Dependencies RFC 4122 Integration Tests",
            dependencies: [
                .target(name: "Dependencies RFC 4122 Integration"),
                .target(name: "Dependencies Test Support"),
            ],
            path: "Tests/Dependencies RFC 4122 Integration Tests"
        ),
        .testTarget(
            name: "Dependencies Time Integration Tests",
            dependencies: [
                .target(name: "Dependencies Time Integration"),
                .target(name: "Dependencies Test Support"),
            ],
            path: "Tests/Dependencies Time Integration Tests"
        ),
        .testTarget(
            name: "Dependencies Foundation Integration Tests",
            dependencies: [
                .target(name: "Dependencies Foundation Integration"),
                .target(name: "Dependencies Test Support"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
            ],
            path: "Tests/Dependencies Foundation Integration Tests"
        ),
        .testTarget(
            name: "Dependencies Environment Integration Tests",
            dependencies: [
                .target(name: "Dependencies Environment Integration"),
                .target(name: "Dependencies Test Support"),
                .product(name: "Environment", package: "environment"),
            ],
            path: "Tests/Dependencies Environment Integration Tests"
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
