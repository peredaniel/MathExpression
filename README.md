# MathExpression framework

[![CI](https://github.com/peredaniel/MathExpression/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/peredaniel/MathExpression/actions/workflows/ci.yml)
[![Swift Package Manager compatible](https://img.shields.io/badge/SPM-compatible-4BC51D.svg?style=flat)](https://swift.org/package-manager/)
[![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20macOS%20%7C%20tvOS%20%7C%20watchOS%20%7C%20visionOS-lightgrey.svg?style=flat)](#requirements)
[![Language: Swift 6](https://img.shields.io/badge/Swift-6-orange.svg)](https://swift.org/)
[![License](https://img.shields.io/github/license/peredaniel/MathExpression)](https://github.com/peredaniel/MathExpression/blob/master/LICENSE)

MathExpression is a Swift library that provides an API to parse and evaluate arithmetic mathematical expressions given by a `String` instance. It is compatible with iOS, macOS, tvOS, watchOS and visionOS.

Furthermore, the initializer admits an additional optional parameter called `transformation`, which is a block taking a `String` instance and returning a `Double`. This provides a great deal of flexibility when creating custom expression, since we can pass in non-numerical strings that can be evaluated using the transformation.

## Requirements

| Version         | Requirements                                                                                  |
|:----------------|:----------------------------------------------------------------------------------------------|
| 2.0.0 or higher | Swift 6.0+ (Xcode 16+)<br>iOS 15.0+, macOS 12.0+, tvOS 15.0+, watchOS 9.0+, visionOS 1.0+     |
| 1.3.0           | Xcode 13.0+<br>Swift 5.0+<br>iOS 12.0+, tvOS 12.0+, macOS 10.14+                              |
| 1.1.0 - 1.2.0   | Xcode 10.0+<br>Swift 4.2+<br>iOS 10.0+, tvOS 10.0+, macOS 10.10+                              |
| 1.0.0 and 1.0.1 | Xcode 10.0+<br>Swift 4.2+<br>iOS 10.0+                                                        |

Starting on version 2.0.0 the minimum platform versions are the lowest ones supported by current Xcode releases: the library itself only relies on Foundation. Version 2.0.0 also drops CocoaPods and Carthage support: Swift Package Manager is the only supported dependency manager. Versions up to 1.3.0 remain available on CocoaPods trunk.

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

There are several operators that are already built-in in the framework, and therefore they are considered **reserved characters** when creating a new instance of a `MathExpression`. The list of operators already implemented is the following:
* **Sum**, with reserved character `+`.
* **Subtraction**, with reserved character `-`.
* **Product**, with reserved character `*`.
* **Division**, with reserved character `/`.
* **Negative**, with reserved character `_` (only used internally during the parsing process).

We refer to these as *operators*, and we distinguish between *additive operators* (sum and subtraction) and *multiplicative operators* (product and division).

In addition, opening `(` and closing `)` parentheses are also reserved characters.

### Validation process

You may have noticed that the `MathExpression` initializer may throw an error. Indeed, the initializer runs a validation process through the given String instance to ensure that it is computable, and throws an error if the validation fails.

The initializer uses typed throws: it is declared `throws(MathExpression.ValidationError)`, so the error you catch is already a `ValidationError` and you can handle every case exhaustively, without casting:
```swift
do {
    let expression = try MathExpression("2(3 + 4)")
    print(expression.evaluate())
} catch {
    switch error {
    case .missingOperator(let operands):
        print("Missing an operator between \(operands)")
    default:
        print("Invalid expression: \(error)")
    }
}
```

An expression is considered to be invalid if any of the following conditions is fulfilled:

* **Empty string**: The string is empty, that is, you try to initialize `MathExpression("")`.
* **Misplaced brackets**: There are misplaced brackets, that is, there is a closing bracket before an opening bracket, an opening bracket followed by a multiplicative operator, or any operator followed by a closing bracket. As examples, `(a + b +)`, `(/ x * y)` or `) x + (y * 3` are non-valid expression.
* **Uneven number of opening/closing brackets**: There are more opening/closing brackets than their closing/opening counterpart. For example, `(a + b))`
* **Consecutive operators**: The are combinations of operators that simply don't make sense. More particularly, an expression will be considered invalid if it contains one or more of the following: `* *`, `* /`, `/ *`, `/ /`, `+ *`, `+ /`, `- *`, `- /`. Any other combination is valid: `+ +`, `+ -`, `- +` and `- -` will be converted to `+`, `-`, `-` and `+`, respectively, and the remaining ones `* +`, `/ +`, `* -`, `/ -` will be parsed with the second operator being a part of the number (or the result after evaluation) that follows the multiplicative operator, due to the order in which the parsing takes place.
* **Starts with non-additive operator**: Any non-additive operator at the beginning of the expression will throw an error. That is, expressions starting with either `*` or `/`.
* **Ends with operator:** Any expression whose latest character is an operator will throw an error.
* **Missing operator (implicit multiplication)**: A number placed directly next to a bracket, or two brackets placed next to each other, with no operator in between, will throw an error. For example, `2(3 + 4)`, `(3 + 4)2` and `(1 + 2)(3 + 4)` are non-valid expressions: write the multiplication explicitly as `2 * (3 + 4)`, `(3 + 4) * 2` and `(1 + 2) * (3 + 4)` instead.

As a general tip, the expression should make sense for a human.

### Operations order

The MathExpression parser does perform the operations in the following strict order:

1. Evaluate if the expression is a number by trying to initialize a `Double` instance with it, and return its value if so.
2. Evaluate if the expression starts with an additive operator (sum or subtraction).
3. Evaluate every expression between parentheses, from inside out and left to right, if possible.
4. Evaluate multiplicative operators (first product, then division).
5. Evaluate additive operators (first sum, then subtraction).
6. Apply transformation to the remaining string if none of the above is fulfilled, and return the `Double` value obtained.

### Transformations

Transformations provide a great deal of flexibility in typing in your String instances to evaluate mathematical expressions. In essence, a `transformation` is just a closure of the form
```swift
@Sendable (String) -> Double
```
that is, any function taking a String instance to return a Double value. The closure must be `@Sendable`, since `MathExpression` is `Sendable` and can be shared across concurrency domains. This transformation is passed to the `MathExpression` initializer as an optional parameter. If no transformation is provided, the `MathExpression` will use the following closure:
```swift
{ Double($0) ?? 0.0 }
```

There are several things to point out here:
* The transformation return value is a non-optional instance of `Double` in purpose: you **must** provide either a non-failing code or a default value. This is to prevent the parser from looping infinitely trying to parse a String instance with no real mathematical operators.
* Transformations are **the last operation** to be executed, and only if the String instance is not a numeric value already. This implies that, depending on your transformation, you may have restrictions. In particular, if your transformation is a mathematical function you may obtain faulty results due to the order in which operations are done. See, for instance, the section below on the exponential function.
* Transformations are still closures, so be mindful on preventing retain cycles.
* Although theoretically you could pass a transformation that executes asynchronous code (for instance, fetching a model in a remote database and making computations to obtain a number), we never developed the framework with this idea in mind, and hence we can't ensure the expression will be evaluated correctly.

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

This transformation essentially defines the `^` symbol as the exponential operator. If you take a look at the file `ExponentialTransformationTests.swift`, you'll notice that the transformation only returns the correct result when one of the following conditions is met:
* Both the base and the exponent are non-negative.
* The base is negative and the exponent is a non-negative odd number.

In particular, even exponents do not remove the `-` sign, since the algorithm parses and evaluates the subtraction operator **before** the exponential, wheres in pure arithmetic the exponential must take precedence since it's a multiplicative operator.

### Algorithm performance

Both the validation and evaluation algorithms follow a *divide and conquer* approach, and are implemented recursively. That is, both algorithms split the given String intance into smaller instances until either a single numeric value or a non-mathematical expression are obtained (in the latter, the transformation returns the corresponding value). In addition, the validation algorithm iterates once over the whole String instance to ensure that no invalid consecutive operators are present.

Therefore, if the String instance with the mathematical expression has length `n`, the complexity of both algorithms is the following:
* Validation: `O(1) + O(n) + O(n * log(n)) = O(n * log(n))`
* Evaluation: `O(n * log(n))`

Bear in mind that this analysis **does not** take into account the transformation that may be passed as a parameter. A complex transformation may increase the complexity of the evaluation algorithm.

Performance is tracked with benchmarks rather than tests: the [`Benchmarks`](Benchmarks) package contains a benchmark for every unit test scenario (except for the `ExponentialTransformationTests`, whose purpose is different), built with [Benchmark](https://github.com/ordo-one/benchmark). Benchmarks live in their own package, so apps depending on MathExpression never resolve the benchmarking dependency. See [`Benchmarks/README.md`](Benchmarks/README.md) for how to run them and compare baselines.

The `Stress` benchmarks catch performance edge cases in both the validation and evaluation algorithms:
* A mathematical expression consisting of 500 concatenated parentheses pairs with a single value at the center.
* A mathematical expression involving a concatenation of 501 expressions of the type `(a + b * c)`, where `c` is another expression of the type `(a + b * c)`, and so on. Taking 3 expressions, the final result would be `(a + b * (c + d * (e + f * (g + h))))`.
* A randomly generated mathematical expression constructed combining 500 random expressions from a pre-selected subset of the `Formulae` enum.

## Example app

This repository includes an iOS example app (SwiftUI, iOS 17+) with a couple of use cases for this library. Open `Example/MathExpressionExample.xcodeproj` to run it: it uses the package from this repository directly.

### Calculator

The first (and more obvious) use case for this framework is a calculator app, similar to the iOS or macOS calculator app in non-scientific display. The input is restricted to the operations already built-in in the framework (namely sum, subtraction, product and division), with the option to add parentheses and change the sign of the input. Additionally, the calculator displays the complete operation on top of the current input whenever a new operation or the `=` button is tapped, and shows validation errors right below the result.

### Evaluator

The second (obvious) use case for this framework is to evaluate an expression given by a `String`. The `Evaluator` enables us to do so. The expression is evaluated as you type, and validation errors are shown inline. A picker selects the `transformation` to use in the evaluation process, and a list of examples shows each transformation and some validation errors in action. The `transformation` is selected from the following set:
* **Default**: tries to convert the `String` into a `Double`, returns `0.0` if not possible.
* **Count**: returns the value of the `count` property of the `String` instance.
* **Factorial**: evaluates expressions of the type `n!` as the factorial of `n` (that is: `n * (n - 1) * (n - 2) * ... * 2 * 1`, where `n` must be a non-negative **integer**. If `n < 1`, then `n!` returns `1`. If `n` is not an integer, then `n!` returns `0.0`. Be mindful when using this transformation: the factorial function has a nearly exponential growth and can easily overflow if used on large numbers.

Further transformations may be added in future releases.

## Contributing

This framework has been developed to cover the needs of another project in which we needed to evaluate a mathematical expression with non-numerical identifiers that fetch a model in CoreData. Therefore, we stopped once the needs were covered (adding appropriate tests and documentation). If you have any idea on how to improve it, we'll be happy to hear/read it. Just open a new issue to discuss it further, or open a pull request with your idea.

### Building and testing

The package is self-contained: open the repository folder in Xcode, or use the command line.

```
swift build
swift test
```

Tests use [Swift Testing](https://developer.apple.com/documentation/testing). Running them from the command line requires Xcode to be the active developer directory (`xcode-select -s /Applications/Xcode.app`), not just the Command Line Tools.

### Code styling guide and formatter

We follow the [Kodeco Swift Style Guide](https://github.com/kodecocodes/swift-style-guide), except for the [Spacing](https://github.com/kodecocodes/swift-style-guide#spacing) section: we use **4 spaces** instead of 2 to indent.

To enforce the guidelines in the aforementioned code style guide, we use [SwiftFormat](https://github.com/nicklockwood/SwiftFormat). The set of rules is checked into this repository in the file `.swiftformat`. Before pushing any code, please follow the instructions in [How do I install it?](https://github.com/nicklockwood/SwiftFormat/#how-do-i-install-it) of the aforementioned repository to install `SwiftFormat` and execute the following command in the root directory of the project:
```
swiftformat . --config .swiftformat --swiftversion 6.0 --exclude Package.swift,Benchmarks/Package.swift,.build,Benchmarks/.build
```

This will re-format every `*.swift` file inside the project folder to follow the guidelines, except the package manifests.

### Roadmap

Although the current implementation does provide what we need, there are several ideas in our minds that we are willing to implement when time allows it. In particular:
* Add a `priority` property to operators (public, non-modifiable) and transformations (modifiable), so that they are executed in the order that we really need.
* Add some additional mathematical operators, such as `^` (for exponentiation), and maybe some functions such as trigonometric functions.

## Acknowledgments

* [@hiangeel](https://github.com/hiangeel) for pointing out improvements in the installation documentation.
* [@gbreen12](https://github.com/gbreen12) for taking the time to fork and open a PR to improve the package.
* [@hoangtaiki](https://github.com/hoangtaiki) for finding and fixing the silent implicit multiplication bug.

## Similar frameworks

If this framework doesn't suit your needs, and you don't have the time to contribute to it, there are several outstanding alternatives in GitHub which are currently being maintained. Before developing this framework, we gave a try to the following:
* [Expression](https://github.com/nicklockwood/Expression) by [Nick Lockwood](https://github.com/nicklockwood)
* [MathParser](https://github.com/jrosen081/MathParser) by [Jack Rosen](https://github.com/jrosen081)
* [DDMathParser](https://github.com/davedelong/DDMathParser) by [Dave DeLong](https://github.com/davedelong)
