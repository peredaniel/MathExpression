//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func productAndDivisionBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("ProductAndDivision/simpleOperation") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductAndDivisionTests.simpleOperation, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("ProductAndDivision/simpleOperationWithParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductAndDivisionTests.simpleOperationWithParentheses, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("ProductAndDivision/simpleOperationWithParenthesesAndInitialDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductAndDivisionTests.simpleOperationWithParenthesesAndInitialDivision, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        let e = Int16.random(using: &generator)
        let f = Int16.random(using: &generator)
        Benchmark("ProductAndDivision/complicatedOperationWithParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductAndDivisionTests.complicatedOperationWithParentheses, a, b, c, d, e, f))
                blackHole(expression.evaluate())
            }
        }
    }
}
