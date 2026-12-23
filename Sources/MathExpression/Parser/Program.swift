//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

/// The parsed form of an expression: instructions in postfix order (`(1 + 2) * 3` becomes `1 2 + 3 *`), run on a
/// stack of values.
///
/// Running a flat list in a loop means neither evaluation nor deallocation recurses, however long or deeply
/// nested the expression is.
struct Program: Sendable {
    enum Instruction: Sendable {
        /// Pushes a decimal number literal.
        case number(Double)
        /// Negates the top value.
        case negate
        /// Pops the right operand and combines it into the new top value.
        case apply(Operation)
        /// Pops one value per `.value` part, builds the operand text and pushes the transformation's result.
        case transform([TemplatePart])
    }

    enum Operation: Sendable {
        case add, subtract, multiply, divide
    }

    enum TemplatePart: Sendable {
        case text(String)
        /// The value of a parenthesized part, spliced into the text.
        case value

        var isValue: Bool {
            if case .value = self { true } else { false }
        }
    }

    var instructions: [Instruction] = []
}

extension Program {
    func evaluate(_ transformation: (String) -> Double) -> Double {
        var stack: [Double] = []
        for instruction in instructions {
            switch instruction {
            case .number(let value):
                stack.append(value)
            case .negate:
                stack[stack.count - 1].negate()
            case .apply(let operation):
                let right = stack.removeLast()
                let left = stack.count - 1
                switch operation {
                case .add: stack[left] += right
                case .subtract: stack[left] -= right
                case .multiply: stack[left] *= right
                case .divide: stack[left] /= right
                }
            case .transform(let parts):
                var valueIndex = stack.count - parts.count(where: \.isValue)
                let firstValue = valueIndex
                var text = ""
                for part in parts {
                    switch part {
                    case .text(let fragment):
                        text += fragment
                    case .value:
                        text += Self.spliceable(stack[valueIndex])
                        valueIndex += 1
                    }
                }
                stack.removeSubrange(firstValue...)
                stack.append(transformation(text))
            }
        }
        return stack.last ?? .zero
    }

    /// Writes a value so that `Double(_:)` reads it back exactly, independently of the user's locale: whole
    /// numbers without a fractional part (`3`, not `3.0`), anything else in Swift's shortest round-trip form
    /// (`0.1`, `1e-20`, `inf`).
    private static func spliceable(_ value: Double) -> String {
        if value.magnitude < 1e15, value.rounded(.towardZero) == value {
            return String(Int64(value))
        }
        return String(value)
    }
}
