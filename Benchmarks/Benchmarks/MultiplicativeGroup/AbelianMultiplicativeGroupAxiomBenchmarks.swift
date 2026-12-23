//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func abelianMultiplicativeGroupAxiomBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let neutralElement: Int16 = 1
        Benchmark("AbelianMultiplicativeGroupAxiom/neutralElement") { benchmark in
            for _ in benchmark.scaledIterations {
                let leftNeutralExpression = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.neutralElement, neutralElement, a))
                blackHole(leftNeutralExpression.evaluate())

                let rightNeutralExpression = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.neutralElement, a, neutralElement))
                blackHole(rightNeutralExpression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        Benchmark("AbelianMultiplicativeGroupAxiom/inverse") { benchmark in
            for _ in benchmark.scaledIterations {
                let inverseExpression = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.inverseElement, a))
                blackHole(inverseExpression.evaluate())

                let leftProductWithInverse = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.leftInverse, a, a))
                blackHole(leftProductWithInverse.evaluate())

                let rightProductWithInverse = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.rightInverse, a, a))
                blackHole(rightProductWithInverse.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("AbelianMultiplicativeGroupAxiom/associativity") { benchmark in
            for _ in benchmark.scaledIterations {
                let leftAssociativityExpression = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.leftAssociativity, a, b, c))
                blackHole(leftAssociativityExpression.evaluate())

                let rightAssociativityExpression = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.rightAssociativity, a, b, c))
                blackHole(rightAssociativityExpression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("AbelianMultiplicativeGroupAxiom/commutativity") { benchmark in
            for _ in benchmark.scaledIterations {
                let firstExpression = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.commutativity, a, b))
                blackHole(firstExpression.evaluate())

                let secondExpression = try! MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.commutativity, b, a))
                blackHole(secondExpression.evaluate())
            }
        }
    }
}
