//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

struct SubtractionTests {
    @Test func simpleSubtraction() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.SubtractionTests.simpleSubtraction, a, b),
            expectedResult: Double(a) - Double(b)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func simpleSubtractionWithParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.SubtractionTests.simpleSubtractionWithParentheses, a, b),
            expectedResult: Double(a) - Double(b)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func simpleSubtractionWithParenthesesWithInitialMinus() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.SubtractionTests.simpleSubtractionWithParenthesesWithInitialMinus, a, b),
            expectedResult: Double(a).negative + Double(b)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func complicatedSubtraction() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.SubtractionTests.complicatedSubtraction, a, b, c),
            expectedResult: Double(a) - Double(b) - Double(c)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func negativeSingleNumber() {
        let a = Int16.random()
        let operation = Operation(
            String(format: Formula.SubtractionTests.negativeSingleNumber, a),
            expectedResult: Double(a).negative
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func negativeExpression() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.SubtractionTests.negativeExpressionWithInitialMinus, a, b, c),
            expectedResult: Double(a).negative - Double(b) - Double(c)
        )
        #expect(operation.compute() == operation.expectedResult)
    }
}
