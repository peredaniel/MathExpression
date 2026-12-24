//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

struct ProductAndDivisionTests {
    @Test func simpleOperation() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductAndDivisionTests.simpleOperation, a, b, c),
            expectedResult: Double(a) / Double(b) * Double(c)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func simpleOperationWithParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductAndDivisionTests.simpleOperationWithParentheses, a, b, c),
            expectedResult: Double(a) / (Double(c) / Double(b))
        )
        #expect(operation.compute().rounded(toPlaces: 6) == operation.expectedResult.rounded(toPlaces: 6))
    }

    @Test func simpleOperationWithParenthesesAndInitialDivision() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.ProductAndDivisionTests.simpleOperationWithParenthesesAndInitialDivision, a, b, c, d),
            expectedResult: 1.0 / (Double(a) / Double(b)) / Double(c) * Double(d)
        )
        #expect(operation.compute().rounded(toPlaces: 6) == operation.expectedResult.rounded(toPlaces: 6))
    }

    @Test func complicatedOperationWithParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let e = Int16.random()
        let f = Int16.random()

        let operation = Operation(
            String(format: Formula.ProductAndDivisionTests.complicatedOperationWithParentheses, a, b, c, d, e, f),
            expectedResult: (1.0 / Double(a) * (Double(b) / Double(c)) * Double(d)) / (Double(e) * Double(f))
        )
        #expect(operation.compute().rounded(toPlaces: 6) == operation.expectedResult.rounded(toPlaces: 6))
    }
}
