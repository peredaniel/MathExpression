//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import MathExpression
import Testing

/// Inputs the string-rewriting parser of 1.x evaluated incorrectly. Expected values are written as Swift
/// expressions, so both sides follow the same IEEE 754 rounding.
struct ParsingTests {
    private static let evaluationCases: [(String, Double)] = [
        // Signs after operators.
        ("2 * +3", 2.0 * 3),
        ("6 / +3", 6.0 / 3),
        ("2 * - - 3", 2.0 * 3),
        ("2 - - 3", 2.0 + 3),
        ("-(2 + 3) * 2", -(2.0 + 3) * 2),
        // Left associativity.
        ("8 / 2 / 2", 8.0 / 2 / 2),
        ("1 / 3 / 7", 1.0 / 3 / 7),
        ("10 - 3 - 2", 10.0 - 3 - 2),
        // Exponent notation.
        ("1e-5 * 100000", 1e-5 * 100_000),
        ("2.5e+2", 250),
        ("1E3 - 1", 999),
        // Values of parenthesized parts keep full precision.
        ("(1 / 3) * 3", (1.0 / 3) * 3),
        ("(1 / 100000000000000000000) * 100000000000000000000", (1.0 / 1e20) * 1e20),
        ("(0 - 5) * 2", -10),
        ("(1 / 0) + 1", .infinity),
        // Any whitespace is ignored.
        ("1\t+ 2", 3),
        ("1 +\n2", 3)
    ]

    @Test(arguments: evaluationCases)
    func evaluatesCorrectly(input: String, expected: Double) throws {
        #expect(try MathExpression(input).evaluate() == expected)
    }

    @Test(arguments: [
        ("(1 + 2", MathExpression.ValidationError.Reason.unevenOpeningClosingBracketNumber),
        ("((1 + 2)", .unevenOpeningClosingBracketNumber),
        ("(1 + 2))", .unevenOpeningClosingBracketNumber),
        (")1 + 2(", .misplacedBrackets),
        ("1) + (2", .misplacedBrackets),
        ("()", .emptyExpression),
        ("1 + ()", .emptyExpression),
        (" \t\n", .emptyExpression),
        // Numbers separated only by whitespace are a missing operator, not one number.
        ("1 2", .missingOperator("12")),
        ("3.5 4", .missingOperator("54")),
        ("1\t2", .missingOperator("12")),
        ("12 * 3 4", .missingOperator("34")),
        ("1 .5", .missingOperator("1."))
    ])
    func rejectsMalformedInput(input: String, expected: MathExpression.ValidationError.Reason) {
        #expect(validationError(input)?.reason == expected)
    }

    /// The transformation receives the operand without whitespace, with each parenthesized part replaced by its
    /// value written so that `Double(_:)` reads it back.
    @Test(arguments: [
        ("x ^ (1 + 2)", "x^3"),
        ("x^(1 / 4)", "x^0.25"),
        ("x^(0 - 2)", "x^-2"),
        ("(1 / 100000000000000000000)^x", "1e-20^x"),
        ("ab_cd", "ab_cd"),
        // Whitespace inside a word is dropped, unless it separates two numbers.
        ("unit price", "unitprice"),
        ("x 1", "x1"),
        ("2 x", "2x"),
        ("inf", "inf"),
        ("0x10", "0x10")
    ])
    func transformationReceivesOperand(input: String, operand: String) throws {
        let expression = try MathExpression(input, transformation: { $0 == operand ? 1 : 0 })
        #expect(expression.evaluate() == 1)
    }

    @Test func underscoreIsAnOrdinaryCharacter() throws {
        let expression = try MathExpression("ab_cd + 1", transformation: { Double($0) ?? Double($0.count) })
        #expect(expression.evaluate() == 6)
    }

    @Test func longExpressionsDoNotExhaustTheStack() throws {
        let terms = 50_000
        let sum = try MathExpression(Array(repeating: "1", count: terms).joined(separator: " + "))
        #expect(sum.evaluate() == Double(terms))

        let depth = 1_000
        let nested = try MathExpression(String(repeating: "(", count: depth) + "1" + String(repeating: ")", count: depth))
        #expect(nested.evaluate() == 1)
    }

    @Test func evaluatingTwiceGivesTheSameResult() throws {
        let expression = try MathExpression("(1 + 2) * 3 - 4 / 5")
        #expect(expression.evaluate() == expression.evaluate())
    }
}
