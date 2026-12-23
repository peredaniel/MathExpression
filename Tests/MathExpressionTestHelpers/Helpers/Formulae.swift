//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

package enum Formula {
    package enum AbelianAdditiveGroupAxiomsTests {
        package static let neutralElement = "%d + %d"
        package static let inverseElement = "- %d"
        package static let leftInverse = "- %d + %d"
        package static let rightInverse = "%d + (- %d)"
        package static let leftAssociativity = "(%d + %d) + %d"
        package static let rightAssociativity = "%d + (%d + %d)"
        package static let commutativity = "%d + %d"
    }

    package enum AbelianMultiplicativeGroupAxiomTests {
        package static let neutralElement = "%d * %d"
        package static let inverseElement = "1 / %d"
        package static let leftInverse = "(1 / %d) * %d"
        package static let rightInverse = "%d * (1 / %d)"
        package static let leftAssociativity = "(%d * %d) * %d"
        package static let rightAssociativity = "%d * (%d * %d)"
        package static let commutativity = "%d * %d"
    }

    package enum AdditionAndSubtractionTests {
        package static let simpleOperation = "%d - %d + %d"
        package static let simpleOperationWithParentheses = "%d - (-%d + %d)"
        package static let simpleOperationWithParenthesesAndInitialMinus = "- (%d - %d) - %d + %d"
    }

    package enum AdditionTests {
        package static let simpleAddition = "%d + %d"
        package static let complicatedAddition = "%d + %d + %d + %d"
        package static let simpleAdditionWithParentheses = "(%d + %d)"
        package static let complicatedAdditionWithSingleParenthesis = "%d + (%d + %d) + %d"
        package static let complicatedAdditionWithMultipleParenthesis = "(%d + %d) + %d + ((%d + %d) + %d)"
    }

    package enum CombinedOperationsTests {
        package static let productOfAddition = "(%d + %d) * (%d + %d)"
        package static let productOfSubtraction = "(%d - %d) * (%d - %d)"
        package static let productOfAdditionWithSubtraction = "(%d + %d) * (%d - %d)"
        package static let divisionOfAdditionWithSubtraction = "(%d + %d) / (%d - %d)"
        package static let divisionOfProductOfAdditionsWithProductOfSubtractions = "(%d + %d) * (%d + %d) / ((%d - %d) * (%d - %d))"
        package static let divisionOfCrossedProducts = "(%d + %d) * (%d - %d) / ((%d + %d) * (%d - %d))"
        package static let additionWithProductNoParentheses = "%d + %d * %d"
        package static let additionWithDivisionNoParentheses = "%d + %d / %d"
        package static let subtractionWithProductNoParentheses = "%d * %d - %d"
        package static let subtractionWithDivisionNoParentheses = "%d - %d / %d"
    }

    package enum DivisionTests {
        package static let simpleDivision = "%d / %d"
        package static let simpleDivisionWithParentheses = "(%d / %d)"
        package static let simpleDivisionWithParenthesesWithInitialDivision = "1 / (%d / %d)"
        package static let complicatedDivision = "%d / %d / %d"
        package static let divideSingleNumber = "1 / %d"
        package static let consecutiveDivisionExpressionWithInitialDivision = "1 / %d / %d / %d"
    }

    package enum FieldAxiomTests {
        package static let leftDistributivityFactored = "%d * (%d + %d)"
        package static let rightDistributivityFactored = "(%d + %d) * %d"
        package static let distributivityExpanded = "(%d * %d) + (%d * %d)"
    }

    package enum ProductAndDivisionTests {
        package static let simpleOperation = "%d / %d * %d"
        package static let simpleOperationWithParentheses = "%d / (1 / %d * %d)"
        package static let simpleOperationWithParenthesesAndInitialDivision = "1 / (%d / %d) / %d * %d"
        package static let complicatedOperationWithParentheses = "(1 / %d * (%d / %d) * %d) / (%d * %d)"
    }

    package enum ProductTests {
        package static let simpleProduct = "%d * %d"
        package static let complicatedProduct = "%d * %d * %d * %d"
        package static let simpleProductWithParentheses = "(%d * %d)"
        package static let complicatedProductWithSingleParenthesis = "%d * (%d * %d) * %d"
        package static let complicatedProductWithMultipleParenthesis = "(%d * %d) * (%d * %d)"
    }

    package enum SubtractionTests {
        package static let simpleSubtraction = "%d - %d"
        package static let simpleSubtractionWithParentheses = "(%d - %d)"
        package static let simpleSubtractionWithParenthesesWithInitialMinus = "- (%d - %d)"
        package static let complicatedSubtraction = "%d - %d - %d"
        package static let negativeSingleNumber = "- %d"
        package static let negativeExpressionWithInitialMinus = "- %d - %d - %d"
    }

    package enum TransformationTests {
        package static let productOfAddition = "(%d + %@) * (%d + %@)"
        package static let productOfSubtraction = "(%d - %@) * (%d - %@)"
        package static let productOfAdditionWithSubtraction = "(%d + %@) * (%d - %@)"
        package static let divisionOfAdditionWithSubtraction = "(%d + %@) / (%d - %@)"
        package static let divisionOfProductOfAdditionsWithProductOfSubtractions = "(%d + %@) * (%d + %@) / ((%d - %@) * (%d - %@))"
        package static let divisionOfCrossedProducts = "(%d + %@) * (%d - %@) / ((%d + %@) * (%d - %@))"
    }

    package enum ValidationTests {
        package enum Invalid {
            package static let unevenBracketNumber = "(%d + %d) * %d / %d - %d)"
            package static let misplacedBrackets = ")%d) + %d) * (%d / (%d - %d)"
            package static let misplacedSumAndClosingBracket = "(%d + %d +) * (%d / (%d - %d))"
            package static let misplacedSubtractionAndClosingBracket = "(%d + %d -) * (%d / (%d - %d))"
            package static let misplacedProductAndClosingBracket = "(%d + %d *) * (%d / (%d - %d))"
            package static let misplacedDivisionAndClosingBracket = "(%d + %d /) * (%d / (%d - %d))"
            package static let misplacedOpeningBracketAndProduct = "(%d + %d) * (%d / (* %d - %d))"
            package static let misplacedOpeningBracketAndDivision = "(%d + %d) * (%d / (/ %d - %d))"
            package static let productFollowedByDivision = "(%d + %d) * / (%d / (%d - %d))"
            package static let divisionFollowedByProduct = "(%d + %d) / * (%d / (%d - %d))"
            package static let consecutiveProducts = "(%d + %d) * * (%d / (%d - %d))"
            package static let consecutiveDivisions = "(%d + %d) / / (%d / (%d - %d))"
            package static let sumFollowedByProduct = "(%d + %d) + * (%d / (%d - %d))"
            package static let sumFollowedByDivision = "(%d + %d) + / (%d / (%d - %d))"
            package static let subtractionFollowedByProduct = "(%d + %d) - * (%d / (%d - %d))"
            package static let subtractionFollowedByDivision = "(%d + %d) - / (%d / (%d - %d))"
            package static let startsWithProduct = "* (%d + %d) / (%d / (%d - %d))"
            package static let startsWithDivision = "/ (%d + %d) * (%d / (%d - %d))"
            package static let endsWithSum = "(%d + %d) * (%d / (%d - %d)) +"
            package static let endsWithSubtraction = "(%d + %d) * (%d / (%d - %d)) -"
            package static let endsWithProduct = "(%d + %d) * (%d / (%d - %d)) *"
            package static let endsWithDivision = "(%d + %d) * (%d / (%d - %d)) /"
            // The operand adjacent to the bracket is a fixed literal so the thrown
            // `.missingOperator` associated value is deterministic regardless of the random operands.
            package static let numberBeforeOpeningBracket = "2(%d + %d)"
            package static let numberAfterClosingBracket = "(%d + %d)2"
            package static let adjacentBrackets = "(%d + %d)(%d + %d)"
        }

        package enum Valid {
            package static let generic = "(%d + %d) * (%d / (%d - %d))"
            package static let consecutiveSubtractions = "(%d - - %d) * (%d / (%d - %d))"
            package static let consecutiveSums = "(%d + + %d) * (%d / (%d - %d))"
            package static let consecutiveSumAndSubtraction = "(%d + %d) * (%d / (%d + - %d))"
            package static let consecutiveSubtractionAndSum = "(%d + %d) * (%d / (%d - + %d))"
            package static let negatedBracket = "- (%d + %d)"
            package static let negatedBracketProduct = "- (%d + %d) * (%d + %d)"
            package static let numberBeforeParenthesizedProduct = "%d * (%d + %d)"
            package static let parenthesizedProductBeforeNumber = "(%d + %d) * %d"
        }
    }
}
