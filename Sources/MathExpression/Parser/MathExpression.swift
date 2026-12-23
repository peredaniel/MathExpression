//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

/// A validated arithmetic expression that can be evaluated to a `Double`.
///
/// An expression combines operands with `+`, `-`, `*` and `/`, grouped with parentheses. Products and divisions
/// are evaluated before sums and subtractions, and operators of the same precedence are evaluated left to right.
/// Whitespace is ignored.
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
    /// The reasons a string is rejected as an expression.
    public enum ValidationError: Error, Sendable, Equatable {
        /// The expression, or a pair of parentheses, contains nothing.
        case emptyExpression
        /// The expression has both a closing bracket without an opening one before it and an opening bracket
        /// without a closing one after it, as in `)1 + 2(`.
        case misplacedBrackets
        /// The expression has more opening brackets than closing ones, or vice versa, as in `(1 + 2`.
        case unevenOpeningClosingBracketNumber
        /// Two operators appear together in a combination that has no meaning, such as `**` or `+/`. The
        /// associated value is the offending pair.
        case invalidConsecutiveOperators(String)
        /// The expression, or a parenthesized part of it, starts with `*` or `/`. The associated value is the
        /// operator.
        case startsWithNonSumOrSubtractionOperator(String)
        /// The expression, or a parenthesized part of it, ends with an operator. The associated value is the
        /// operator.
        case endsWithOperator(String)
        /// A number touches a bracket, or two brackets touch, with no operator between them, as in `2(3 + 4)`.
        /// Implicit multiplication is not supported. The associated value is the offending pair of characters.
        case missingOperator(String)
    }

    private let program: Program
    private let transformation: @Sendable (String) -> Double

    /// Parses and validates an expression.
    ///
    /// - Parameters:
    ///   - string: The expression to parse.
    ///   - transformation: Turns each operand that is not a decimal number into a number. It receives the
    ///     operand without whitespace; a parenthesized part next to it, as in `2^(1 + 2)`, is replaced by its
    ///     value (`2^3`). The default converts the operand with `Double(_:)` and falls back to zero.
    /// - Throws: A ``ValidationError`` describing why `string` is not a valid expression.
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
