//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct MenuView: View {
    enum Screen: Hashable, CaseIterable {
        case calculator
        case evaluator

        var title: String {
            switch self {
            case .calculator: "Calculator"
            case .evaluator: "Evaluator"
            }
        }

        var summary: String {
            switch self {
            case .calculator:
                "A simple calculator, similar to the built-in Calculator app, for everyday computations."
            case .evaluator:
                "Evaluate any expression as you type, optionally using a transformation to turn words into numbers."
            }
        }

        var systemImage: String {
            switch self {
            case .calculator: "plus.forwardslash.minus"
            case .evaluator: "function"
            }
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(Screen.allCases, id: \.self) { screen in
                        NavigationLink(value: screen) {
                            VStack(alignment: .leading, spacing: 4) {
                                Label(screen.title, systemImage: screen.systemImage)
                                    .font(.headline)
                                Text(screen.summary)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                } footer: {
                    Text("Both screens are built on MathExpression, which parses and evaluates arithmetic expressions given as text.")
                }
            }
            .navigationTitle("Example App")
            .navigationDestination(for: Screen.self) { screen in
                switch screen {
                case .calculator: CalculatorView()
                case .evaluator: EvaluatorView()
                }
            }
        }
    }
}

#Preview {
    MenuView()
}
