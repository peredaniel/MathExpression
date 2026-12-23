//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpressionTestHelpers
import Testing

struct CombinedOperationsTests {
    @Test func productOfAddition() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.productOfAddition, a, b, c, d),
            expectedResult: (Double(a) + Double(b)) * (Double(c) + Double(d))
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func squareOfAddition() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.productOfAddition, a, b, a, b),
            expectedResult: pow(Double(a) + Double(b), 2.0)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func productOfSubtraction() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.productOfSubtraction, a, b, c, d),
            expectedResult: (Double(a) - Double(b)) * (Double(c) - Double(d))
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func squareOfSubtraction() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.productOfSubtraction, a, b, a, b),
            expectedResult: pow(Double(a) - Double(b), 2.0)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func productOfAdditionWithSubtraction() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.randomExcluding(c)
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.productOfAdditionWithSubtraction, a, b, c, d),
            expectedResult: (Double(a) + Double(b)) * (Double(c) - Double(d))
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func productOfAdditionWithSubtractionIdentity() {
        let a = Int16.random()
        let b = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.productOfAdditionWithSubtraction, a, b, a, b),
            expectedResult: pow(Double(a), 2.0) - pow(Double(b), 2.0)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func divisionOfAdditionWithSubtraction() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.randomExcluding(c)
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.divisionOfAdditionWithSubtraction, a, b, c, d),
            expectedResult: (Double(a) + Double(b)) / (Double(c) - Double(d))
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func divisionOfProductOfAdditionsWithProductOfSubtractions() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let e = Int16.random()
        let f = Int16.randomExcluding(e)
        let g = Int16.random()
        let h = Int16.randomExcluding(g)
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.divisionOfProductOfAdditionsWithProductOfSubtractions, a, b, c, d, e, f, g, h),
            expectedResult: (Double(a) + Double(b)) * (Double(c) + Double(d)) / ((Double(e) - Double(f)) * (Double(g) - Double(h)))
        )
        #expect(operation.compute().rounded(toPlaces: 6) == operation.expectedResult.rounded(toPlaces: 6))
    }

    @Test func divisionOfCrossedProducts() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let d = Int16.random()
        let e = Int16.random()
        let f = Int16.random()
        let g = Int16.random()
        let h = Int16.randomExcluding(g)
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.divisionOfCrossedProducts, a, b, c, d, e, f, g, h),
            expectedResult: (Double(a) + Double(b)) * (Double(c) - Double(d)) / ((Double(e) + Double(f)) * (Double(g) - Double(h)))
        )
        #expect(operation.compute().rounded(toPlaces: 6) == operation.expectedResult.rounded(toPlaces: 6))
    }

    @Test func additionWithProductNoParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.additionWithProductNoParentheses, a, b, c),
            expectedResult: Double(a) + Double(b) * Double(c)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func additionWithDivisionNoParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.additionWithDivisionNoParentheses, a, b, c),
            expectedResult: Double(a) + Double(b) / Double(c)
        )
        #expect(operation.compute().rounded(toPlaces: 6) == operation.expectedResult.rounded(toPlaces: 6))
    }

    @Test func subtractionWithProductNoParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.subtractionWithProductNoParentheses, a, b, c),
            expectedResult: Double(a) * Double(b) - Double(c)
        )
        #expect(operation.compute() == operation.expectedResult)
    }

    @Test func subtractionWithDivisionNoParentheses() {
        let a = Int16.random()
        let b = Int16.random()
        let c = Int16.random()
        let operation = Operation(
            String(format: Formula.CombinedOperationsTests.subtractionWithDivisionNoParentheses, a, b, c),
            expectedResult: Double(a) - Double(b) / Double(c)
        )
        #expect(operation.compute().rounded(toPlaces: 6) == operation.expectedResult.rounded(toPlaces: 6))
    }
}
