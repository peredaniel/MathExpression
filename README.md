# MathExpression

[![CI](https://github.com/peredaniel/MathExpression/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/peredaniel/MathExpression/actions/workflows/ci.yml)
[![Coverage Status](https://coveralls.io/repos/github/peredaniel/MathExpression/badge.svg?branch=master)](https://coveralls.io/github/peredaniel/MathExpression?branch=master)
[![Swift Package Manager compatible](https://img.shields.io/badge/SPM-compatible-4BC51D.svg?style=flat)](https://swift.org/package-manager/)
[![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20macOS%20%7C%20tvOS%20%7C%20watchOS%20%7C%20visionOS-lightgrey.svg?style=flat)](#requirements)
[![Language: Swift 6](https://img.shields.io/badge/Swift-6-orange.svg)](https://swift.org/)
[![License](https://img.shields.io/github/license/peredaniel/MathExpression)](https://github.com/peredaniel/MathExpression/blob/master/LICENSE)

MathExpression is a Swift library that provides an API to parse and evaluate arithmetic mathematical expressions given by a `String` instance. It is compatible with iOS, macOS, tvOS, watchOS and visionOS.

Furthermore, the initializer admits an additional optional parameter called `transformation`, which is a block taking a `String` instance and returning a `Double`. This provides a great deal of flexibility when creating custom expression, since we can pass in non-numerical strings that can be evaluated using the transformation.

## Documentation

The API reference and guides on expression syntax, validation and transformations are on the [Swift Package Index](https://swiftpackageindex.com/peredaniel/MathExpression/documentation/mathexpression). They're built from the DocC catalog in [`Sources/MathExpression/MathExpression.docc`](Sources/MathExpression/MathExpression.docc). To browse them locally, choose **Product › Build Documentation** in Xcode.

## Migrating from 1.x

Version 2.0 has breaking changes. Most apps only need a few mechanical edits:
* **Install with Swift Package Manager**, on Xcode 16 or later. CocoaPods and Carthage are no longer supported.
* **`ValidationError` is a struct**: switch over `error.reason` instead of `error`. Its cases are unchanged, plus the new `missingOperator`.
* **Stored transformations must be `@Sendable`.**
* **Some results change**, because the new parser fixes expressions that 1.x evaluated wrongly, such as `2 * +3`.

The [migration guide](Documentation/MIGRATION_GUIDE.md) covers every change, with before-and-after code.

## Requirements

| Version         | Requirements                                                                                  |
|:----------------|:----------------------------------------------------------------------------------------------|
| 2.0.0 or higher | Swift 6.0+ (Xcode 16+)<br>iOS 15.0+, macOS 12.0+, tvOS 15.0+, watchOS 9.0+, visionOS 1.0+     |
| 1.3.0           | Xcode 13.0+<br>Swift 5.0+<br>iOS 12.0+, tvOS 12.0+, macOS 10.14+                              |
| 1.1.0 - 1.2.0   | Xcode 10.0+<br>Swift 4.2+<br>iOS 10.0+, tvOS 10.0+, macOS 10.10+                              |
| 1.0.0 and 1.0.1 | Xcode 10.0+<br>Swift 4.2+<br>iOS 10.0+                                                        |

Starting on version 2.0.0 the minimum platform versions are the lowest ones supported by current Xcode releases: the library itself only relies on the Swift standard library, and on Foundation for `LocalizedError`. Version 2.0.0 also drops CocoaPods and Carthage support: Swift Package Manager is the only supported dependency manager. Versions up to 1.3.0 remain available on CocoaPods trunk.

## Installation

### Using Swift Package Manager

To install using Swift Package Manager, add this to the `dependencies` section in your `Package.swift` file:

```swift
.package(url: "https://github.com/peredaniel/MathExpression.git", from: "2.0.0"),
```

and add `"MathExpression"` to the dependencies of your target. In Xcode, use **File > Add Package Dependencies...** and enter the repository URL.

### Manual installation

We encourage using Swift Package Manager, but in case you can't you may install the library manually as follows:

1. Clone or download this repository.
2. Drag the folder `Sources/MathExpression` into your project.

### Detailed instructions

Still having problems with the installation? Take a look at our [step-by-step installation guide](Documentation/INSTALLATION_GUIDE.md)!

## Getting started

After installing the library by any means of the above described, you can import the module by adding the following line in the "header" of any of your swift files:
```swift
import MathExpression
```

Then, you may initialize an instance of `MathExpression` (let's say, with the expression `(3 + 4) * 9`) at any point using the following code:
```swift
let expression = try MathExpression("(3 + 4) * 9")
```

Then, you may use the following code to obtain the computed value of the expression:
```swift
let value = expression.evaluate() // 63.0
```

### Built-in operators

There are several operators that are already built-in in the library, and therefore they are considered **reserved characters** when creating a new instance of a `MathExpression`. The list of operators already implemented is the following:
* **Sum**, with reserved character `+`.
* **Subtraction**, with reserved character `-`.
* **Product**, with reserved character `*`.
* **Division**, with reserved character `/`.

We refer to these as *operators*, and we distinguish between *additive operators* (sum and subtraction) and *multiplicative operators* (product and division). Additive operators can also be used as signs in front of any operand: `-3`, `2 * -3`, `6 / +3` and `-(1 + 2)` are all valid.

In addition, opening `(` and closing `)` parentheses are also reserved characters.

Numbers are written as decimal literals: `12`, `0.5`, `.5`, and exponent notation such as `1e5` or `2.5E-3`. Whitespace (spaces, tabs and line breaks) is ignored, with one exception: two numbers separated only by whitespace, such as `1 2`, are an error, since an operator is almost certainly missing. Whitespace inside a name is dropped: `unit price` reaches the transformation as `unitprice`. Anything else, such as `x`, `inf` or `2^3`, is an operand for the [transformation](#transformations).

### Validation process

You may have noticed that the `MathExpression` initializer may throw an error. Indeed, the initializer runs a validation process through the given String instance to ensure that it is computable, and throws an error if the validation fails.

The initializer uses typed throws: it is declared `throws(MathExpression.ValidationError)`, so the error you catch is already a `ValidationError`, without casting. It tells you:
* **Why** the expression is invalid: `reason`, an enum you can switch over exhaustively.
* **Where**: `range`, the part of the input that causes the problem, as `String.Index`es into the string you passed in. Use it to highlight the problem, as the example app's evaluator does.
* **A message** for users: `message`, in English. `ValidationError` also conforms to `LocalizedError`, so `localizedDescription` returns the same text. For logs, `print(error)` shows the reason and the message: `missingOperator("2("): An operator is missing between “2” and “(”.`

```swift
let input = "2(3 + 4)"
do {
    let expression = try MathExpression(input)
    print(expression.evaluate())
} catch {
    print(error.message)        // An operator is missing between “2” and “(”.
    print(input[error.range])   // 2(

    switch error.reason {
    case .missingOperator(let characters):
        print("Missing an operator in \(characters)")
    default:
        print("Invalid expression")
    }
}
```

New reasons may be added in minor releases, for example when new syntax is supported. Include a `default` case when you switch over `error.reason`, so your code keeps compiling when that happens.

An expression is considered to be invalid if any of the following conditions is fulfilled. The `range` of the error covers the part shown in parentheses:

* **Empty expression** (`emptyExpression`): The string is empty or only contains whitespace, or a pair of parentheses contains nothing (the empty parentheses, or the whole input). For example, `""` or `1 + ()`.
* **Uneven number of opening/closing brackets** (`unevenOpeningClosingBracketNumber`): There are more opening brackets than closing ones, or vice versa (the first bracket without a partner). For example, `(a + b` or `(a + b))`.
* **Misplaced brackets** (`misplacedBrackets`): There is both a closing bracket without an opening one before it and an opening bracket without a closing one after it (the first closing bracket without a partner). For example, `) x + (y * 3`.
* **Consecutive operators** (`invalidConsecutiveOperators`): Combinations of operators that simply don't make sense (both operators): `* *`, `* /`, `/ *`, `/ /`, `+ *`, `+ /`, `- *` and `- /`. Any other combination is valid, because the second operator is a sign: `+ +`, `+ -`, `- +`, `- -`, `* +`, `* -`, `/ +` and `/ -`.
* **Starts with non-additive operator** (`startsWithNonSumOrSubtractionOperator`): The expression, or a parenthesized part of it, starts with `*` or `/` (the operator). For example, `* 2` or `(/ x * y)`.
* **Ends with operator** (`endsWithOperator`): The expression, or a parenthesized part of it, ends with an operator (the operator). For example, `2 +` or `(a + b +)`.
* **Missing operator (implicit multiplication)** (`missingOperator`): A number placed directly next to a bracket, two brackets placed next to each other, or two numbers separated only by whitespace, with no operator in between (the two characters, and any whitespace between them). For example, `2(3 + 4)`, `(3 + 4)2`, `(1 + 2)(3 + 4)` and `1 2` are non-valid expressions: write the multiplication explicitly as `2 * (3 + 4)`, `(3 + 4) * 2` and `(1 + 2) * (3 + 4)` instead.

Brackets are checked first. Otherwise, the expression is read from left to right and the first problem found is reported.

As a general tip, the expression should make sense for a human.

### Operations order

Expressions follow the usual arithmetic rules:

1. Parenthesized parts are evaluated first.
2. Signs apply to the operand right after them, so `-2 * 3` is `(-2) * 3` and `2 * -3` is `2 * (-3)`.
3. Products and divisions are evaluated before sums and subtractions.
4. Operators with the same precedence are evaluated from left to right: `8 / 2 / 2` is `2` and `10 - 3 - 2` is `5`.

Operands that are not numbers are evaluated with the transformation. Arithmetic follows IEEE 754, as with Swift's `Double`: dividing by zero gives an infinity, and `0 / 0` gives `nan`.

### Transformations

Transformations provide a great deal of flexibility in typing in your String instances to evaluate mathematical expressions. In essence, a `transformation` is just a closure of the form
```swift
@Sendable (String) -> Double
```
that is, any function taking a String instance to return a Double value. The closure must be `@Sendable`, since `MathExpression` is `Sendable` and can be shared across concurrency domains. This transformation is passed to the `MathExpression` initializer as an optional parameter. If no transformation is provided, the `MathExpression` will use the following closure:
```swift
{ Double($0) ?? 0.0 }
```

The transformation is called once per operand that is not a decimal number, each time the expression is evaluated. It receives:
* The operand without whitespace and without the signs in front of it: in `-abc * 2`, it receives `abc`.
* Parenthesized parts next to other text replaced by their value: in `2^(1 + 2)`, it receives `2^3`. Values are written so that `Double(_:)` reads them back exactly, whatever the user's locale: `3`, `0.25`, `-2`, `1e-20`.

There are several things to point out here:
* The transformation return value is a non-optional instance of `Double` on purpose: you **must** provide either a non-failing code or a default value.
* Operators take precedence over transformations: an operand ends at the first operator or bracket that is not part of it. In `x^-1`, the operands are `x^` and `1`. See, for instance, the section below on the exponential function.
* Transformations are still closures, so be mindful on preventing retain cycles.
* Although theoretically you could pass a transformation that executes asynchronous code (for instance, fetching a model in a remote database and making computations to obtain a number), we never developed the library with this idea in mind, and hence we can't ensure the expression will be evaluated correctly.

#### Example: the exponential function

Let's consider the following block of code:

```swift
let transformation: @Sendable (String) -> Double = { string in
    let splitString = string.split(separator: "^").map { String($0) }
    guard splitString.count == 2,
        let base = try? MathExpression(splitString.first ?? ""),
        let exponent = try? MathExpression(splitString.last ?? "") else { return 0.0 }
    return pow(base.evaluate(), exponent.evaluate())
}
```

This transformation essentially defines the `^` symbol as the exponential operator, and `ExponentialTransformationTests.swift` shows it in action. Keep in mind that:
* Signs bind more loosely than the transformation: `-2^2` is `-(2^2) = -4`, as in standard mathematical notation. Write `(-2)^2` to get `4`.
* A negative exponent must be parenthesized: `2^(-3)` is `0.125`, while `2^-3` is read as `2^` minus `3`.

### Algorithm performance

The initializer reads the expression once, from left to right, and compiles it into a list of instructions in postfix order. Both validation and evaluation are `O(n)` for an expression of length `n`, not counting the time spent in the transformation. Nothing is recursive, so neither the length nor the nesting depth of an expression is limited by the call stack. Each call to `evaluate()` runs the instructions again, without parsing the string.

Performance is tracked with benchmarks rather than tests: the [`Benchmarks`](Benchmarks) package contains a benchmark for every unit test scenario (except for the `ExponentialTransformationTests`, whose purpose is different), built with [Benchmark](https://github.com/ordo-one/benchmark). Benchmarks live in their own package, so apps depending on MathExpression never resolve the benchmarking dependency. See [`Benchmarks/README.md`](Benchmarks/README.md) for how to run them and compare baselines.

The `Stress` benchmarks catch performance edge cases in both the validation and evaluation algorithms:
* A mathematical expression consisting of 500 concatenated parentheses pairs with a single value at the center.
* A mathematical expression involving a concatenation of 501 expressions of the type `(a + b * c)`, where `c` is another expression of the type `(a + b * c)`, and so on. Taking 3 expressions, the final result would be `(a + b * (c + d * (e + f * (g + h))))`.
* A randomly generated mathematical expression constructed combining 500 random expressions from a pre-selected subset of the `Formulae` enum.

## Example app

This repository includes an iOS example app (SwiftUI, iOS 17+) with a couple of use cases for this library. Open `Example/MathExpressionExample.xcodeproj` to run it: it uses the package from this repository directly.

### Calculator

The first (and more obvious) use case for this library is a calculator app, similar to the iOS or macOS calculator app in non-scientific display. The input is restricted to the operations already built-in in the framework (namely sum, subtraction, product and division), with the option to add parentheses and change the sign of the input. Additionally, the calculator displays the complete operation on top of the current input whenever a new operation or the `=` button is tapped, and shows validation errors right below the result. It behaves like the iOS calculator: an operator after `=` continues from the result, a second operator replaces the first, and a number or bracket right after `)` multiplies, as in `(2)3`.

### Evaluator

The second (obvious) use case for this library is to evaluate an expression given by a `String`. The `Evaluator` enables us to do so. The expression is evaluated as you type, and validation errors are shown inline. A picker selects the `transformation` to use in the evaluation process, and a list of examples shows each transformation and some validation errors in action. The `transformation` is selected from the following set:
* **Number or zero**: tries to convert the `String` into a `Double`, returns `0.0` if not possible.
* **String count**: returns the value of the `count` property of the `String` instance.
* **Factorial**: evaluates expressions of the type `n!` as the factorial of `n` (that is: `n * (n - 1) * (n - 2) * ... * 2 * 1`, where `n` must be a non-negative **integer**. If `n < 1`, then `n!` returns `1`. If `n` is not an integer, then `n!` returns `0.0`. Be mindful when using this transformation: the factorial function has a nearly exponential growth and can easily overflow if used on large numbers.

Further transformations may be added in future releases.

## Contributing

This library has been developed to cover the needs of another project in which we needed to evaluate a mathematical expression with non-numerical identifiers that fetch a model in CoreData. Therefore, we stopped once the needs were covered (adding appropriate tests and documentation). If you have any idea on how to improve it, we'll be happy to hear/read it. Just open a new issue to discuss it further, or open a pull request with your idea.

### Building and testing

The package is self-contained: open the repository folder in Xcode, or use the command line.

```
swift build
swift test
```

Tests use [Swift Testing](https://developer.apple.com/documentation/testing). CI runs them on macOS, on the iOS simulator, and on Linux with both Swift 6.0 (the oldest version the package supports) and the latest release. Besides the unit tests, `PropertyTests` generates thousands of random expressions from fixed seeds and checks each against a value computed independently of the parser, and checks that arbitrary input never crashes. Running them from the command line requires Xcode to be the active developer directory (`xcode-select -s /Applications/Xcode.app`), not just the Command Line Tools.

### Code styling guide and formatter

We follow the [Kodeco Swift Style Guide](https://github.com/kodecocodes/swift-style-guide), except for the [Spacing](https://github.com/kodecocodes/swift-style-guide#spacing) section: we use **4 spaces** instead of 2 to indent.

To enforce the guidelines in the aforementioned code style guide, we use [SwiftFormat](https://github.com/nicklockwood/SwiftFormat). The set of rules is checked into this repository in the file `.swiftformat`. Before pushing any code, please follow the instructions in [How do I install it?](https://github.com/nicklockwood/SwiftFormat/#how-do-i-install-it) of the aforementioned repository to install `SwiftFormat` and execute the following command in the root directory of the project:
```
swiftformat . --config .swiftformat --swiftversion 6.0 --exclude Package.swift,Benchmarks/Package.swift,.build,Benchmarks/.build
```

This will re-format every `*.swift` file inside the project folder to follow the guidelines, except the package manifests.

### Roadmap

Although the current implementation does provide what we need, there are several ideas in our minds that we are willing to implement when time allows it. In particular:
* Bind variables at evaluation time, so an expression is parsed once and evaluated with different values.
* Optional built-in `^` and `%`, and functions and constants such as `sqrt`, `sin` and `pi`, with a way to register your own.
* Optional implicit multiplication, such as `2(3 + 4)` or `2x`.
* Under consideration: evaluating with `Decimal` for exact decimal arithmetic.

Any new syntax that changes how existing input is read, such as built-in `^` or functions like `sqrt(4)` that transformations receive today, will be opt-in in 2.x releases, so upgrading within 2.x never changes the result of an expression. New validation reasons may be added in minor releases.

## Acknowledgments

* [@hiangeel](https://github.com/hiangeel) for pointing out improvements in the installation documentation.
* [@gbreen12](https://github.com/gbreen12) for taking the time to fork and open a PR to improve the package.
* [@hoangtaiki](https://github.com/hoangtaiki) for finding and fixing the silent implicit multiplication bug.

## Similar frameworks

If this library doesn't suit your needs, and you don't have the time to contribute to it, there are several outstanding alternatives in GitHub which are currently being maintained. Before developing this framework, we gave a try to the following:
* [Expression](https://github.com/nicklockwood/Expression) by [Nick Lockwood](https://github.com/nicklockwood)
* [MathParser](https://github.com/jrosen081/MathParser) by [Jack Rosen](https://github.com/jrosen081)
* [DDMathParser](https://github.com/davedelong/DDMathParser) by [Dave DeLong](https://github.com/davedelong)
