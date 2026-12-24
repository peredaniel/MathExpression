# Transformations

Give a meaning to operands that aren't numbers.

## Overview

A transformation is a closure that turns an operand into a number:

```swift
@Sendable (String) -> Double
```

Pass it to ``MathExpression/init(_:transformation:)``. Every operand that isn't a decimal literal goes to the
transformation each time the expression is evaluated. Without a transformation, operands are converted with
`Double(_:)`, and those that can't be converted count as zero:

```swift
{ Double($0) ?? 0 }
```

The closure must be `@Sendable`, because ``MathExpression`` is `Sendable` and can be shared between tasks. It
can't throw or return `nil`: return a default value, such as `0` or `.nan`, for operands it doesn't recognize.

## What the transformation receives

The transformation receives each operand without whitespace and without the signs in front of it. In
`-unit price * 3`, it receives `unitprice`; the expression then negates the result and multiplies it by `3`.

An operand ends at the first operator or bracket. Text may touch a bracket, though, and then the bracket's value is
spliced into the text: in `2^(1 + 2)`, the transformation receives `2^3`. Values are written so that `Double(_:)`
reads them back exactly, whatever the user's locale: `3`, `0.25`, `-2`, `1e-20`.

## Example: exponentiation

This transformation reads `^` as exponentiation:

```swift
import Foundation

let power: @Sendable (String) -> Double = { operand in
    let parts = operand.split(separator: "^").map(String.init)
    guard parts.count == 2,
          let base = try? MathExpression(parts[0]),
          let exponent = try? MathExpression(parts[1])
    else { return 0 }
    return pow(base.evaluate(), exponent.evaluate())
}

try MathExpression("2^3 + 1", transformation: power).evaluate()   // 9
try MathExpression("2^(-3)", transformation: power).evaluate()    // 0.125
try MathExpression("(-2)^2", transformation: power).evaluate()    // 4
```

Because operators take precedence over the transformation, keep in mind that:

- Signs bind more loosely than `^`: `-2^2` is `-(2^2) = -4`, as in standard mathematical notation.
- A negative exponent must be parenthesized: `2^-3` is read as `2^` minus `3`.
