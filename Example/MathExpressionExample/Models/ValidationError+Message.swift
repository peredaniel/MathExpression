//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import MathExpression

extension MathExpression.ValidationError {
    /// A user-facing description of the validation failure, shared by every screen of the example app.
    var message: String {
        switch self {
        case .emptyExpression:
            "The expression is empty!"
        case .misplacedBrackets:
            "There is a bracket out of place."
        case .unevenOpeningClosingBracketNumber:
            "The number of opening and closing brackets is uneven!"
        case .invalidConsecutiveOperators(let value):
            "The combination of operators \(value) is not valid."
        case .startsWithNonSumOrSubtractionOperator(let value):
            "The expression can not start with the \(value) operator."
        case .endsWithOperator(let value):
            "The expression can not end with the \(value) operator."
        case .missingOperator(let value):
            "An operator is missing near \(value)."
        }
    }
}

extension Error {
    /// The message to show for an error thrown while building a `MathExpression`.
    var validationMessage: String {
        (self as? MathExpression.ValidationError)?.message ?? localizedDescription
    }
}
