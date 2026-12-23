//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

private typealias Invalid = Formula.ValidationTests.Invalid
private typealias Valid = Formula.ValidationTests.Valid
typealias ValidationError = MathExpression.ValidationError

struct ValidationTests {
    // Swift Testing creates a new suite instance per test (and per argument), so every case gets fresh operands.
    private let a = Int16.random()
    private let b = Int16.random()
    private let c = Int16.random()
    private let d = Int16.random()
    private let e: Int16

    init() {
        // Every template subtracts `e` from `d` inside a divisor, so they must differ to avoid dividing by zero.
        e = Int16.randomExcluding(d)
    }

    /// Fills a formula template with the suite's operands. Templates with fewer placeholders ignore the extra ones.
    private func formula(_ template: String) -> String {
        String(format: template, a, b, c, d, e)
    }

    // MARK: - Invalid formulae

    @Test func emptyExpressionThrows() {
        #expect(throws: ValidationError.emptyExpression) { try MathExpression("") }
    }

    @Test(arguments: [
        (Invalid.unevenBracketNumber, ValidationError.unevenOpeningClosingBracketNumber),
        (Invalid.misplacedBrackets, ValidationError.misplacedBrackets)
    ])
    func malformedBracketsThrow(template: String, expectedError: ValidationError) {
        #expect(throws: expectedError) { try MathExpression(formula(template)) }
    }

    @Test(arguments: [
        (Invalid.misplacedSumAndClosingBracket, "+"),
        (Invalid.misplacedSubtractionAndClosingBracket, "-"),
        (Invalid.misplacedProductAndClosingBracket, "*"),
        (Invalid.misplacedDivisionAndClosingBracket, "/"),
        (Invalid.endsWithSum, "+"),
        (Invalid.endsWithSubtraction, "-"),
        (Invalid.endsWithProduct, "*"),
        (Invalid.endsWithDivision, "/")
    ])
    func endingWithOperatorThrows(template: String, mathOperator: String) {
        #expect(throws: ValidationError.endsWithOperator(mathOperator)) { try MathExpression(formula(template)) }
    }

    @Test(arguments: [
        (Invalid.misplacedOpeningBracketAndProduct, "*"),
        (Invalid.misplacedOpeningBracketAndDivision, "/"),
        (Invalid.startsWithProduct, "*"),
        (Invalid.startsWithDivision, "/")
    ])
    func startingWithMultiplicativeOperatorThrows(template: String, mathOperator: String) {
        #expect(throws: ValidationError.startsWithNonSumOrSubtractionOperator(mathOperator)) {
            try MathExpression(formula(template))
        }
    }

    @Test(arguments: [
        (Invalid.productFollowedByDivision, "*/"),
        (Invalid.divisionFollowedByProduct, "/*"),
        (Invalid.consecutiveProducts, "**"),
        (Invalid.consecutiveDivisions, "//"),
        (Invalid.sumFollowedByProduct, "+*"),
        (Invalid.sumFollowedByDivision, "+/"),
        (Invalid.subtractionFollowedByProduct, "-*"),
        (Invalid.subtractionFollowedByDivision, "-/")
    ])
    func invalidConsecutiveOperatorsThrow(template: String, operators: String) {
        #expect(throws: ValidationError.invalidConsecutiveOperators(operators)) { try MathExpression(formula(template)) }
    }

    @Test(arguments: [
        (Invalid.numberBeforeOpeningBracket, "2("),
        (Invalid.numberAfterClosingBracket, ")2"),
        (Invalid.adjacentBrackets, ")(")
    ])
    func implicitMultiplicationThrows(template: String, offendingPair: String) {
        #expect(throws: ValidationError.missingOperator(offendingPair)) { try MathExpression(formula(template)) }
    }

    /// Compiles only while `MathExpression.init` uses typed throws: `error` is a `ValidationError`, so the
    /// `switch` is exhaustive without a cast.
    @Test func initializerThrowsTypedValidationError() {
        do {
            _ = try MathExpression(formula(Invalid.numberBeforeOpeningBracket))
            Issue.record("Expected a validation error")
        } catch {
            switch error {
            case .missingOperator(let offendingPair):
                #expect(offendingPair == "2(")
            case .emptyExpression, .misplacedBrackets, .unevenOpeningClosingBracketNumber,
                 .invalidConsecutiveOperators, .startsWithNonSumOrSubtractionOperator, .endsWithOperator:
                Issue.record("Unexpected validation error: \(error)")
            }
        }
    }

    // MARK: - Valid formulae

    @Test(arguments: [
        Valid.generic,
        Valid.consecutiveSubtractions,
        Valid.consecutiveSums,
        Valid.consecutiveSumAndSubtraction,
        Valid.consecutiveSubtractionAndSum,
        Valid.negatedBracket,
        Valid.negatedBracketProduct,
        Valid.numberBeforeParenthesizedProduct,
        Valid.parenthesizedProductBeforeNumber
    ])
    func validFormulaDoesNotThrow(template: String) {
        #expect(throws: Never.self) { try MathExpression(formula(template)) }
    }
}
