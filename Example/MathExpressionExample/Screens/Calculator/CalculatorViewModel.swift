//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpression
import Observation

@MainActor
@Observable
final class CalculatorViewModel {
    private(set) var operationResult: String = "0"
    private(set) var expression: String = ""
    private(set) var clearButtonTitle: String = "AC"
    private(set) var errorMessage: String?

    private var shouldClearNewCharactersOnNextTap: Bool = true

    /// Handles a key press. After a validation error, the next key press starts a new calculation.
    func keyTapped(_ key: String) {
        if errorMessage != nil {
            reset()
        }
        parseKeyTapped(key)
    }

    func reset() {
        expression = ""
        operationResult = "0"
        errorMessage = nil
        clearButtonTitle = "AC"
        shouldClearNewCharactersOnNextTap = true
    }
}

private extension CalculatorViewModel {
    func parseKeyTapped(_ value: String) {
        switch value {
        case "=":
            if !expression.isEmpty, expression.last != ")" {
                updateExpression(operationResult)
            }
            evaluateExpression()
        case "+/-":
            guard !operationResult.isEmpty, operationResult != "0" else { return }
            if operationResult.starts(with: "-") {
                operationResult = String(operationResult.dropFirst())
            } else {
                operationResult = "-\(operationResult)"
            }
        case "0", "1", "2", "3", "4", "5", "6", "7", "8", "9":
            if operationResult == "0" || shouldClearNewCharactersOnNextTap {
                operationResult = value
                clearButtonTitle = "C"
                shouldClearNewCharactersOnNextTap = false
            } else if expression.last == "=" {
                expression = ""
            } else {
                operationResult += value
            }
        case "+", "-", "*", "/":
            if shouldClearNewCharactersOnNextTap {
                expression = ""
            }
            if expression.last != ")", operationResult != "0" {
                updateExpression(operationResult)
            }
            updateExpression(value)
            shouldClearNewCharactersOnNextTap = true
        case "(", ")":
            if value == ")" {
                updateExpression(operationResult)
            } else {
                shouldClearNewCharactersOnNextTap = true
            }
            updateExpression(value)
        case "AC":
            operationResult = "0"
            expression = ""
        case "C":
            operationResult = "0"
            clearButtonTitle = "AC"
        case ".":
            operationResult += "."
        default:
            break
        }
    }

    func updateExpression(_ newCharacters: String) {
        if !expression.isEmpty, expression.last != "(", newCharacters != ")" {
            expression += " \(newCharacters)"
        } else {
            expression += newCharacters
        }
    }

    func evaluateExpression() {
        do {
            let mathExpression = try MathExpression(expression, transformation: MathTransformation.numericValueOrZero.function)
            let result = Formatter.mathExpression.string(from: NSNumber(value: mathExpression.evaluate())) ?? ""
            operationResult = result
            updateExpression("=")
            shouldClearNewCharactersOnNextTap = true
            clearButtonTitle = "AC"
        } catch {
            errorMessage = error.validationMessage
        }
    }
}
