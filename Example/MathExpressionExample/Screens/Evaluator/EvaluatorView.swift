//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct EvaluatorView: View {
    @State private var viewModel = EvaluatorViewModel()

    var body: some View {
        Form {
            Section("Expression") {
                TextField("(1 + 2) * 3", text: $viewModel.expression)
                    .font(.body.monospaced())
                    .keyboardType(.numbersAndPunctuation)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .submitLabel(.done)
                    .overlay(alignment: .trailing) {
                        if !viewModel.expression.isEmpty {
                            Button("Clear expression", systemImage: "xmark.circle.fill") {
                                viewModel.expression = ""
                            }
                            .labelStyle(.iconOnly)
                            .foregroundStyle(.secondary)
                            .buttonStyle(.borderless)
                        }
                    }
            }

            Section {
                Picker("Transformation", selection: $viewModel.transformation) {
                    ForEach(MathTransformation.allCases) { transformation in
                        Text(transformation.name)
                    }
                }
            } footer: {
                Text(viewModel.transformation.summary)
            }

            Section("Result") {
                result
            }

            Section {
                ForEach(ExampleExpression.all) { example in
                    Button {
                        viewModel.apply(example)
                    } label: {
                        LabeledContent {
                            Text(example.transformation.name)
                        } label: {
                            Text(example.expression)
                                .font(.body.monospaced())
                        }
                    }
                }
            } header: {
                Text("Examples")
            } footer: {
                Text("Tap an example to evaluate it. The last two show validation errors.")
            }
        }
        .navigationTitle("Evaluator")
        .navigationBarTitleDisplayMode(.inline)
        .animation(.default, value: viewModel.outcome)
    }

    @ViewBuilder
    private var result: some View {
        switch viewModel.outcome {
        case .none:
            Text("Type an expression to see its value.")
                .foregroundStyle(.secondary)
        case .result(let value):
            Text(value)
                .font(.largeTitle.monospacedDigit())
                .lineLimit(1)
                .minimumScaleFactor(0.4)
                .textSelection(.enabled)
                .contentTransition(.numericText())
                .accessibilityLabel("Result: \(value)")
        case .invalid(let message, let expression):
            VStack(alignment: .leading, spacing: 8) {
                Text(expression)
                    .font(.body.monospaced())
                    .accessibilityHidden(true)
                Label(message, systemImage: "exclamationmark.triangle.fill")
                    .foregroundStyle(.red)
            }
        }
    }
}

#Preview {
    NavigationStack {
        EvaluatorView()
    }
}
