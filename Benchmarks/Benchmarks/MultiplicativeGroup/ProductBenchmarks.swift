//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func productBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Product/simpleProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductTests.simpleProduct, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("Product/complicatedProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductTests.complicatedProduct, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("Product/simpleProductWithParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductTests.simpleProductWithParentheses, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("Product/complicatedAdditionWithSingleParenthesis") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductTests.complicatedProductWithSingleParenthesis, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("Product/complicatedProductWithMultipleParenthesis") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.ProductTests.complicatedProductWithMultipleParenthesis, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }
}
