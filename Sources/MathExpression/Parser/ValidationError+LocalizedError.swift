//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

// `LocalizedError` is the only reason the library imports Foundation. Outside Apple platforms, the smaller
// FoundationEssentials provides it.
#if canImport(Darwin)
import Foundation
#elseif canImport(FoundationEssentials)
import FoundationEssentials
#elseif canImport(Foundation)
import Foundation
#endif

#if canImport(Darwin) || canImport(FoundationEssentials) || canImport(Foundation)
extension MathExpression.ValidationError: LocalizedError {
    /// The same text as ``message``, so that `localizedDescription` describes the problem.
    public var errorDescription: String? {
        message
    }
}
#endif
