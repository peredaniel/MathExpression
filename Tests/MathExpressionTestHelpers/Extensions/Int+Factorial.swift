//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

extension Int {
    package func factorial() -> Int {
        guard self > 1 else { return 1 }
        return self * (self - 1).factorial()
    }
}
