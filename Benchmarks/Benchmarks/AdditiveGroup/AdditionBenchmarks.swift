//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func additionBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Addition/simpleAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.AdditionTests.simpleAddition, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("Addition/complicatedAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.AdditionTests.complicatedAddition, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Addition/simpleAdditionWithParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.AdditionTests.simpleAdditionWithParentheses, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("Addition/complicatedAdditionWithSingleParenthesis") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.AdditionTests.complicatedAdditionWithSingleParenthesis, a, b, c, d))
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
        Benchmark("Addition/complicatedAdditionWithMultipleParenthesis") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.AdditionTests.complicatedAdditionWithMultipleParenthesis, a, b, c, d, e, f))
                blackHole(expression.evaluate())
            }
        }
    }
}
