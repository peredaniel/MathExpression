//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

extension MathExpression {
    /// The error thrown for a string that isn't a valid expression: why, and where.
    ///
    /// Switch over ``reason`` to handle each kind of problem, and use ``range`` to point at it in the input:
    ///
    /// ```swift
    /// let input = "2(3 + 4)"
    /// do {
    ///     _ = try MathExpression(input)
    /// } catch {
    ///     print(error.message)        // An operator is missing between “2” and “(”.
    ///     print(input[error.range])   // 2(
    /// }
    /// ```
    public struct ValidationError: Error, Sendable, Equatable, CustomStringConvertible {
        /// The kinds of problem that make a string invalid.
        ///
        /// New reasons may be added in minor releases, for example when new syntax is supported. Include a `default`
        /// case when you switch over a reason, so your code keeps compiling when that happens.
        public enum Reason: Sendable, Equatable {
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
            /// A number touches a bracket, two brackets touch, or two numbers are separated only by whitespace, with
            /// no operator between them, as in `2(3 + 4)` or `1 2`. Implicit multiplication is not supported. The
            /// associated value is the offending pair of characters, without the whitespace.
            case missingOperator(String)
        }

        /// Why the expression is invalid.
        public let reason: Reason

        /// The part of the input that causes the problem, as indices into the string passed to
        /// ``MathExpression/init(_:transformation:)``.
        ///
        /// | Reason | Range |
        /// |:--|:--|
        /// | ``Reason/emptyExpression`` | The empty pair of parentheses, or the whole input if it's empty or only whitespace. |
        /// | ``Reason/unevenOpeningClosingBracketNumber`` | The first bracket without a partner. |
        /// | ``Reason/misplacedBrackets`` | The first closing bracket without an opening one before it. |
        /// | ``Reason/invalidConsecutiveOperators(_:)`` | Both operators, and any whitespace between them. |
        /// | ``Reason/startsWithNonSumOrSubtractionOperator(_:)`` | The operator. |
        /// | ``Reason/endsWithOperator(_:)`` | The operator. |
        /// | ``Reason/missingOperator(_:)`` | The two characters, and any whitespace between them. |
        public let range: Range<String.Index>

        public init(reason: Reason, range: Range<String.Index>) {
            self.reason = reason
            self.range = range
        }

        /// A description of the problem, in English, that can be shown to users.
        public var message: String {
            switch reason {
            case .emptyExpression:
                return "There is nothing to evaluate."
            case .misplacedBrackets:
                return "A closing bracket comes before its opening bracket."
            case .unevenOpeningClosingBracketNumber:
                return "A bracket is missing its partner."
            case .invalidConsecutiveOperators(let operators):
                let (first, second) = Self.split(operators)
                return "“\(second)” can't follow “\(first)”."
            case .startsWithNonSumOrSubtractionOperator(let symbol):
                return "“\(symbol)” needs a value before it."
            case .endsWithOperator(let symbol):
                return "“\(symbol)” needs a value after it."
            case .missingOperator(let characters):
                let (first, second) = Self.split(characters)
                return "An operator is missing between “\(first)” and “\(second)”."
            }
        }

        /// The reason followed by the message, such as `missingOperator("2("): An operator is missing between
        /// “2” and “(”.`, for logs and debugging.
        public var description: String {
            "\(reason): \(message)"
        }

        private static func split(_ pair: String) -> (String, String) {
            (pair.first.map(String.init) ?? "", pair.dropFirst().first.map(String.init) ?? "")
        }
    }
}
