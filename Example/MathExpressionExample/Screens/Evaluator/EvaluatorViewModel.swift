//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpression
import Observation

@MainActor
@Observable
final class EvaluatorViewModel {
    var expression: String = "" {
        didSet { operationResult = "" }
    }
    var transformation: MathTransformation = .numericValueOrZero

    private(set) var operationResult: String = ""
    private(set) var errorMessage: String?

    var isShowingError: Bool {
        get { errorMessage != nil }
        set { if !newValue { errorMessage = nil } }
    }

    func evaluateExpression() {
        do {
            let mathExpression = try MathExpression(expression, transformation: transformation.function)
            let result = Formatter.mathExpression.string(from: NSNumber(value: mathExpression.evaluate())) ?? ""
            operationResult = "The evaluation result is: \(result)"
        } catch {
            errorMessage = error.validationMessage
        }
    }
}
