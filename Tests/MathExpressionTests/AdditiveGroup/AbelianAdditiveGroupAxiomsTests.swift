//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

struct AbelianAdditiveGroupAxiomsTests {
    @Test func neutralElement() throws {
        let a = Int16.random()
        let neutralElement: Int16 = .zero

        let leftNeutralExpression = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.neutralElement, neutralElement, a))
        let rightNeutralExpression = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.neutralElement, a, neutralElement))
        let expectedResult = Double(a)

        #expect(leftNeutralExpression.evaluate() == rightNeutralExpression.evaluate())
        #expect(leftNeutralExpression.evaluate() == expectedResult)
    }

    @Test func inverse() throws {
        let a = Int16.random()

        let inverseExpression = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.inverseElement, a))
        let leftSumWithInverse = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.leftInverse, a, a))
        let rightSumWithInverse = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.rightInverse, a, a))
        let expectedResult = Double(a).negative

        #expect(inverseExpression.evaluate() == expectedResult)
        #expect(leftSumWithInverse.evaluate() == rightSumWithInverse.evaluate())
        #expect(leftSumWithInverse.evaluate() == .zero)
    }

    @Test func associativity() throws {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()

        let leftAssociativityExpression = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.leftAssociativity, a, b, c))
        let rightAssociativityExpression = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.rightAssociativity, a, b, c))
        let expectedResult = Double(a) + Double(b) + Double(c)

        #expect(leftAssociativityExpression.evaluate() == rightAssociativityExpression.evaluate())
        #expect(leftAssociativityExpression.evaluate() == expectedResult)
    }

    @Test func commutativity() throws {
        let a = Int16.random()
        let b = Int16.random()

        let firstExpression = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.commutativity, a, b))
        let secondExpression = try MathExpression(String(format: Formula.AbelianAdditiveGroupAxiomsTests.commutativity, b, a))
        let expectedResult = Double(a) + Double(b)

        #expect(firstExpression.evaluate() == secondExpression.evaluate())
        #expect(firstExpression.evaluate() == expectedResult)
    }
}
