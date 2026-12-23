//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

struct AbelianMultiplicativeGroupAxiomTests {
    @Test func neutralElement() throws {
        let a = Int16.random()
        let neutralElement: Int16 = 1

        let leftNeutralExpression = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.neutralElement, neutralElement, a))
        let rightNeutralExpression = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.neutralElement, a, neutralElement))
        let expectedResult = Double(a)

        #expect(leftNeutralExpression.evaluate() == rightNeutralExpression.evaluate())
        #expect(leftNeutralExpression.evaluate() == expectedResult)
    }

    @Test func inverse() throws {
        let a = Int16.random()

        let inverseExpression = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.inverseElement, a))
        let leftProductWithInverse = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.leftInverse, a, a))
        let rightProductWithInverse = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.rightInverse, a, a))
        let expectedResult = 1.0 / Double(a)

        #expect(inverseExpression.evaluate() == expectedResult)
        #expect(leftProductWithInverse.evaluate() == rightProductWithInverse.evaluate())
        // We need to round the evaluation result to catch cases in which the result is off 1 by 10^(-6) or less,
        // such as 0.99999999999953 or 1.0000000000005138
        // These errors are acceptable minor errors inherent to floating value computations and not the
        // algorithm itself.
        #expect(leftProductWithInverse.evaluate().rounded(.toNearestOrAwayFromZero) == 1.0)
    }

    @Test func associativity() throws {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()

        let leftAssociativityExpression = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.leftAssociativity, a, b, c))
        let rightAssociativityExpression = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.rightAssociativity, a, b, c))
        let expectedResult = Double(a) * Double(b) * Double(c)

        #expect(leftAssociativityExpression.evaluate() == rightAssociativityExpression.evaluate())
        #expect(leftAssociativityExpression.evaluate() == expectedResult)
    }

    @Test func commutativity() throws {
        let a = Int16.random()
        let b = Int16.random()

        let firstExpression = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.commutativity, a, b))
        let secondExpression = try MathExpression(String(format: Formula.AbelianMultiplicativeGroupAxiomTests.commutativity, b, a))
        let expectedResult = Double(a) * Double(b)

        #expect(firstExpression.evaluate() == secondExpression.evaluate())
        #expect(firstExpression.evaluate() == expectedResult)
    }
}
