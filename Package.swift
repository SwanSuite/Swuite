// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Swuite",
    platforms: [
        .iOS(.v15),
        .tvOS(.v15)
    ],
    products: [
        .library(name: "Swuite", targets: ["Swuite"])
    ],
    dependencies: [
        .package(url: "https://github.com/SwanSuite/SwanCore", from: "1.2.0")
    ],
    targets: [
        .target(
            name: "Swuite",
            dependencies: [
                .product(
                    name: "SwanCore",
                    package: "SwanCore",
                    condition: .when(platforms: [.iOS, .tvOS])
                )
            ],
            path: "Sources"
        ),
        .testTarget(
            name: "SwuiteTests",
            dependencies: ["Swuite"],
            path: "Tests"
        )
    ]
)
