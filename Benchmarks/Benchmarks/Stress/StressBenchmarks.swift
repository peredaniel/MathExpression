//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import MathExpression

func stressBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    do {
        let numberOfParentheses = 500
        var expression = String(repeating: "(", count: numberOfParentheses)
        expression += "10"
        expression += String(repeating: ")", count: numberOfParentheses)
        Benchmark("Stress/fullParenthesesSingleValue") { benchmark in
            for _ in benchmark.scaledIterations {
                let mathExpression = try! MathExpression(expression)
                blackHole(mathExpression.evaluate())
            }
        }
    }

    do {
        let numberOfParentheses = 500
        var expression = ""
        for _ in 0..<numberOfParentheses {
            expression += "(\(Int.random(in: -100...100, using: &generator)) + \(Int.random(in: -100...100, using: &generator)) * "
        }
        expression += "(\(Int.random(in: -100...100, using: &generator)) + \(Int.random(in: -100...100, using: &generator))"
        expression += String(repeating: ")", count: numberOfParentheses + 1)
        Benchmark("Stress/fullParenthesesSumAndProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                let mathExpression = try! MathExpression(expression)
                blackHole(mathExpression.evaluate())
            }
        }
    }

    do {
        let randomGenerator = RandomExpressionGenerator()
        let expression = randomGenerator.generateRandomExpression(combining: 500, using: &generator)
        Benchmark("Stress/randomExpression") { benchmark in
            for _ in benchmark.scaledIterations {
                let mathExpression = try! MathExpression(expression)
                blackHole(mathExpression.evaluate())
            }
        }
    }
}
