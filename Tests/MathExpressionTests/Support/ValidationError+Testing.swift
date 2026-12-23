//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import MathExpression

/// The error `MathExpression(input)` throws, or `nil` if the input is valid.
func validationError(
    _ input: String,
    transformation: @escaping @Sendable (String) -> Double = { Double($0) ?? .zero }
) -> MathExpression.ValidationError? {
    do {
        _ = try MathExpression(input, transformation: transformation)
        return nil
    } catch {
        return error
    }
}
