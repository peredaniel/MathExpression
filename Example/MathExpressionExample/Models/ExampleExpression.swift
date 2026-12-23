//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

/// A ready-made expression for the evaluator, showing off one feature of the library.
struct ExampleExpression: Identifiable, Hashable {
    let expression: String
    let transformation: MathTransformation

    var id: String { "\(expression)|\(transformation)" }

    static let all: [ExampleExpression] = [
        .init(expression: "(1 + 2) * 3", transformation: .numericValueOrZero),
        .init(expression: "10 / 4 - 0.5", transformation: .numericValueOrZero),
        .init(expression: "3! + 4! * 2", transformation: .factorial),
        .init(expression: "abc + de * f", transformation: .count),
        .init(expression: "2(3 + 4)", transformation: .numericValueOrZero),
        .init(expression: "(1 + 2", transformation: .numericValueOrZero)
    ]
}
