//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

/// A deterministic random number generator (SplitMix64).
///
/// Benchmarks use it so that every run measures exactly the same expressions, which makes runs on different
/// revisions comparable. Unit tests keep using the system generator to cover a wider range of inputs.
package struct SeededRandomNumberGenerator: RandomNumberGenerator {
    private var state: UInt64

    package init(seed: UInt64) {
        state = seed
    }

    package mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
}
