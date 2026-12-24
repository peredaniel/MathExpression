//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func abelianAdditiveGroupAxiomsBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let a = Int16.random(using: &generator)
        let neutralElement: Int16 = 0
        Benchmark("AbelianAdditiveGroupAxioms/neutralElement") { benchmark in
            for _ in benchmark.scaledIterations {
                let leftNeutralExpression = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.neutralElement, neutralElement, a))
                blackHole(leftNeutralExpression.evaluate())

                let rightNeutralExpression = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.neutralElement, a, neutralElement))
                blackHole(rightNeutralExpression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        Benchmark("AbelianAdditiveGroupAxioms/inverse") { benchmark in
            for _ in benchmark.scaledIterations {
                let inverseExpression = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.inverseElement, a))
                blackHole(inverseExpression.evaluate())

                let leftProductWithInverse = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.leftInverse, a, a))
                blackHole(leftProductWithInverse.evaluate())

                let rightProductWithInverse = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.rightInverse, a, a))
                blackHole(rightProductWithInverse.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        let c = Int16.random(using: &generator)
        Benchmark("AbelianAdditiveGroupAxioms/associativity") { benchmark in
            for _ in benchmark.scaledIterations {
                let leftAssociativityExpression = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.leftAssociativity, a, b, c))
                blackHole(leftAssociativityExpression.evaluate())

                let rightAssociativityExpression = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.rightAssociativity, a, b, c))
                blackHole(rightAssociativityExpression.evaluate())
            }
        }
    }

    do {
        let a = Int16.random(using: &generator)
        let b = Int16.random(using: &generator)
        Benchmark("AbelianAdditiveGroupAxioms/commutativity") { benchmark in
            for _ in benchmark.scaledIterations {
                let firstExpression = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.commutativity, a, b))
                blackHole(firstExpression.evaluate())

                let secondExpression = try! MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.commutativity, b, a))
                blackHole(secondExpression.evaluate())
            }
        }
    }
}
