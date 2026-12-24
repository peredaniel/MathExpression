//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import MathExpressionTestHelpers

/// A randomly generated expression, used as the reference for property-based tests.
///
/// The tree knows its own value, computed directly with `Double` arithmetic, so it does not depend on any parser.
/// ``render(using:)`` writes it as a string with only the brackets that precedence and left associativity
/// require, plus random redundant brackets, signs and whitespace.
indirect enum ExpressionTree {
    case number(String)
    case variable(String)
    /// An operand with a run of signs in front of it, such as `-+-`.
    case signed(String, ExpressionTree)
    case binary(Operator, ExpressionTree, ExpressionTree)
    case parenthesized(ExpressionTree)

    enum Operator: String, CaseIterable {
        case add = "+", subtract = "-", multiply = "*", divide = "/"

        var precedence: Int {
            switch self {
            case .add, .subtract: 1
            case .multiply, .divide: 2
            }
        }
    }

    static let variables: [String: Double] = [
        "x": 2, "y": -3.5, "rate": 0.07, "n_1": 12, "big": 1e300, "tiny": .leastNonzeroMagnitude, "zero": 0
    ]

    /// Returns the value of an operand the way the tests' transformation does.
    static func transform(_ operand: String) -> Double {
        variables[operand] ?? .nan
    }
}

// MARK: - Value

extension ExpressionTree {
    var value: Double {
        switch self {
        case .number(let literal):
            return Double(literal)!
        case .variable(let name):
            return Self.transform(name)
        case .signed(let signs, let operand):
            let isNegated = signs.filter { $0 == "-" }.count.isMultiple(of: 2) == false
            return isNegated ? -operand.value : operand.value
        case .binary(let operation, let left, let right):
            switch operation {
            case .add: return left.value + right.value
            case .subtract: return left.value - right.value
            case .multiply: return left.value * right.value
            case .divide: return left.value / right.value
            }
        case .parenthesized(let inner):
            return inner.value
        }
    }
}

// MARK: - Rendering

extension ExpressionTree {
    /// The precedence of the node as an operand: binary nodes have their operator's, anything else binds tighter
    /// than any operator.
    private var precedence: Int {
        if case .binary(let operation, _, _) = self { return operation.precedence }
        return 3
    }

    func render<G: RandomNumberGenerator>(using generator: inout G) -> String {
        var tokens: [String] = []
        appendTokens(to: &tokens, using: &generator)
        var result = ""
        for token in tokens {
            result += Self.whitespace(using: &generator) + token
        }
        return result + Self.whitespace(using: &generator)
    }

    private func appendTokens<G: RandomNumberGenerator>(to tokens: inout [String], using generator: inout G) {
        switch self {
        case .number(let literal):
            tokens.append(literal)
        case .variable(let name):
            tokens.append(name)
        case .signed(let signs, let operand):
            tokens.append(contentsOf: signs.map(String.init))
            operand.appendTokens(to: &tokens, wrapped: operand.precedence < 3, using: &generator)
        case .binary(let operation, let left, let right):
            left.appendTokens(to: &tokens, wrapped: left.precedence < operation.precedence, using: &generator)
            tokens.append(operation.rawValue)
            right.appendTokens(to: &tokens, wrapped: right.precedence <= operation.precedence, using: &generator)
        case .parenthesized(let inner):
            inner.appendTokens(to: &tokens, wrapped: true, using: &generator)
        }
    }

    private func appendTokens<G: RandomNumberGenerator>(
        to tokens: inout [String],
        wrapped: Bool,
        using generator: inout G
    ) {
        if wrapped { tokens.append("(") }
        appendTokens(to: &tokens, using: &generator)
        if wrapped { tokens.append(")") }
    }

    private static func whitespace<G: RandomNumberGenerator>(using generator: inout G) -> String {
        switch UInt8.random(in: 0..<20, using: &generator) {
        case 0..<10: ""
        case 10..<17: " "
        case 17: "  "
        case 18: "\t"
        default: "\n"
        }
    }
}

// MARK: - Generation

extension ExpressionTree {
    static func random<G: RandomNumberGenerator>(depth: Int, using generator: inout G) -> ExpressionTree {
        let roll = UInt8.random(in: 0..<10, using: &generator)
        if depth == 0 || roll < 3 {
            return randomAtom(using: &generator)
        }
        switch roll {
        case 3:
            return .signed(randomSigns(using: &generator), random(depth: depth - 1, using: &generator))
        case 4:
            return .parenthesized(random(depth: depth - 1, using: &generator))
        default:
            return .binary(
                Operator.allCases.randomElement(using: &generator)!,
                random(depth: depth - 1, using: &generator),
                random(depth: depth - 1, using: &generator)
            )
        }
    }

    private static func randomAtom<G: RandomNumberGenerator>(using generator: inout G) -> ExpressionTree {
        if UInt8.random(in: 0..<5, using: &generator) == 0 {
            return .variable(variables.keys.sorted().randomElement(using: &generator)!)
        }
        let integer = String(Int.random(in: 0...999, using: &generator))
        let fraction = String(Int.random(in: 0...999, using: &generator))
        let exponent = String(Int.random(in: 0...30, using: &generator))
        let literal: String = switch UInt8.random(in: 0..<10, using: &generator) {
        case 0..<4: integer
        case 4..<6: "\(integer).\(fraction)"
        case 6: ".\(fraction)"
        case 7: "\(integer)."
        case 8: "\(integer).\(fraction)e-\(exponent)"
        default: "\(integer)\(Bool.random(using: &generator) ? "E+" : "e")\(exponent)"
        }
        return .number(literal)
    }

    private static func randomSigns<G: RandomNumberGenerator>(using generator: inout G) -> String {
        String((0..<Int.random(in: 1...3, using: &generator)).map { _ in Bool.random(using: &generator) ? "-" : "+" })
    }
}
