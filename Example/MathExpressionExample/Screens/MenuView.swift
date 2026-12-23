//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct MenuView: View {
    enum Screen: Hashable {
        case calculator
        case evaluator
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("The calculator is a simple calculator, similar to the built-in calculator app in iOS, enabling simple mathematical computations to be performed.")
                    .font(.callout)
                    .padding(.horizontal)
                NavigationLink("Go to Calculator!", value: Screen.calculator)
                    .frame(maxWidth: .infinity)
                Divider()
                    .padding(.horizontal)
                Text("The evaluator enables to compute more complicated expressions, also giving the opportunity to use some pre-built transformations to convert plain String instances to numeric values.")
                    .font(.callout)
                    .padding(.horizontal)
                NavigationLink("Go to Evaluator!", value: Screen.evaluator)
                    .frame(maxWidth: .infinity)
                Spacer()
            }
            .padding(.top, 8)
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
