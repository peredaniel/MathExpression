//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

struct AdditionTests {
    @Test func simpleAddition() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionTests.simpleAddition, a, b),
            expectedResult: Double(a) + Double(b)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func complicatedAddition() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionTests.complicatedAddition, a, b, c, d),
            expectedResult: Double(a) + Double(b) + Double(c) + Double(d)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func simpleAdditionWithParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionTests.simpleAdditionWithParentheses, a, b),
            expectedResult: Double(a) + Double(b)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func complicatedAdditionWithSingleParenthesis() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionTests.complicatedAdditionWithSingleParenthesis, a, b, c, d),
            expectedResult: Double(a) + Double(b) + Double(c) + Double(d)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func complicatedAdditionWithMultipleParenthesis() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let e = Int16.random()
        let f = Int16.random()
        let operation = Operation(
            String(format: Formula.AdditionTests.complicatedAdditionWithMultipleParenthesis, a, b, c, d, e, f),
            expectedResult: Double(a) + Double(b) + Double(c) + Double(d) + Double(e) + Double(f)
        )
        #expect(operation.compute() == operation.expectedResult)
    }
}
