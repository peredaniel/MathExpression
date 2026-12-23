// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MathExpression",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v9),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "MathExpression", targets: ["MathExpression"])
    ],
    targets: [
        .target(name: "MathExpression"),
        .target(
            name: "MathExpressionTestHelpers",
            dependencies: ["MathExpression"],
            path: "Tests/MathExpressionTestHelpers"
        ),
        .testTarget(
            name: "MathExpressionTests",
            dependencies: ["MathExpression", "MathExpressionTestHelpers"]
        ),
        .testTarget(
            name: "MathExpressionPerformanceTests",
            dependencies: ["MathExpression", "MathExpressionTestHelpers"]
        )
    ],
    swiftLanguageModes: [.v6]
)
