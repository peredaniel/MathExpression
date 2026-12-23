//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct EvaluatorView: View {
    @State private var viewModel = EvaluatorViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Expression to evaluate")
                    .font(.subheadline)
                TextField("Type in a mathematical expression", text: $viewModel.expression)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .submitLabel(.done)
                    .onSubmit(viewModel.evaluateExpression)
                    .overlay(alignment: .trailing) {
                        if !viewModel.expression.isEmpty {
                            Button("Clear expression", systemImage: "xmark.circle.fill") {
                                viewModel.expression = ""
                            }
                            .labelStyle(.iconOnly)
                            .foregroundStyle(.secondary)
                            .padding(.trailing, 6)
                        }
                    }
            }
            Divider()
            VStack(alignment: .leading, spacing: 12) {
                Text("Transformation to apply")
                Picker("Transformation", selection: $viewModel.transformation) {
                    ForEach(MathTransformation.allCases) { transformation in
                        Text(transformation.name)
                    }
                }
                .pickerStyle(.menu)
            }
            Divider()
            if !viewModel.operationResult.isEmpty {
                Text(viewModel.operationResult)
            }
            Button("Evaluate expression!", action: viewModel.evaluateExpression)
                .frame(maxWidth: .infinity)
            Spacer()
        }
        .navigationTitle("Evaluator")
        .navigationBarTitleDisplayMode(.inline)
        .padding()
        .alert("Validation error", isPresented: $viewModel.isShowingError) {
            Button("Ok", role: .cancel) {}
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}

#Preview {
    NavigationStack {
        EvaluatorView()
    }
}
