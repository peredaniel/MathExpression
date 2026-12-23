//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func divisionBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Division/simpleDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.DivisionTests.simpleDivision, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Division/simpleDivisionWithParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.DivisionTests.simpleDivisionWithParentheses, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Division/simpleDivisionWithParenthesesWithInitialDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.DivisionTests.simpleDivisionWithParenthesesWithInitialDivision, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("Division/complicatedDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.DivisionTests.complicatedDivision, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        Benchmark("Division/divideSingleNumber") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.DivisionTests.divideSingleNumber, a))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("Division/consecutiveDivisionExpressionWithInitialDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.DivisionTests.consecutiveDivisionExpressionWithInitialDivision, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }
}
