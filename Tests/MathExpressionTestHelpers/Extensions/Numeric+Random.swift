//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

extension Int16 {
    package static func random() -> Int16 {
        var generator = SystemRandomNumberGenerator()
        return random(using: &generator)
    }

    package static func random<G: RandomNumberGenerator>(using generator: inout G) -> Int16 {
        Int16.random(in: Int16.min...Int16.max, using: &generator)
    }

    package static func randomEven(in range: ClosedRange<Int16>) -> Int16 {
        var generator = SystemRandomNumberGenerator()
        return randomEven(in: range, using: &generator)
    }

    package static func randomEven<G: RandomNumberGenerator>(in range: ClosedRange<Int16>, using generator: inout G) -> Int16 {
        let randomValue = random(in: range, using: &generator)
        if randomValue.quotientAndRemainder(dividingBy: 2).remainder == 0 {
            return randomValue
        } else if randomValue > 0 {
            return randomValue - 1
        } else {
            return randomValue + 1
        }
    }

    package static func randomOdd(in range: ClosedRange<Int16>) -> Int16 {
        var generator = SystemRandomNumberGenerator()
        return randomOdd(in: range, using: &generator)
    }

    package static func randomOdd<G: RandomNumberGenerator>(in range: ClosedRange<Int16>, using generator: inout G) -> Int16 {
        let evenNumber = randomEven(in: range, using: &generator)
        return evenNumber > .zero ? evenNumber - 1 : evenNumber + 1
    }

    package static func randomExcludingZero() -> Int16 {
        randomExcluding(.zero)
    }

    package static func randomExcludingZero<G: RandomNumberGenerator>(using generator: inout G) -> Int16 {
        randomExcluding(.zero, using: &generator)
    }

    package static func randomExcluding(_ excluded: Int16) -> Int16 {
        var generator = SystemRandomNumberGenerator()
        return randomExcluding(excluded, using: &generator)
    }

    package static func randomExcluding<G: RandomNumberGenerator>(_ excluded: Int16, using generator: inout G) -> Int16 {
        let randomValue = random(using: &generator)
        return randomValue == excluded ? randomExcluding(excluded, using: &generator) : randomValue
    }
}
