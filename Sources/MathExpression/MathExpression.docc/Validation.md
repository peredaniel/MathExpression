# Validating expressions

Handle the errors thrown for expressions that can't be evaluated.

## Overview

``MathExpression/init(_:transformation:)`` validates the string before it creates the expression. It's declared
`throws(MathExpression.ValidationError)`, so the error you catch is already a ``MathExpression/ValidationError``:

```swift
do {
    let expression = try MathExpression(input)
    show(expression.evaluate())
} catch {
    switch error {
    case .missingOperator(let characters):
        show("Add an operator between \(characters)")
    case .unevenOpeningClosingBracketNumber, .misplacedBrackets:
        show("Check the brackets")
    default:
        show("Invalid expression")
    }
}
```

## Errors

| Error | Reason | Example |
|:--|:--|:--|
| ``MathExpression/ValidationError/emptyExpression`` | The expression, or a pair of parentheses, contains nothing but whitespace. | `1 + ()` |
| ``MathExpression/ValidationError/unevenOpeningClosingBracketNumber`` | There are more opening brackets than closing ones, or vice versa. | `(1 + 2` |
| ``MathExpression/ValidationError/misplacedBrackets`` | A closing bracket has no opening one before it, and an opening bracket has no closing one after it. | `)1 + 2(` |
| ``MathExpression/ValidationError/invalidConsecutiveOperators(_:)`` | A product or division follows another operator. | `2 + * 3` |
| ``MathExpression/ValidationError/startsWithNonSumOrSubtractionOperator(_:)`` | The expression, or a parenthesized part, starts with `*` or `/`. | `(/ 2)` |
| ``MathExpression/ValidationError/endsWithOperator(_:)`` | The expression, or a parenthesized part, ends with an operator. | `(1 + 2 -)` |
| ``MathExpression/ValidationError/missingOperator(_:)`` | A number touches a bracket, or two brackets touch. | `2(3 + 4)` |

A sign after an operator isn't an error: `2 * -3` and `2 - -3` are valid. See <doc:Syntax>.

Implicit multiplication isn't supported, so `2(3 + 4)` must be written `2 * (3 + 4)`. Other text may touch a
bracket, because a transformation may give it a meaning: `2^(1 + 2)` is valid. See <doc:Transformations>.

## Which error is reported

When an expression has several problems, only one error is thrown:

1. Brackets are checked first.
2. Then the expression is read from left to right, and the first problem found is reported.

For example, `* (1 + 2` throws ``MathExpression/ValidationError/unevenOpeningClosingBracketNumber``, and `* 2 +`
throws ``MathExpression/ValidationError/startsWithNonSumOrSubtractionOperator(_:)``.
