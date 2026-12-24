# ``MathExpression``

Parse and evaluate arithmetic expressions written as strings, with your own meaning for non-numeric operands.

## Overview

Create a ``MathExpression`` from a string, then evaluate it:

```swift
import MathExpression

let expression = try MathExpression("(3 + 4) * 9")
expression.evaluate() // 63
```

The initializer validates the expression and throws a ``MathExpression/ValidationError`` if it can't be evaluated.
The error says why, with a message for users, and where, as a range of the input you can highlight.

Operands that aren't numbers, such as `price` or `5!`, are evaluated by a *transformation*: a closure you pass to the
initializer that turns each operand into a `Double`:

```swift
let prices: [String: Double] = ["coffee": 2.5, "croissant": 1.8]
let order = try MathExpression("2 * coffee + croissant") { prices[$0] ?? 0 }
order.evaluate() // 6.8
```

An expression is parsed once, when you create it. Calling ``MathExpression/evaluate()`` again runs the parsed form
without reading the string, and calls the transformation again, so its values can change between evaluations.

`MathExpression` is `Sendable` and works on every Apple platform and on Linux.

## Topics

### Essentials

- ``MathExpression/MathExpression``
- <doc:Syntax>

### Validating expressions

- <doc:Validation>
- ``MathExpression/ValidationError``

### Custom operands

- <doc:Transformations>
