// swift-tools-version:6.0
import PackageDescription

// Benchmarks live in their own package so that consumers of MathExpression never resolve package-benchmark.
// Run them from this directory with `swift package benchmark`.
let package = Package(
    name: "MathExpressionBenchmarks",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(path: ".."),
        .package(url: "https://github.com/ordo-one/benchmark", from: "1.44.1")
    ],
    targets: [
        // Symlink to ../Tests/MathExpressionTestHelpers, so unit tests and benchmarks share the same formulae.
        .target(
            name: "BenchmarkHelpers",
            dependencies: [.product(name: "MathExpression", package: "MathExpression")]
        ),
        .target(
            name: "BenchmarkSupport",
            dependencies: [.product(name: "Benchmark", package: "benchmark")]
        )
    ],
    swiftLanguageModes: [.v6]
)

for group in ["AdditiveGroup", "Field", "MultiplicativeGroup", "Stress", "Transformations", "Validation"] {
    package.targets.append(
        .executableTarget(
            name: "\(group)Benchmarks",
            dependencies: [
                .product(name: "Benchmark", package: "benchmark"),
                .product(name: "MathExpression", package: "MathExpression"),
                "BenchmarkHelpers",
                "BenchmarkSupport"
            ],
            path: "Benchmarks/\(group)",
            plugins: [.plugin(name: "BenchmarkPlugin", package: "benchmark")]
        )
    )
}
