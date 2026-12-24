//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
@testable import MathExpression
import MathExpressionTestHelpers
import Testing

struct FactorialTransformationTests {
    let transformation: @Sendable (String) -> Double = { string in
        guard string.last == "!", let number = Int(string.dropLast()) else { return .zero }
        return Double(number.factorial())
    }

    @Test func productOfAddition() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)
        let c = Int16.random()
        let d = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.productOfAddition, a, "\(b)!", c, "\(d)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = (Double(a) + Double(b.factorial())) * (Double(c) + Double(d.factorial()))

        #expect(expression.evaluate() == expectedResult)
    }

    @Test func squareOfAddition() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.productOfAddition, a, "\(b)!", a, "\(b)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = pow(Double(a) + Double(b.factorial()), 2.0)

        #expect(expression.evaluate() == expectedResult)
    }

    @Test func productOfSubtraction() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)
        let c = Int16.random()
        let d = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.productOfSubtraction, a, "\(b)!", c, "\(d)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = (Double(a) - Double(b.factorial())) * (Double(c) - Double(d.factorial()))

        #expect(expression.evaluate() == expectedResult)
    }

    @Test func squareOfSubtraction() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.productOfSubtraction, a, "\(b)!", a, "\(b)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = pow(Double(a) - Double(b.factorial()), 2.0)

        #expect(expression.evaluate() == expectedResult)
    }

    @Test func productOfAdditionWithSubtraction() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)
        let c = Int16.random()
        let d = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.productOfAdditionWithSubtraction, a, "\(b)!", c, "\(d)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = (Double(a) + Double(b.factorial())) * (Double(c) - Double(d.factorial()))

        #expect(expression.evaluate() == expectedResult)
    }

    @Test func productOfAdditionWithSubtractionIdentity() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.productOfAdditionWithSubtraction, a, "\(b)!", a, "\(b)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = pow(Double(a), 2.0) - pow(Double(b.factorial()), 2.0)

        #expect(expression.evaluate() == expectedResult)
    }

    @Test func divisionOfAdditionWithSubtraction() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)
        let c = Int16.random()
        let d = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.divisionOfAdditionWithSubtraction, a, "\(b)!", c, "\(d)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = (Double(a) + Double(b.factorial())) / (Double(c) - Double(d.factorial()))

        #expect(expression.evaluate() == expectedResult)
    }

    @Test func divisionOfProductOfAdditionsWithProductOfSubtractions() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)
        let c = Int16.random()
        let d = Int.random(in: 0...10)
        let e = Int16.random()
        let f = Int.random(in: 0...10)
        let g = Int16.random()
        let h = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.divisionOfProductOfAdditionsWithProductOfSubtractions, a, "\(b)!", c, "\(d)!", e, "\(f)!", g, "\(h)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = (Double(a) + Double(b.factorial())) * (Double(c) + Double(d.factorial())) / ((Double(e) - Double(f.factorial())) * (Double(g) - Double(h.factorial())))

        #expect(expression.evaluate().rounded(toPlaces: 6) == expectedResult.rounded(toPlaces: 6))
    }

    @Test func divisionOfCrossedProducts() throws {
        let a = Int16.random()
        let b = Int.random(in: 0...10)
        let c = Int16.random()
        let d = Int.random(in: 0...10)
        let e = Int16.random()
        let f = Int.random(in: 0...10)
        let g = Int16.random()
        let h = Int.random(in: 0...10)

        let formula = String(format: Formula.TransformationTests.divisionOfCrossedProducts, a, "\(b)!", c, "\(d)!", e, "\(f)!", g, "\(h)!")
        let expression = try MathExpression(formula, transformation: transformation)
        let expectedResult = (Double(a) + Double(b.factorial())) * (Double(c) - Double(d.factorial())) / ((Double(e) + Double(f.factorial())) * (Double(g) - Double(h.factorial())))

        #expect(expression.evaluate().rounded(toPlaces: 6) == expectedResult.rounded(toPlaces: 6))
    }
}
