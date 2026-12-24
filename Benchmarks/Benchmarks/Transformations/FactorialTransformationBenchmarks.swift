//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func factorialTransformationBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    let transformation: @Sendable (String) -> Double = { string in
        guard string.last == "!", let number = Int(string.dropLast()) else { return .zero }
        return Double(number.factorial())
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAddition, a, "\(b)!", c, "\(d)!")
        Benchmark("FactorialTransformation/productOfAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAddition, a, "\(b)!", a, "\(b)!")
        Benchmark("FactorialTransformation/squareOfAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfSubtraction, a, "\(b)!", c, "\(d)!")
        Benchmark("FactorialTransformation/productOfSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfSubtraction, a, "\(b)!", a, "\(b)!")
        Benchmark("FactorialTransformation/squareOfSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAdditionWithSubtraction, a, "\(b)!", c, "\(d)!")
        Benchmark("FactorialTransformation/productOfAdditionWithSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.productOfAdditionWithSubtraction, a, "\(b)!", a, "\(b)!")
        Benchmark("FactorialTransformation/productOfAdditionWithSubtractionIdentity") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.divisionOfAdditionWithSubtraction, a, "\(b)!", c, "\(d)!")
        Benchmark("FactorialTransformation/divisionOfAdditionWithSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int.random(in: 0...10, using: &generator)
        let e = Int16.random(using: &generator)
        let f = Int.random(in: 0...10, using: &generator)
        let g = Int16.random(using: &generator)
        let h = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.divisionOfProductOfAdditionsWithProductOfSubtractions, a, "\(b)!", c, "\(d)!", e, "\(f)!", g, "\(h)!")
        Benchmark("FactorialTransformation/divisionOfProductOfAdditionsWithProductOfSubtractions") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int.random(in: 0...10, using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int.random(in: 0...10, using: &generator)
        let e = Int16.random(using: &generator)
        let f = Int.random(in: 0...10, using: &generator)
        let g = Int16.random(using: &generator)
        let h = Int.random(in: 0...10, using: &generator)
        let formula = String(format: Formula.TransformationTests.divisionOfCrossedProducts, a, "\(b)!", c, "\(d)!", e, "\(f)!", g, "\(h)!")
        Benchmark("FactorialTransformation/divisionOfCrossedProducts") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(formula, transformation: transformation)
                blackHole(expression.evaluate())
            }
        }
    }
}
