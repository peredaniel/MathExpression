//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

struct MathFormula: Sendable {
    enum EvaluationState {
        case isNumeric(Double)
        case startsWithSymbol(AdditiveOperator)
        case containsBracket(MathBrackets)
        case canApplyOperator(MathOperator)
        case canApplyTransformation
    }

    private let string: String
    private let transformation: @Sendable (String) -> Double

    init(
        _ string: String,
        transformation: @escaping @Sendable (String) -> Double = { Double($0) ?? .zero }
    ) throws(MathExpression.ValidationError) {
        self.string = string.trimmingWhiteSpacesAndDoubleMathOperators()
        self.transformation = transformation
        try validate()
    }

    init(
        validString string: String,
        transformation: @escaping @Sendable (String) -> Double
    ) {
        self.string = string.trimmingWhiteSpacesAndDoubleMathOperators()
        self.transformation = transformation
    }
}

// MARK: - Computed properties

extension MathFormula {
    var asDouble: Double? {
        Double(string)
    }

    func evaluationState(validating: Bool = false) -> EvaluationState {
        if let value = asDouble {
            return .isNumeric(value)
        }

        for additiveOperator in AdditiveOperator.allCases {
            if starts(with: additiveOperator) {
                return .startsWithSymbol(additiveOperator)
            }
        }

        for brackets in MathBrackets.allCases {
            if containsBracket(brackets) {
                return .containsBracket(brackets)
            }
        }

        if let firstOperator = getFirstOperator(validating: validating) {
            return .canApplyOperator(firstOperator)
        }

        return .canApplyTransformation
    }

    func getFirstOperator(validating: Bool = false) -> MathOperator? {
        let cases = validating ? MathOperator.validationCases : MathOperator.evaluationCases
        return cases.first { string.contains($0.rawValue) }
    }
}

// MARK: - Functions

extension MathFormula {
    func applyTransformation() -> Double {
        transformation(string)
    }

    func decompose(with mathOperator: MathOperator) -> [MathFormula] {
        var finalString = string
        if let _ = MathOperator.validConsecutiveOperatorsDuringEvaluation.first(where: { string.contains($0.key) }) {
            for (doubleOperator, combinedOperator) in MathOperator.validConsecutiveOperatorsDuringEvaluation {
                finalString = finalString.replacingOccurrences(of: doubleOperator, with: combinedOperator)
            }
        }
        return finalString.split(separator: mathOperator.character).map {
            MathFormula(validString: String($0), transformation: transformation)
        }
    }

    func dropingInitialValue() -> MathFormula {
        MathFormula(
            validString: String(string.dropFirst()),
            transformation: transformation
        )
    }

    func evaluatingExpression(between bracket: MathBrackets) -> MathFormula {
        let stringWithBrackets = (try? getString(between: bracket)) ?? ""

        let value = MathExpression(
            MathFormula(
                validString: String(stringWithBrackets.dropFirst().dropLast()),
                transformation: transformation
            )
        ).evaluate()
        return MathFormula(
            validString: string.replacingOccurrences(of: stringWithBrackets, with: value.avoidScientificNotation()),
            transformation: transformation
        )
    }

    func replaceSubtractionByNegative() -> MathFormula {
        return MathFormula(
            validString: MathOperator.negative.rawValue + String(string.dropFirst()),
            transformation: transformation
        )
    }
}

// MARK: - Private API

private extension MathFormula {
    func containsBracket(_ bracket: MathBrackets) -> Bool {
        string.contains(bracket.opening) || string.contains(bracket.closing)
    }

    func getString(between bracket: MathBrackets) throws(MathExpression.ValidationError) -> String {
        try String(string.map { $0 }.characters(between: bracket))
    }

    func starts(with additiveOperator: AdditiveOperator) -> Bool {
        string.first == additiveOperator.character
    }

    func validate() throws(MathExpression.ValidationError) {
        guard !string.isEmpty else {
            throw MathExpression.ValidationError.emptyExpression
        }

        try string.validateStartingAndEndingCharacters()
        try string.validateNoInvalidConsecutiveOperators()
        try string.validateNoImplicitMultiplication()

        switch evaluationState(validating: true) {
        case .isNumeric:
            break
        case .startsWithSymbol(let symbol):
            switch symbol {
            case .sum:
                _ = try MathFormula(String(string.dropFirst()), transformation: transformation)
            case .subtraction:
                _ = try MathFormula(MathOperator.negative.rawValue + String(string.dropFirst()), transformation: transformation)
            }
        case .containsBracket(let brackets):
            let stringWithBrackets = try getString(between: brackets)
            _ = try MathFormula(
                String(stringWithBrackets.dropFirst().dropLast()),
                transformation: transformation
            )
            _ = try MathFormula(
                string.replacingOccurrences(of: stringWithBrackets, with: "0"),
                transformation: transformation
            )

        case .canApplyOperator(let mathOperator):
            for operand in string.split(separator: mathOperator.character) {
                _ = try MathFormula(String(operand), transformation: transformation)
            }
        case .canApplyTransformation:
            break
        }
    }
}

// MARK: - Helper extensions

private extension String {
    func trimmingWhiteSpacesAndDoubleMathOperators() -> String {
        var finalString = replacingOccurrences(of: " ", with: "")
        for (doubleOperator, combinedOperator) in MathOperator.validConsecutiveOperators {
            finalString = finalString.replacingOccurrences(of: doubleOperator, with: combinedOperator)
        }
        return finalString
    }

    func validateNoInvalidConsecutiveOperators() throws(MathExpression.ValidationError) {
        for consecutiveOperators in MathOperator.invalidConsecutiveOperators {
            if let _ = range(of: consecutiveOperators) {
                throw MathExpression.ValidationError.invalidConsecutiveOperators(consecutiveOperators)
            }
        }
    }

    func validateStartingAndEndingCharacters() throws(MathExpression.ValidationError) {
        guard let first = first, let last = last else { return }
        if MathOperator.multiplicativeOperators.map({ $0.rawValue }).contains(String(first)) {
            throw MathExpression.ValidationError.startsWithNonSumOrSubtractionOperator(String(first))
        }

        if MathOperator.validationCases.map({ $0.rawValue }).contains(String(last)) {
            throw MathExpression.ValidationError.endsWithOperator(String(last))
        }
    }

    // Rejects implicit multiplication such as `2(3+4)`, `(3+4)2` or `(1+2)(3+4)`, where a number sits
    // directly next to a bracket (or two brackets touch) with no operator between them. Such a bracket
    // would be evaluated first and its value string-concatenated with the adjacent digits, producing a
    // silently wrong result.
    //
    // Only a number (or another bracket) adjacent to a bracket is flagged, NOT an arbitrary character:
    // a `transformation` can give meaning to symbols placed next to brackets (for example an
    // exponentiation transformation evaluating `a^(b+c)` or `(a+b)^c`), so `^(` and `)^` must remain
    // valid. The scan is bracket-depth aware and defers to the structural bracket validation on
    // unbalanced input (a stray closing bracket) rather than reporting a misleading missing operator.
    func validateNoImplicitMultiplication() throws(MathExpression.ValidationError) {
        let opening = Character(MathBrackets.parenthesis.opening)
        let closing = Character(MathBrackets.parenthesis.closing)
        func concatenatesWith(_ character: Character, bracket: Character) -> Bool {
            character.isNumber || character == "." || character == bracket
        }

        let characters = Array(self)
        var depth = 0
        for index in characters.indices {
            let character = characters[index]
            if character == opening {
                if index > 0, concatenatesWith(characters[index - 1], bracket: closing) {
                    throw MathExpression.ValidationError.missingOperator(String([characters[index - 1], character]))
                }
                depth += 1
            } else if character == closing {
                depth -= 1
                guard depth >= 0 else { return }
                if index < characters.count - 1, concatenatesWith(characters[index + 1], bracket: opening) {
                    throw MathExpression.ValidationError.missingOperator(String([character, characters[index + 1]]))
                }
            }
        }
    }
}

private extension Array where Element == String.Element {
    func characters(between brackets: MathBrackets) throws(MathExpression.ValidationError) -> [Character] {
        guard let initialIndex = lastIndex(of: Character(brackets.opening)) else {
            throw MathExpression.ValidationError.unevenOpeningClosingBracketNumber
        }

        guard let finalIndex = self[initialIndex..<count].firstIndex(of: Character(brackets.closing)) else {
            throw MathExpression.ValidationError.misplacedBrackets
        }

        return Array(self[initialIndex...finalIndex])
    }
}
