//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpression
import Observation

/// A basic calculator that builds an expression key by key and evaluates it with `MathExpression`.
///
/// It behaves like the iOS calculator: an operator after `=` continues from the result, a second operator replaces
/// the first, and a number or `(` right after `)` (or `(` right after a number) multiplies. Invalid expressions that
/// can still be typed, such as an unclosed bracket, show the library's validation error.
@MainActor
@Observable
final class CalculatorViewModel {
    /// The number being typed, or the last result.
    private(set) var operationResult: String = "0"
    /// The expression typed so far, ending with `=` after an evaluation.
    private(set) var expression: String = ""
    private(set) var clearButtonTitle: String = "AC"
    private(set) var errorMessage: String?

    /// The completed parts of the expression: numbers, operators and brackets.
    private var tokens: [String] = []
    /// The number being typed, as typed.
    private var entry: String?
    /// The result of the last evaluation, while it is on screen.
    private var result: Double?
    private var openBrackets = 0

    /// Handles a key press. After a validation error, the next key press starts a new calculation.
    func keyTapped(_ key: String) {
        if errorMessage != nil {
            reset()
        }
        switch key {
        case "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", ".":
            typeDigit(key)
        case "+/-":
            toggleSign()
        case "+", "-", "*", "/":
            typeOperator(key)
        case "(":
            openBracket()
        case ")":
            closeBracket()
        case "=":
            evaluate()
        case "C":
            entry = nil
            operationResult = "0"
        case "AC":
            reset()
        default:
            break
        }
        updateDisplay()
    }

    func reset() {
        tokens = []
        entry = nil
        result = nil
        openBrackets = 0
        errorMessage = nil
        operationResult = "0"
        expression = ""
        clearButtonTitle = "AC"
    }
}

// MARK: - Keys

private extension CalculatorViewModel {
    func typeDigit(_ digit: String) {
        startNewCalculationIfShowingResult()
        if tokens.last == ")" {
            tokens.append("*")
        }

        var number = entry ?? ""
        if digit == "." {
            guard !number.contains(".") else { return }
            number = number.isEmpty || number == "-" ? number + "0." : number + "."
        } else if number == "0" || number == "-0" {
            number = String(number.dropLast()) + digit
        } else {
            number += digit
        }
        entry = number
        operationResult = number
    }

    func toggleSign() {
        if entry == nil, let result {
            // Continue from the result, negated.
            tokens = []
            entry = Self.token(for: result)
            self.result = nil
        }
        guard let number = entry, number != "0" else { return }
        entry = number.hasPrefix("-") ? String(number.dropFirst()) : "-" + number
        operationResult = entry ?? "0"
    }

    func typeOperator(_ symbol: String) {
        if let result {
            // Continue from the result.
            tokens = [Self.token(for: result)]
            self.result = nil
        }
        commitEntry()
        if tokens.isEmpty {
            // Like the iOS calculator, an operator first applies to the value on screen.
            tokens = [operationResult]
        } else if let last = tokens.last, Self.isOperator(last) {
            // A second operator replaces the first.
            tokens.removeLast()
        }
        tokens.append(symbol)
    }

    func openBracket() {
        startNewCalculationIfShowingResult()
        commitEntry()
        if let last = tokens.last, last == ")" || Self.isNumber(last) {
            tokens.append("*")
        }
        tokens.append("(")
        openBrackets += 1
    }

    func closeBracket() {
        guard openBrackets > 0, result == nil else { return }
        commitEntry()
        tokens.append(")")
        openBrackets -= 1
    }

    func evaluate() {
        // Pressing `=` again keeps the result.
        guard result == nil else { return }
        commitEntry()
        if let last = tokens.last, Self.isOperator(last) {
            // Like the iOS calculator, `8 - =` uses the value on screen: `8 - 8`.
            tokens.append(operationResult)
        }
        guard !tokens.isEmpty else { return }

        let text = Self.text(for: tokens)
        do {
            let value = try MathExpression(text, transformation: MathTransformation.numericValueOrZero.function).evaluate()
            result = value
            operationResult = Formatter.mathExpression.string(from: NSNumber(value: value)) ?? ""
            expression = text + " ="
        } catch {
            errorMessage = error.message
            expression = text
        }
    }
}

// MARK: - Helpers

private extension CalculatorViewModel {
    func commitEntry() {
        if let entry {
            tokens.append(entry)
            self.entry = nil
        }
    }

    func startNewCalculationIfShowingResult() {
        if result != nil {
            tokens = []
            result = nil
            openBrackets = 0
        }
    }

    func updateDisplay() {
        guard errorMessage == nil else { return }
        if result == nil {
            expression = Self.text(for: tokens)
        }
        clearButtonTitle = entry == nil ? "AC" : "C"
    }

    /// Joins tokens with spaces, except inside brackets: `2 * (3 + 4)`.
    static func text(for tokens: [String]) -> String {
        var text = ""
        for token in tokens {
            if !text.isEmpty, text.last != "(", token != ")" {
                text += " "
            }
            text += token
        }
        return text
    }

    static func isOperator(_ token: String) -> Bool {
        ["+", "-", "*", "/"].contains(token)
    }

    static func isNumber(_ token: String) -> Bool {
        !isOperator(token) && token != "(" && token != ")"
    }

    /// Writes a result so that `MathExpression` reads it back exactly, whatever the display format.
    static func token(for value: Double) -> String {
        if value.magnitude < 1e15, value.rounded(.towardZero) == value {
            return String(Int64(value))
        }
        return "\(value)"
    }
}
