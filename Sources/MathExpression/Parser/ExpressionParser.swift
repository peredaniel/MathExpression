//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

/// Compiles a string into a ``Program`` in a single left-to-right pass, validating it along the way.
///
/// Grammar, after whitespace is removed:
///
///     expression := term (("+" | "-") term)*
///     term       := factor (("*" | "/") factor)*
///     factor     := ("+" | "-")* operand
///     operand    := (word | "(" expression ")")+
///
/// A `word` is a run of characters other than operators and brackets. A word that is a decimal literal (`12`,
/// `0.5`, `1e-5`) is a number; any other operand goes to the transformation.
///
/// Instead of recursing into parenthesized parts, the parser keeps one ``Frame`` per open bracket, so the depth
/// of nesting is not limited by the call stack.
struct ExpressionParser {
    typealias ValidationError = MathExpression.ValidationError

    private let characters: [Character]
    private var index = 0
    private var program = Program()
    private var frames = [Frame()]

    private init(_ string: String) {
        characters = Array(string.filter { !$0.isWhitespace })
    }

    static func parse(_ string: String) throws(MathExpression.ValidationError) -> Program {
        var parser = ExpressionParser(string)
        guard !parser.characters.isEmpty else { throw .emptyExpression }
        try parser.validateBrackets()
        try parser.compile()
        return parser.program
    }
}

/// The state of the expression between one pair of brackets, or of the whole expression.
private struct Frame {
    /// The sum or subtraction whose left side has been emitted, waiting for its right side.
    var pendingAdditive: Program.Operation?
    /// The product or division whose left side has been emitted, waiting for its right side.
    var pendingMultiplicative: Program.Operation?
    /// Whether the operand being read has an odd number of `-` signs in front of it.
    var isNegated = false
    /// The parts of the operand being read. Values of parenthesized parts are already on the stack.
    var parts: [Program.TemplatePart] = []
    /// The last character of the operand being read, or `)` if it ends with a parenthesized part.
    var lastCharacter: Character?
}

// MARK: - Validation

private extension ExpressionParser {
    /// Checks that every bracket has a partner before parsing, so the parser can rely on it.
    func validateBrackets() throws(ValidationError) {
        var depth = 0
        var hasUnmatchedClosing = false
        for character in characters {
            if character == "(" {
                depth += 1
            } else if character == ")" {
                if depth == 0 {
                    hasUnmatchedClosing = true
                } else {
                    depth -= 1
                }
            }
        }

        if hasUnmatchedClosing, depth > 0 {
            throw .misplacedBrackets
        }
        if hasUnmatchedClosing || depth > 0 {
            throw .unevenOpeningClosingBracketNumber
        }
    }
}

// MARK: - Parsing

private extension ExpressionParser {
    var current: Character? {
        index < characters.count ? characters[index] : nil
    }

    mutating func compile() throws(ValidationError) {
        try startFactor(after: nil)
        while let next = current {
            switch next {
            case "(":
                try validateNoImplicitMultiplication(before: next)
                index += 1
                frames.append(Frame())
                try startFactor(after: nil)
            case ")":
                index += 1
                closeFrame()
                frames[frames.count - 1].parts.append(.value)
                frames[frames.count - 1].lastCharacter = ")"
            case "+", "-":
                index += 1
                finishFactor()
                emitPendingAdditive()
                frames[frames.count - 1].pendingAdditive = next == "+" ? .add : .subtract
                try startFactor(after: next)
            case "*", "/":
                index += 1
                finishFactor()
                frames[frames.count - 1].pendingMultiplicative = next == "*" ? .multiply : .divide
                try startFactor(after: next)
            default:
                let word = scanWord()
                if let first = word.first {
                    try validateNoImplicitMultiplication(before: first)
                }
                frames[frames.count - 1].parts.append(.text(word))
                frames[frames.count - 1].lastCharacter = word.last
            }
        }
        closeFrame() // `validateBrackets()` guarantees that only the outermost frame is left.
    }

    /// Reads the signs in front of an operand and checks that an operand follows. `previousOperator` is the
    /// operator just consumed, or `nil` at the start of an expression or a parenthesized part.
    mutating func startFactor(after previousOperator: Character?) throws(ValidationError) {
        var lastOperator = previousOperator
        var isNegated = false
        while let sign = current, sign == "+" || sign == "-" {
            if sign == "-" { isNegated.toggle() }
            lastOperator = sign
            index += 1
        }

        guard let next = current, next != ")" else {
            if let lastOperator { throw .endsWithOperator(String(lastOperator)) }
            throw .emptyExpression
        }
        if next == "*" || next == "/" {
            if let lastOperator { throw .invalidConsecutiveOperators(String([lastOperator, next])) }
            throw .startsWithNonSumOrSubtractionOperator(String(next))
        }

        frames[frames.count - 1].isNegated = isNegated
        frames[frames.count - 1].parts = []
        frames[frames.count - 1].lastCharacter = nil
    }

    /// Emits the operand just read, its sign and the product or division waiting for it.
    mutating func finishFactor() {
        var frame = frames[frames.count - 1]
        switch frame.parts.count {
        case 1:
            switch frame.parts[0] {
            case .value:
                break // The parenthesized part's value is already on the stack.
            case .text(let word):
                if Self.isDecimalLiteral(word), let value = Double(word) {
                    program.instructions.append(.number(value))
                } else {
                    program.instructions.append(.transform(frame.parts))
                }
            }
        default:
            program.instructions.append(.transform(frame.parts))
        }

        if frame.isNegated {
            program.instructions.append(.negate)
        }
        if let operation = frame.pendingMultiplicative {
            program.instructions.append(.apply(operation))
            frame.pendingMultiplicative = nil
        }
        frames[frames.count - 1] = frame
    }

    mutating func emitPendingAdditive() {
        if let operation = frames[frames.count - 1].pendingAdditive {
            program.instructions.append(.apply(operation))
            frames[frames.count - 1].pendingAdditive = nil
        }
    }

    /// Emits what is left of the innermost frame and leaves its value on the stack.
    mutating func closeFrame() {
        finishFactor()
        emitPendingAdditive()
        if frames.count > 1 {
            frames.removeLast()
        }
    }

    /// Rejects `2(`, `.(`, `)(` and `)2`, where a bracket would otherwise multiply implicitly. Other text is
    /// allowed next to a bracket, because a transformation may give it a meaning, as in `2^(1 + 2)`.
    func validateNoImplicitMultiplication(before next: Character) throws(ValidationError) {
        guard let previous = frames[frames.count - 1].lastCharacter else { return }
        if next == "(", previous == ")" || Self.touchesBracket(previous) {
            throw .missingOperator(String([previous, next]))
        }
        if previous == ")", Self.touchesBracket(next) {
            throw .missingOperator(String([previous, next]))
        }
    }

    /// Reads characters up to the next operator or bracket. A sign right after the exponent marker of a
    /// number, as in `1e-5`, is part of the number rather than an operator.
    mutating func scanWord() -> String {
        let start = index
        while let next = current, next != "(", next != ")" {
            if next == "*" || next == "/" { break }
            if next == "+" || next == "-" {
                let followedByDigit = index + 1 < characters.count && characters[index + 1].isASCIIDigit
                guard followedByDigit, Self.isMantissaWithExponentMarker(characters[start..<index]) else { break }
            }
            index += 1
        }
        return String(characters[start..<index])
    }
}

// MARK: - Character classes

private extension ExpressionParser {
    static func isOperator(_ character: Character) -> Bool {
        character == "+" || character == "-" || character == "*" || character == "/"
    }

    /// Whether the character would be read as part of a number if it were placed next to a bracket.
    static func touchesBracket(_ character: Character) -> Bool {
        character.isNumber || character == "."
    }

    /// `12`, `0.5`, `.5`, `5.`, optionally followed by an exponent: `1e5`, `2.5E-3`.
    static func isDecimalLiteral(_ word: String) -> Bool {
        let characters = Array(word)
        guard let marker = characters.firstIndex(where: { $0 == "e" || $0 == "E" }) else {
            return isMantissa(characters[...])
        }
        var exponent = characters[(marker + 1)...]
        if let sign = exponent.first, sign == "+" || sign == "-" {
            exponent = exponent.dropFirst()
        }
        return isMantissa(characters[..<marker]) && !exponent.isEmpty && exponent.allSatisfy(\.isASCIIDigit)
    }

    static func isMantissaWithExponentMarker(_ characters: ArraySlice<Character>) -> Bool {
        guard let last = characters.last, last == "e" || last == "E" else { return false }
        return isMantissa(characters.dropLast())
    }

    static func isMantissa(_ characters: ArraySlice<Character>) -> Bool {
        var digits = 0
        var points = 0
        for character in characters {
            if character.isASCIIDigit {
                digits += 1
            } else if character == "." {
                points += 1
            } else {
                return false
            }
        }
        return digits > 0 && points <= 1
    }
}

private extension Character {
    var isASCIIDigit: Bool {
        isASCII && isNumber
    }
}
