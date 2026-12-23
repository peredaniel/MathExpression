//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpression
import Observation

@MainActor
@Observable
final class EvaluatorViewModel {
    enum Outcome: Equatable {
        /// Nothing typed yet.
        case none
        case result(String)
        case invalid(String)
    }

    var expression: String = "" {
        didSet { evaluate() }
    }
    var transformation: MathTransformation = .numericValueOrZero {
        didSet { evaluate() }
    }

    private(set) var outcome: Outcome = .none

    func apply(_ example: ExampleExpression) {
        transformation = example.transformation
        expression = example.expression
    }

    private func evaluate() {
        guard !expression.trimmingCharacters(in: .whitespaces).isEmpty else {
            outcome = .none
            return
        }
        do {
            let mathExpression = try MathExpression(expression, transformation: transformation.function)
            outcome = .result(Formatter.mathExpression.string(from: NSNumber(value: mathExpression.evaluate())) ?? "")
        } catch {
            outcome = .invalid(error.validationMessage)
        }
    }
}
