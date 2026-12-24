//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func subtractionBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Subtraction/simpleSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.SubtractionTests.simpleSubtraction, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Subtraction/simpleSubtractionWithParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.SubtractionTests.simpleSubtractionWithParentheses, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Subtraction/simpleSubtractionWithParenthesesWithInitialMinus") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.SubtractionTests.simpleSubtractionWithParenthesesWithInitialMinus, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("Subtraction/complicatedSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.SubtractionTests.complicatedSubtraction, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        Benchmark("Subtraction/negativeSingleNumber") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.SubtractionTests.negativeSingleNumber, a))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("Subtraction/negativeExpression") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.SubtractionTests.negativeExpressionWithInitialMinus, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }
}
