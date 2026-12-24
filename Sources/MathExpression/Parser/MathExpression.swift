//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

/// A validated arithmetic expression that can be evaluated to a `Double`.
///
/// An expression combines operands with `+`, `-`, `*` and `/`, grouped with parentheses. Products and divisions
/// are evaluated before sums and subtractions, and operators of the same precedence are evaluated left to right.
/// Whitespace is ignored, except that two numbers separated only by whitespace, such as `1 2`, are an error.
///
/// Operands that are not decimal numbers, such as `x` or `2^3`, are handed to a `transformation`, which turns
/// them into numbers:
///
/// ```swift
/// let expression = try MathExpression("(1 + 2) * 3")
/// expression.evaluate() // 9
///
/// let count = try MathExpression("ab + cde", transformation: { Double($0.count) })
/// count.evaluate() // 5
/// ```
///
/// The expression is parsed and validated once, when it is created; `evaluate()` reuses the parsed form.
public struct MathExpression: Sendable {
    private let program: Program
    private let transformation: @Sendable (String) -> Double

    /// Parses and validates an expression.
    ///
    /// - Parameters:
    ///   - string: The expression to parse.
    ///   - transformation: Turns each operand that is not a decimal number into a number. It receives the
    ///     operand without whitespace; a parenthesized part next to it, as in `2^(1 + 2)`, is replaced by its
    ///     value (`2^3`). The default converts the operand with `Double(_:)` and falls back to zero.
    /// - Throws: A ``ValidationError`` describing why `string` is not a valid expression and where the problem is.
    public init(
        _ string: String,
        transformation: @escaping @Sendable (String) -> Double = { Double($0) ?? .zero }
    ) throws(ValidationError) {
        program = try ExpressionParser.parse(string)
        self.transformation = transformation
    }

    /// Computes the value of the expression.
    ///
    /// Arithmetic follows IEEE 754: dividing by zero gives an infinity, and `0 / 0` gives `nan`.
    public func evaluate() -> Double {
        program.evaluate(transformation)
    }
}
