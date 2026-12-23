### 2.0.0

* Swift Package Manager is now the only supported dependency manager. Versions up to 1.3.0 remain available on CocoaPods.
* Adopted Swift 6 (`swift-tools-version` 6.0, Swift 6 language mode).
* Minimum platforms are now iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 9.0 and visionOS 1.0. Added watchOS and visionOS support.
* `MathExpression` and `MathExpression.ValidationError` are now `Sendable`.
* `MathExpression.init(_:transformation:)` uses typed throws: it is declared `throws(MathExpression.ValidationError)`, so errors can be handled exhaustively without casting.
* Expressions with implicit multiplication, such as `2(3 + 4)`, `(3 + 4)2` or `(1 + 2)(3 + 4)`, are now rejected. Previously they were silently evaluated by concatenating digits (`2(3 + 4)` returned `27`). Thanks to [@hoangtaiki](https://github.com/hoangtaiki).
* Rewrote the parser. Expressions are now read once, from left to right, and compiled into instructions that `evaluate()` runs without parsing the string again. Validation and evaluation are linear in the length of the expression, and neither the length nor the nesting depth is limited by the call stack: on threads with small stacks, 1.x crashed on sums of about 20,000 operands, and in debug builds on about 1,000 levels of nesting. The 500-term stress benchmark runs about 470 times faster, and the median benchmark 13 times faster with 6 times fewer allocations.
* Fixed several expressions that evaluated to wrong results:
  * Signs after `*` or `/`: `2 * +3` returned `5` and `6 / +3` returned `9`.
  * Exponent notation: `1e-5 * 100000` returned `-500000`.
  * Values of parenthesized parts were rounded to 16 decimal places and formatted with the user's locale before being used: `(1 / 3) * 3` returned `0.9999999999999989`, very small values became `0`, `(1 / 0) + 1` returned `1` instead of `inf`, and negative values became `0` in locales that write minus as `−` (U+2212), such as Swedish.
  * Tabs and line breaks were not treated as whitespace: `1\t+ 2` returned `2`.
  * `_` was reserved for internal use, so operands containing it, such as `ab_cd`, were evaluated as negative numbers.
  * Divisions and subtractions are now evaluated strictly from left to right (`a / b / c` as `(a / b) / c`, not `a / (b * c)`), which matches Swift and can change the last digit of a result.
* Errors report where the problem is: `ValidationError.range` is the part of the input that causes it, ready to highlight. `ValidationError` also has a user-facing `message`, conforms to `LocalizedError`, and prints readably, as in `missingOperator("2("): An operator is missing between “2” and “(”.`
* Foundation is only used for the `LocalizedError` conformance. On Linux, the library uses the smaller FoundationEssentials.
* Moved to the standard package layout (`Sources/`, `Tests/`).
* Migrated the unit tests to Swift Testing, and added property-based tests that check thousands of generated expressions against an independently computed value.
* Added DocC documentation, hosted on the Swift Package Index, with doc comments for the whole public API.
* Replaced the performance tests with a separate `Benchmarks` package built on [Benchmark](https://github.com/ordo-one/benchmark).
* Added GitHub Actions CI, including tests on Linux with Swift 6.0 and the latest Swift release.
* Rebuilt the example app with modern SwiftUI (Observation, `NavigationStack`), Swift 6 and iOS 17, in its own Xcode project under `Example/`.

#### Breaking changes

See the [migration guide](Documentation/MIGRATION_GUIDE.md) for how to update your code.

* Removed CocoaPods (`MathExpression.podspec`) and Carthage support (the Xcode project and its shared framework schemes).
* The `transformation` parameter of `MathExpression.init(_:transformation:)` is now `@escaping @Sendable (String) -> Double`. Closure literals passed inline keep working as long as they only capture `Sendable` values (in Swift 5 language mode, violations are warnings rather than errors); transformations stored in a property must be declared `@Sendable`, for example `let transformation: @Sendable (String) -> Double = { ... }`.
* `MathExpression.init(_:transformation:)` now throws `MathExpression.ValidationError` instead of `any Error`. Existing code keeps compiling: `try?`, `try!`, generic `catch` clauses and untyped callers work as before, and `catch let error as MathExpression.ValidationError` only produces an "'as' test is always true" warning (drop the cast to silence it).
* `MathExpression.ValidationError` is now a struct instead of an enum. Its former cases are in `ValidationError.Reason`, unchanged; the error has `reason`, `range` and `message` properties, and is `Equatable`. Switch over `error.reason` instead of `error`: `switch error { case .emptyExpression: ... }` becomes `switch error.reason { case .emptyExpression: ... }`. Code that only uses `try?`, `try!` or a generic `catch` is unaffected.
* Added the `MathExpression.ValidationError.Reason.missingOperator(String)` case. Exhaustive `switch` statements over the reason need to handle it.
* Raised minimum Swift version to 6.0 and minimum platform versions as listed above.
* Two numbers separated only by whitespace, such as `1 2`, now throw `missingOperator` instead of being read as one number (`12`). Whitespace inside names is still dropped: `unit price` reaches the transformation as `unitprice`.
* New `ValidationError.Reason` cases may be added in minor 2.x releases. Include a `default` case when switching over `error.reason`.
* Some invalid expressions throw a different `ValidationError` case:
  * An opening bracket that is never closed, as in `(1 + 2`, now throws `unevenOpeningClosingBracketNumber`, as documented, instead of `misplacedBrackets`.
  * Brackets are validated before anything else. Otherwise, the first problem from the left is reported. For example, `(1 + 2` followed by an invalid operator combination now reports the uneven brackets.
  * The operators in `endsWithOperator` and `invalidConsecutiveOperators` are the ones in the expression. 1.x combined consecutive signs first, so `10 - -` reported `+`.
* The transformation now receives operands that `Double(_:)` would accept but that are not decimal literals, such as `inf`, `nan` or `0x10`. The default transformation still evaluates them as before.
* Values of parenthesized parts spliced into an operand are written in Swift's shortest round-trip form, such as `1e-20` or `0.1`. Whole numbers are still written without a fractional part.

### 1.3.0

* Bumped minimum Xcode version to 13.0+.
* Bumped Swift version to 5.0 in `Package.swift`.
* Bumped target platform minimum version to 12.0+ (iOS and tvOS) and 10.14 (macOS).
* Improved errors thrown when validation fails due to invalid consecutive operators (on some cases the error was thrown but was of different type).
* Improved tests implementation to check for correct error being thrown.
* Removed Travis CI integration due to Open Source projects support being dropped.
* Reimplemented example app using SwiftUI.
* Improved documentation and added step-by-step installation guide.

#### Breaking changes

* `MathExpression.ValidationError.consecutiveMultiplicativeOperators(String)` has been renamed to `MathExpression.ValidationError.invalidConsecutiveOperators(String)`.

### 1.2.0

* Added support for [Swift Package Manager](https://swift.org/package-manager/).
* Added example app.
* Improved documentation.

### 1.1.1

* Fixed issue in operation priority.
* Added further tests.

### 1.1.0

* Added support for tvOS 10 or higher.
* Addes support for macOS 10.10 or higher.
* Improved CI setup.

### 1.0.1

* Improved parentheses validation algorithm (validation between 20% and 80% faster).
* Improved parentheses decomposition algorithm (evaluation between 15% and 85% faster).
* Added stress performance tests.

### 1.0.0

Initial Stable Release - Xcode 10.0+, Swift 4.2+, iOS 10+
