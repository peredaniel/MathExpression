//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation

package final class RandomExpressionGenerator {
    package init() {}

    let inputs: [String: Int] = [
        Formula.AdditionTests.simpleAddition: 2,
        Formula.AdditionTests.complicatedAddition: 4,
        Formula.AdditionTests.simpleAdditionWithParentheses: 2,
        Formula.AdditionTests.complicatedAdditionWithSingleParenthesis: 4,
        Formula.AdditionTests.complicatedAdditionWithMultipleParenthesis: 6,
        Formula.AdditionAndSubtractionTests.simpleOperation: 3,
        Formula.AdditionAndSubtractionTests.simpleOperationWithParentheses: 3,
        Formula.AdditionAndSubtractionTests.simpleOperationWithParenthesesAndInitialMinus: 4,
        Formula.CombinedOperationsTests.productOfAddition: 4,
        Formula.CombinedOperationsTests.productOfSubtraction: 4,
        Formula.CombinedOperationsTests.productOfAdditionWithSubtraction: 4,
        Formula.CombinedOperationsTests.divisionOfAdditionWithSubtraction: 4,
        Formula.CombinedOperationsTests.divisionOfProductOfAdditionsWithProductOfSubtractions: 8,
        Formula.CombinedOperationsTests.divisionOfCrossedProducts: 8,
        Formula.DivisionTests.simpleDivision: 2,
        Formula.DivisionTests.simpleDivisionWithParentheses: 2,
        Formula.DivisionTests.simpleDivisionWithParenthesesWithInitialDivision: 2,
        Formula.DivisionTests.complicatedDivision: 3,
        Formula.DivisionTests.divideSingleNumber: 1,
        Formula.DivisionTests.consecutiveDivisionExpressionWithInitialDivision: 3,
        Formula.ProductAndDivisionTests.simpleOperation: 3,
        Formula.ProductAndDivisionTests.simpleOperationWithParentheses: 3,
        Formula.ProductAndDivisionTests.simpleOperationWithParenthesesAndInitialDivision: 4,
        Formula.ProductAndDivisionTests.complicatedOperationWithParentheses: 6,
        Formula.ProductTests.simpleProduct: 2,
        Formula.ProductTests.complicatedProduct: 4,
        Formula.ProductTests.simpleProductWithParentheses: 2,
        Formula.ProductTests.complicatedProductWithSingleParenthesis: 4,
        Formula.ProductTests.complicatedProductWithMultipleParenthesis: 4,
        Formula.SubtractionTests.simpleSubtraction: 2,
        Formula.SubtractionTests.simpleSubtractionWithParentheses: 2,
        Formula.SubtractionTests.simpleSubtractionWithParenthesesWithInitialMinus: 2,
        Formula.SubtractionTests.complicatedSubtraction: 3,
        Formula.SubtractionTests.negativeSingleNumber: 1,
        Formula.SubtractionTests.negativeExpressionWithInitialMinus: 3
    ]

    /// The formulae sorted by template, since dictionary order changes between runs and would defeat seeding.
    private lazy var sortedInputs: [(key: String, value: Int)] = inputs.sorted { $0.key < $1.key }

    package func generateRandomExpression(combining numberOfOperationsToCombine: Int) -> String {
        var generator = SystemRandomNumberGenerator()
        return generateRandomExpression(combining: numberOfOperationsToCombine, using: &generator)
    }

    package func generateRandomExpression<G: RandomNumberGenerator>(
        combining numberOfOperationsToCombine: Int,
        using generator: inout G
    ) -> String {
        var expression = ""
        var openingBrackets = 0

        for index in 0..<numberOfOperationsToCombine {
            // We randomly select a formula from the preselected set.
            guard let formulaPair = sortedInputs.randomElement(using: &generator) else { continue }

            // We randomly select an operator to connect with the previous formula (if any)
            if index > 0 {
                expression += ["*", "/", "+", "-"].randomElement(using: &generator)!
            }

            // We generate the formula string with random number values using the auxiliary function.
            let formula = generateString(for: formulaPair, using: &generator)

            // We randomly add an opening bracket (30% chance), or we add it if there's a "-" at the beginning of the
            // formula to prevent a validation failure.
            if UInt8.random(in: 0...100, using: &generator) <= 30 || formula.first == "-" {
                expression += "("
                openingBrackets += 1
            }

            expression += formula

            // If there's any open bracket, we randomly add a closing bracket (30% chance).
            if openingBrackets > 0, UInt8.random(in: 0...10, using: &generator) <= 30 {
                expression += ")"
                openingBrackets -= 1
            }
        }

        // In case there is still any open bracket without counterpart, we add closing brackets to match.
        expression += String(repeating: ")", count: openingBrackets)

        return expression
    }

    private func generateString<G: RandomNumberGenerator>(
        for formula: (key: String, value: Int),
        using generator: inout G
    ) -> String {
        var args: [Int16] = []

        for _ in 0..<formula.value {
            args.append(Int16.randomExcludingZero(using: &generator))
        }

        return String(format: formula.key, arguments: args)
    }
}
