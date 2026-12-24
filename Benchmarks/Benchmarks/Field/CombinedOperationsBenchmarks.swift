//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func combinedOperationsBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("CombinedOperations/productOfAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.productOfAddition, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("CombinedOperations/squareOfAddition") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.productOfAddition, a, b, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.random(using: &generator)
        Benchmark("CombinedOperations/productOfSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.productOfSubtraction, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("CombinedOperations/squareOfSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.productOfSubtraction, a, b, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.randomExcluding(c, using: &generator)
        Benchmark("CombinedOperations/productOfAdditionWithSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.productOfAdditionWithSubtraction, a, b, c, d))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("CombinedOperations/productOfAdditionWithSubtractionIdentity") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.productOfAdditionWithSubtraction, a, b, a, b))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        let d = Int16.randomExcluding(c, using: &generator)
        Benchmark("CombinedOperations/divisionOfAdditionWithSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.divisionOfAdditionWithSubtraction, a, b, c, d))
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
        let f = Int16.randomExcluding(e, using: &generator)
        let g = Int16.random(using: &generator)
        let h = Int16.randomExcluding(g, using: &generator)
        Benchmark("CombinedOperations/divisionOfProductOfAdditionsWithProductOfSubtractions") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.divisionOfProductOfAdditionsWithProductOfSubtractions, a, b, c, d, e, f, g, h))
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
        let g = Int16.random(using: &generator)
        let h = Int16.randomExcluding(g, using: &generator)
        Benchmark("CombinedOperations/divisionOfCrossedProducts") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.divisionOfCrossedProducts, a, b, c, d, e, f, g, h))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("CombinedOperations/additionWithProductNoParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.additionWithProductNoParentheses, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("CombinedOperations/additionWithDivisionNoParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.additionWithDivisionNoParentheses, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("CombinedOperations/subtractionWithProductNoParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.subtractionWithProductNoParentheses, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("CombinedOperations/subtractionWithDivisionNoParentheses") { benchmark in
            for _ in benchmark.scaledIterations {
                let expression = try! MathExpression(String(format: Formula.CombinedOperationsTests.subtractionWithDivisionNoParentheses, a, b, c))
                blackHole(expression.evaluate())
            }
        }
    }
}
