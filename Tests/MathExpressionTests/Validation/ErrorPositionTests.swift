//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Foundation
import MathExpression
import Testing

struct ErrorPositionTests {
    typealias Reason = MathExpression.ValidationError.Reason

    /// Each case: the input, the reason, and where the range starts (in characters) and what it covers.
    private static let cases: [(String, Reason, Int, String)] = [
        ("", .emptyExpression, 0, ""),
        (" \t\n", .emptyExpression, 0, " \t\n"),
        ("1 + ( )", .emptyExpression, 4, "( )"),
        ("(1 + 2", .unevenOpeningClosingBracketNumber, 0, "("),
        ("1 + (2 * (3 + 4)", .unevenOpeningClosingBracketNumber, 4, "("),
        ("(1 + 2))", .unevenOpeningClosingBracketNumber, 7, ")"),
        (")1 + 2(", .misplacedBrackets, 0, ")"),
        ("1) + (2", .misplacedBrackets, 1, ")"),
        ("2 + * 3", .invalidConsecutiveOperators("+*"), 2, "+ *"),
        ("2 - - * 3", .invalidConsecutiveOperators("-*"), 4, "- *"),
        ("(/ 2)", .startsWithNonSumOrSubtractionOperator("/"), 1, "/"),
        ("* 2", .startsWithNonSumOrSubtractionOperator("*"), 0, "*"),
        ("1 + (2 -  )", .endsWithOperator("-"), 7, "-"),
        ("10 +  ", .endsWithOperator("+"), 3, "+"),
        ("2(3 + 4)", .missingOperator("2("), 0, "2("),
        ("(1)  (2)", .missingOperator(")("), 2, ")  ("),
        ("(3 + 4) 2", .missingOperator(")2"), 6, ") 2"),
        ("1 + 23  45", .missingOperator("34"), 5, "3  4"),
        // Characters made of several Unicode scalars or UTF-16 units before the problem.
        ("👍🏽 + é + (1", .unevenOpeningClosingBracketNumber, 8, "("),
        ("🇪🇸 * * 2", .invalidConsecutiveOperators("**"), 2, "* *")
    ]

    @Test(arguments: cases)
    func rangeCoversTheProblem(input: String, reason: Reason, offset: Int, text: String) throws {
        let error = try #require(validationError(input))
        #expect(error.reason == reason)
        #expect(input.distance(from: input.startIndex, to: error.range.lowerBound) == offset)
        #expect(String(input[error.range]) == text)
    }

    private static let messages: [(Reason, String)] = [
        (.emptyExpression, "There is nothing to evaluate."),
        (.misplacedBrackets, "A closing bracket comes before its opening bracket."),
        (.unevenOpeningClosingBracketNumber, "A bracket is missing its partner."),
        (.invalidConsecutiveOperators("+*"), "“*” can't follow “+”."),
        (.startsWithNonSumOrSubtractionOperator("/"), "“/” needs a value before it."),
        (.endsWithOperator("-"), "“-” needs a value after it."),
        (.missingOperator("2("), "An operator is missing between “2” and “(”.")
    ]

    @Test(arguments: messages)
    func messageDescribesTheReason(reason: Reason, message: String) {
        let input = "x"
        let error = MathExpression.ValidationError(reason: reason, range: input.startIndex..<input.endIndex)
        #expect(error.message == message)
        #expect(error.errorDescription == message)
        #expect(error.localizedDescription == message)
    }

    /// Printing the error, directly or as `any Error`, shows the reason and the message.
    @Test(arguments: [
        ("2(3 + 4)", #"missingOperator("2("): An operator is missing between “2” and “(”."#),
        ("", "emptyExpression: There is nothing to evaluate."),
        ("2 + * 3", #"invalidConsecutiveOperators("+*"): “*” can't follow “+”."#)
    ])
    func descriptionShowsReasonAndMessage(input: String, description: String) throws {
        let error = try #require(validationError(input))
        let anyError: any Error = error
        #expect("\(error)" == description)
        #expect(String(describing: anyError) == description)
        #expect(String(reflecting: error) == description)
    }
}
