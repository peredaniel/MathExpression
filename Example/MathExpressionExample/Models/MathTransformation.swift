//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

enum MathTransformation: CaseIterable, Identifiable {
    case numericValueOrZero
    case count
    case factorial

    var id: Self { self }

    var function: @Sendable (String) -> Double {
        switch self {
        case .count:
            return { Double($0.count) }
        case .factorial:
            return {
                guard $0.last == "!", let number = Int($0.dropLast()) else { return .zero }
                return Double(number.factorial())
            }
        case .numericValueOrZero:
            return { Double($0) ?? .zero }
        }
    }

    var name: String {
        switch self {
        case .count: return "String count"
        case .factorial: return "Factorial"
        case .numericValueOrZero: return "Number or zero"
        }
    }

    /// What the transformation does to the parts of an expression that are not numbers.
    var summary: String {
        switch self {
        case .numericValueOrZero:
            "Anything that is not a number counts as 0."
        case .count:
            "Every non-numeric word is replaced by its number of characters, so \"abc\" counts as 3."
        case .factorial:
            "Terms of the form n! are replaced by the factorial of n, which must be a non-negative integer, so \"4!\" counts as 24."
        }
    }
}
