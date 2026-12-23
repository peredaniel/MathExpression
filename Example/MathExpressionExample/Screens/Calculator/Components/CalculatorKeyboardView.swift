//  Copyright © 2022 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import SwiftUI

struct CalculatorKeyboardView: View {
    let clearButtonTitle: String
    let onKeyTap: (String) -> Void

    private var keys: [String] {
        [
            clearButtonTitle, "(", ")", "/",
            "7", "8", "9", "*",
            "4", "5", "6", "-",
            "1", "2", "3", "+",
            "0", ".", "+/-", "="
        ]
    }

    private let columns = Array(repeating: GridItem(.flexible()), count: 4)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 48) {
            // Indices as identity: the clear key changes title between "AC" and "C" but stays the same key.
            ForEach(keys.indices, id: \.self) { index in
                let key = keys[index]
                Button(key) {
                    onKeyTap(key)
                }
                .font(.title)
            }
        }
    }
}

#Preview {
    CalculatorKeyboardView(clearButtonTitle: "C") { _ in }
        .padding(.horizontal, 16)
}
