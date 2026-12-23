//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpressionTestHelpers
import Testing

struct ProductTests {
    @Test func simpleProduct() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductTests.simpleProduct, a, b),
            expectedResult: Double(a) * Double(b)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func complicatedProduct() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductTests.complicatedProduct, a, b, c, d),
            expectedResult: Double(a) * Double(b) * Double(c) * Double(d)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func simpleProductWithParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductTests.simpleProductWithParentheses, a, b),
            expectedResult: Double(a) * Double(b)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func complicatedAdditionWithSingleParenthesis() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductTests.complicatedProductWithSingleParenthesis, a, b, c, d),
            expectedResult: Double(a) * Double(b) * Double(c) * Double(d)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func complicatedProductWithMultipleParenthesis() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductTests.complicatedProductWithMultipleParenthesis, a, b, c, d),
            expectedResult: Double(a) * Double(b) * Double(c) * Double(d)
        )
        #expect(operation.compute() == operation.expectedResult)
    }
}
