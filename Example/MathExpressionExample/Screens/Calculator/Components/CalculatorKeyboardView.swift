//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct CalculatorKeyboardView: View {
    let clearButtonTitle: String
    let onKeyTap: (String) -> Void

    private var rows: [[CalculatorKey]] {
        [
            [.clear(clearButtonTitle), .function("("), .function(")"), .operation("/")],
            [.digit("7"), .digit("8"), .digit("9"), .operation("*")],
            [.digit("4"), .digit("5"), .digit("6"), .operation("-")],
            [.digit("1"), .digit("2"), .digit("3"), .operation("+")],
            [.digit("0"), .digit("."), .function("+/-"), .operation("=")]
        ]
    }

    var body: some View {
        Grid(horizontalSpacing: 12, verticalSpacing: 12) {
            // Positions as identity: the clear key changes title between "AC" and "C" but stays the same key.
            ForEach(rows.indices, id: \.self) { row in
                GridRow {
                    ForEach(rows[row].indices, id: \.self) { column in
                        let key = rows[row][column]
                        Button(key.label) {
                            onKeyTap(key.input)
                        }
                        .buttonStyle(CalculatorKeyStyle(role: key.role))
                        .accessibilityLabel(key.accessibilityLabel)
                    }
                }
            }
        }
    }
}

/// A key of the calculator keyboard.
struct CalculatorKey {
    enum Role {
        case digit
        case function
        case operation
    }

    /// The string sent to the view model, using the operators MathExpression understands.
    let input: String
    let role: Role

    static func digit(_ input: String) -> Self { .init(input: input, role: .digit) }
    static func function(_ input: String) -> Self { .init(input: input, role: .function) }
    static func operation(_ input: String) -> Self { .init(input: input, role: .operation) }
    static func clear(_ title: String) -> Self { .init(input: title, role: .function) }

    /// The symbol shown on the key.
    var label: String {
        switch input {
        case "+/-": "±"
        default: Self.displaySymbols(for: input)
        }
    }

    var accessibilityLabel: String {
        switch input {
        case "AC": "All clear"
        case "C": "Clear"
        case "(": "Open parenthesis"
        case ")": "Close parenthesis"
        case "/": "Divide"
        case "*": "Multiply"
        case "-": "Minus"
        case "+": "Plus"
        case "=": "Equals"
        case ".": "Decimal point"
        case "+/-": "Change sign"
        default: input
        }
    }

    /// Replaces the ASCII operators MathExpression parses with the symbols people expect to read.
    static func displaySymbols(for text: String) -> String {
        text
            .replacingOccurrences(of: "*", with: "×")
            .replacingOccurrences(of: "/", with: "÷")
            .replacingOccurrences(of: "-", with: "−")
    }
}

private struct CalculatorKeyStyle: ButtonStyle {
    let role: CalculatorKey.Role

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.title.weight(role == .operation ? .semibold : .regular))
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .foregroundStyle(foreground)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .aspectRatio(1, contentMode: .fit)
            .background(background, in: .circle)
            .contentShape(.circle)
            .opacity(configuration.isPressed ? 0.6 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }

    private var foreground: Color {
        role == .operation ? .white : .primary
    }

    private var background: Color {
        switch role {
        case .digit: Color(.secondarySystemFill)
        case .function: Color(.systemGray3)
        case .operation: .accentColor
        }
    }
}

#Preview {
    CalculatorKeyboardView(clearButtonTitle: "C") { _ in }
        .padding()
}
