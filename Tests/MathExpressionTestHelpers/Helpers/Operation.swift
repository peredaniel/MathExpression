//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import MathExpression

package struct Operation {
    private let expression: MathExpression
    package let expectedResult: Double

    package init(_ expression: String, expectedResult: Double) {
        self.expression = try! MathExpression(expression)
        self.expectedResult = expectedResult
    }

    package func compute() -> Double {
        return expression.evaluate()
    }
}
