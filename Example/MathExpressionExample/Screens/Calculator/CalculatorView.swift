//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct CalculatorView: View {
    @State private var viewModel = CalculatorViewModel()

    var body: some View {
        VStack(alignment: .trailing, spacing: 16) {
            Text(viewModel.expression)
                .font(.headline)
                .padding(.top, 24)
            Text(viewModel.operationResult)
                .font(.largeTitle)
                .contentTransition(.numericText())
            Spacer()
            CalculatorKeyboardView(clearButtonTitle: viewModel.clearButtonTitle) { key in
                viewModel.keyTapped(key)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 24)
        .navigationTitle("Calculator")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Validation error", isPresented: $viewModel.isShowingError) {
            Button("Ok", role: .cancel) {}
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}

#Preview {
    NavigationStack {
        CalculatorView()
    }
}
