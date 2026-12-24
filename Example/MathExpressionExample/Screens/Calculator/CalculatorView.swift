//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct CalculatorView: View {
    @State private var viewModel = CalculatorViewModel()
    @State private var keyTaps = 0

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 0)
            display
            CalculatorKeyboardView(clearButtonTitle: viewModel.clearButtonTitle) { key in
                keyTaps += 1
                viewModel.keyTapped(key)
            }
        }
        // Keeps the keypad a comfortable size on iPad and in landscape.
        .frame(maxWidth: 480)
        .frame(maxWidth: .infinity)
        .padding()
        .navigationTitle("Calculator")
        .navigationBarTitleDisplayMode(.inline)
        .sensoryFeedback(.selection, trigger: keyTaps)
        .sensoryFeedback(trigger: viewModel.errorMessage) { _, newValue in
            newValue == nil ? nil : .error
        }
    }

    private var display: some View {
        VStack(alignment: .trailing, spacing: 8) {
            Text(CalculatorKey.displaySymbols(for: viewModel.expression))
                .font(.title3)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .truncationMode(.head)
                .accessibilityLabel("Expression: \(viewModel.expression)")
            Text(CalculatorKey.displaySymbols(for: viewModel.operationResult))
                .font(.system(size: 76, weight: .light))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.3)
                .foregroundStyle(viewModel.errorMessage == nil ? .primary : .tertiary)
                .contentTransition(.numericText())
                .textSelection(.enabled)
                .accessibilityLabel("Result: \(viewModel.operationResult)")
            if let errorMessage = viewModel.errorMessage {
                Label(errorMessage, systemImage: "exclamationmark.triangle.fill")
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.trailing)
                    .transition(.opacity)
            }
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .animation(.default, value: viewModel.errorMessage)
        .animation(.snappy, value: viewModel.operationResult)
    }
}

#Preview {
    NavigationStack {
        CalculatorView()
    }
}
