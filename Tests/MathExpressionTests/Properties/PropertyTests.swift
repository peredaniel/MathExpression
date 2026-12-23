//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import MathExpression
import MathExpressionTestHelpers
import Testing

/// Property-based tests: thousands of generated inputs per run, from fixed seeds so that failures reproduce.
struct PropertyTests {
    private static let seeds: [UInt64] = Array(0..<20)
    private static let expressionsPerSeed = 250

    /// Every generated expression evaluates to exactly the value of the tree it was written from, bit for bit,
    /// including the sign of zero. Any `nan` matches any `nan`.
    @Test(arguments: seeds)
    func evaluationMatchesReference(seed: UInt64) {
        var generator = SeededRandomNumberGenerator(seed: seed)
        for _ in 0..<Self.expressionsPerSeed {
            let tree = ExpressionTree.random(depth: 6, using: &generator)
            let input = tree.render(using: &generator)
            let expected = tree.value

            let actual: Double
            do {
                actual = try MathExpression(input, transformation: { ExpressionTree.transform($0) }).evaluate()
            } catch {
                Issue.record("Seed \(seed): \(input.debugDescription) was rejected with \(error)")
                continue
            }

            let matches = actual.isNaN ? expected.isNaN : actual.bitPattern == expected.bitPattern
            #expect(matches, "Seed \(seed): \(input.debugDescription) gave \(actual), expected \(expected)")
        }
    }

    /// Arbitrary strings built from the characters the parser cares about either throw a validation error or
    /// evaluate: they never crash or hang.
    @Test(arguments: seeds)
    func arbitraryInputNeverCrashes(seed: UInt64) {
        let alphabet = Array("0123456789.eE+-*/()() xy_\t")
        var generator = SeededRandomNumberGenerator(seed: seed)
        var accepted = 0
        for _ in 0..<Self.expressionsPerSeed {
            let length = Int.random(in: 0...40, using: &generator)
            let input = String((0..<length).map { _ in alphabet.randomElement(using: &generator)! })
            if let expression = try? MathExpression(input) {
                _ = expression.evaluate()
                accepted += 1
            }
        }
        // Sanity check that the generator reaches the evaluator, not only the validation errors.
        #expect(accepted > 0)
    }

    /// Wrapping a valid expression in brackets, or adding whitespace around it, never changes its value.
    @Test(arguments: seeds)
    func bracketsAndWhitespaceDoNotChangeTheValue(seed: UInt64) throws {
        var generator = SeededRandomNumberGenerator(seed: seed)
        for _ in 0..<Self.expressionsPerSeed {
            let input = ExpressionTree.random(depth: 4, using: &generator).render(using: &generator)
            let plain = try MathExpression(input, transformation: { ExpressionTree.transform($0) }).evaluate()
            let wrapped = try MathExpression(" ( \n\(input)\t) ", transformation: { ExpressionTree.transform($0) })
                .evaluate()
            #expect(plain.isNaN ? wrapped.isNaN : plain.bitPattern == wrapped.bitPattern, "\(input.debugDescription)")
        }
    }
}
