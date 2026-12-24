//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

extension String {
    package static func random(length: Int) -> String {
        var generator = SystemRandomNumberGenerator()
        return random(length: length, using: &generator)
    }

    package static func random<G: RandomNumberGenerator>(length: Int, using generator: inout G) -> String {
        let letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        return String((0..<length).map { _ in letters.randomElement(using: &generator)! })
    }
}
