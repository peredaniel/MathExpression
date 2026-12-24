//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpression
import Observation
import SwiftUI

@MainActor
@Observable
final class EvaluatorViewModel {
    enum Outcome: Equatable {
        /// Nothing typed yet.
        case none
        case result(String)
        /// The error message, and the expression with the part that causes it highlighted.
        case invalid(message: String, expression: AttributedString)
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
            outcome = .invalid(message: error.message, expression: highlighting(error.range, in: expression))
        }
    }

    private func highlighting(_ range: Range<String.Index>, in expression: String) -> AttributedString {
        var problem = AttributedString(expression[range])
        problem.foregroundColor = .red
        problem.backgroundColor = .red.opacity(0.15)
        problem.inlinePresentationIntent = .stronglyEmphasized
        return AttributedString(expression[..<range.lowerBound]) + problem + AttributedString(expression[range.upperBound...])
    }
}
