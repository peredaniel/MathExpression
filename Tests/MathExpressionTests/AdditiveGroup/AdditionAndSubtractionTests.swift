//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

struct AdditionAndSubtractionTests {
    @Test func simpleOperation() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionAndSubtractionTests.simpleOperation, a, b, c),
            expectedResult: Double(a) - Double(b) + Double(c)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func simpleOperationWithParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionAndSubtractionTests.simpleOperationWithParentheses, a, b, c),
            expectedResult: Double(a) + Double(b) - Double(c)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func simpleOperationWithParenthesesAndInitialMinus() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionAndSubtractionTests.simpleOperationWithParenthesesAndInitialMinus, a, b, c, d),
            expectedResult: (Double(a) - Double(b)).negative - Double(c) + Double(d)
        )
        #expect(operation.compute() == operation.expectedResult)
    }
}
