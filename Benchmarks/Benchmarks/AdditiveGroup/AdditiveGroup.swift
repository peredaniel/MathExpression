//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkSupport

let benchmarks: @Sendable () -> Void = {
    Benchmark.defaultConfiguration = .mathExpression
    abelianAdditiveGroupAxiomsBenchmarks()
    additionAndSubtractionBenchmarks()
    additionBenchmarks()
    subtractionBenchmarks()
}
