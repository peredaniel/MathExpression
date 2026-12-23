### 2.0.0

* Swift Package Manager is now the only supported dependency manager. Versions up to 1.3.0 remain available on CocoaPods.
* Adopted Swift 6 (`swift-tools-version` 6.0, Swift 6 language mode).
* Minimum platforms are now iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 9.0 and visionOS 1.0. Added watchOS and visionOS support.
* `MathExpression` and `MathExpression.ValidationError` are now `Sendable`.
* `MathExpression.init(_:transformation:)` uses typed throws: it is declared `throws(MathExpression.ValidationError)`, so errors can be handled exhaustively without casting.
* Expressions with implicit multiplication, such as `2(3 + 4)`, `(3 + 4)2` or `(1 + 2)(3 + 4)`, are now rejected. Previously they were silently evaluated by concatenating digits (`2(3 + 4)` returned `27`). Thanks to [@hoangtaiki](https://github.com/hoangtaiki).
* Moved to the standard package layout (`Sources/`, `Tests/`).
* Migrated the unit tests to Swift Testing.
* Replaced the performance tests with a separate `Benchmarks` package built on [Benchmark](https://github.com/ordo-one/benchmark).
* Added GitHub Actions CI.
* Rebuilt the example app with modern SwiftUI (Observation, `NavigationStack`), Swift 6 and iOS 17, in its own Xcode project under `Example/`.

#### Breaking changes

* Removed CocoaPods (`MathExpression.podspec`) and Carthage support (the Xcode project and its shared framework schemes).
* The `transformation` parameter of `MathExpression.init(_:transformation:)` is now `@escaping @Sendable (String) -> Double`. Closure literals passed inline keep working as long as they only capture `Sendable` values (in Swift 5 language mode, violations are warnings rather than errors); transformations stored in a property must be declared `@Sendable`, for example `let transformation: @Sendable (String) -> Double = { ... }`.
* `MathExpression.init(_:transformation:)` now throws `MathExpression.ValidationError` instead of `any Error`. Existing code keeps compiling: `try?`, `try!`, generic `catch` clauses and untyped callers work as before, and `catch let error as MathExpression.ValidationError` only produces an "'as' test is always true" warning (drop the cast to silence it).
* Added the `MathExpression.ValidationError.missingOperator(String)` case. Exhaustive `switch` statements over `ValidationError` need to handle it.
* Raised minimum Swift version to 6.0 and minimum platform versions as listed above.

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
