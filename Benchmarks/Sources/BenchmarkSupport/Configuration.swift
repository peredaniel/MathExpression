//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark

extension Benchmark.Configuration {
    /// Shared configuration for every MathExpression benchmark.
    ///
    /// Each benchmark runs for at most one second (or 1000 iterations), which keeps a full run short
    /// while still producing stable percentiles for the sub-millisecond operations being measured.
    public static var mathExpression: Benchmark.Configuration {
        .init(
            metrics: [.wallClock, .throughput, .mallocCountTotal],
            warmupIterations: 10,
            maxDuration: .seconds(1),
            maxIterations: 1000
        )
    }
}
