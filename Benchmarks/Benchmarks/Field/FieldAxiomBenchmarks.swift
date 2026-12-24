//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func fieldAxiomBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("FieldAxiom/distributivityOfProductOverAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let leftDistributivityFactoredExpression = try! MathExpression(String(format: Formula.FieldAxiomTests.leftDistributivityFactored, a, b, c))
                blackHole(leftDistributivityFactoredExpression.evaluate())

                let rightDistributivityFactoredExpression = try! MathExpression(String(format: Formula.FieldAxiomTests.rightDistributivityFactored, a, b, c))
                blackHole(rightDistributivityFactoredExpression.evaluate())

                let distributivityExpandedExpression = try! MathExpression(String(format: Formula.FieldAxiomTests.distributivityExpanded, a, c, b, c))
                blackHole(distributivityExpandedExpression.evaluate())
            }
        }
    }
}
