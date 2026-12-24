# Validating expressions

Handle the errors thrown for expressions that can't be evaluated.

## Overview

``MathExpression/init(_:transformation:)`` validates the string before it creates the expression. It's declared
`throws(MathExpression.ValidationError)`, so the error you catch is already a ``MathExpression/ValidationError``.
It has three properties:

- ``MathExpression/ValidationError/reason``: why the expression is invalid.
- ``MathExpression/ValidationError/range``: where, as indices into the string you passed in.
- ``MathExpression/ValidationError/message``: a description for users, in English. `ValidationError` also conforms to
  `LocalizedError`, so `localizedDescription` returns the same text.

```swift
do {
    let expression = try MathExpression(input)
    show(expression.evaluate())
} catch {
    highlight(error.range, in: input)
    switch error.reason {
    case .missingOperator(let characters):
        show("Add an operator between \(characters)")
    case .unevenOpeningClosingBracketNumber, .misplacedBrackets:
        show("Check the brackets")
    default:
        show("Invalid expression")
    }
}
```

## Reasons

| Reason | Meaning | Example | Range |
|:--|:--|:--|:--|
| ``MathExpression/ValidationError/Reason-swift.enum/emptyExpression`` | The expression, or a pair of parentheses, contains nothing but whitespace. | `1 + ( )` | `( )` |
| ``MathExpression/ValidationError/Reason-swift.enum/unevenOpeningClosingBracketNumber`` | There are more opening brackets than closing ones, or vice versa. | `1 + (2 * (3)` | The first `(` |
| ``MathExpression/ValidationError/Reason-swift.enum/misplacedBrackets`` | A closing bracket has no opening one before it, and an opening bracket has no closing one after it. | `)1 + 2(` | The first `)` |
| ``MathExpression/ValidationError/Reason-swift.enum/invalidConsecutiveOperators(_:)`` | A product or division follows another operator. | `2 + * 3` | `+ *` |
| ``MathExpression/ValidationError/Reason-swift.enum/startsWithNonSumOrSubtractionOperator(_:)`` | The expression, or a parenthesized part, starts with `*` or `/`. | `(/ 2)` | `/` |
| ``MathExpression/ValidationError/Reason-swift.enum/endsWithOperator(_:)`` | The expression, or a parenthesized part, ends with an operator. | `(1 + 2 -)` | `-` |
| ``MathExpression/ValidationError/Reason-swift.enum/missingOperator(_:)`` | A number touches a bracket, two brackets touch, or two numbers are separated only by whitespace. | `2 (3 + 4)`, `12 34` | `2 (`, `2 3` |

The range never starts or ends with whitespace, except for an input that is nothing but whitespace: then it covers
the whole input.

A sign after an operator isn't an error: `2 * -3` and `2 - -3` are valid. See <doc:Syntax>.

Implicit multiplication isn't supported, so `2(3 + 4)` must be written `2 * (3 + 4)`. Other text may touch a
bracket, because a transformation may give it a meaning: `2^(1 + 2)` is valid. See <doc:Transformations>.

## New reasons in future releases

New reasons may be added in minor releases, for example when new syntax is supported. Include a `default` case when
you switch over ``MathExpression/ValidationError/reason``, as in the example above, so your code keeps compiling when
that happens.

## Which error is reported

When an expression has several problems, only one error is thrown:

1. Brackets are checked first.
2. Then the expression is read from left to right, and the first problem found is reported.

For example, `* (1 + 2` throws ``MathExpression/ValidationError/Reason-swift.enum/unevenOpeningClosingBracketNumber``, and `* 2 +`
throws ``MathExpression/ValidationError/Reason-swift.enum/startsWithNonSumOrSubtractionOperator(_:)``.
