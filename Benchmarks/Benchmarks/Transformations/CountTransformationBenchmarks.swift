//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func countTransformationBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    let transformation: @Sendable (String) -> Double = { Double($0.count) }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let c = Int16.random(using: &generator)
        let d = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAddition, a, b, c, d)
        Benchmark("CountTransformation/productOfAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAddition, a, b, a, b)
        Benchmark("CountTransformation/squareOfAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let c = Int16.random(using: &generator)
        let d = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfSubtraction, a, b, c, d)
        Benchmark("CountTransformation/productOfSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfSubtraction, a, b, a, b)
        Benchmark("CountTransformation/squareOfSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let c = Int16.random(using: &generator)
        let d = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAdditionWithSubtraction, a, b, c, d)
        Benchmark("CountTransformation/productOfAdditionWithSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAdditionWithSubtraction, a, b, a, b)
        Benchmark("CountTransformation/productOfAdditionWithSubtractionIdentity") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let c = Int16.random(using: &generator)
        let d = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.divisionOfAdditionWithSubtraction, a, b, c, d)
        Benchmark("CountTransformation/divisionOfAdditionWithSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let c = Int16.random(using: &generator)
        let d = String.random(length: Int.random(in: 5...20), using: &generator)
        let e = Int16.random(using: &generator)
        let f = String.random(length: Int.random(in: 5...20), using: &generator)
        let g = Int16.random(using: &generator)
        let h = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.divisionOfProductOfAdditionsWithProductOfSubtractions, a, b, c, d, e, f, g, h)
        Benchmark("CountTransformation/divisionOfProductOfAdditionsWithProductOfSubtractions") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = String.random(length: Int.random(in: 5...20), using: &generator)
        let c = Int16.random(using: &generator)
        let d = String.random(length: Int.random(in: 5...20), using: &generator)
        let e = Int16.random(using: &generator)
        let f = String.random(length: Int.random(in: 5...20), using: &generator)
        let g = Int16.random(using: &generator)
        let h = String.random(length: Int.random(in: 5...20), using: &generator)
        let formula = String(format: Formula.TransformationTests.divisionOfCrossedProducts, a, b, c, d, e, f, g, h)
        Benchmark("CountTransformation/divisionOfCrossedProducts") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }
}
