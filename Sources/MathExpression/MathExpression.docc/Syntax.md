# Expression syntax

Learn which operators, numbers and operands an expression can contain, and in which order they're evaluated.

## Operators

An expression combines operands with four operators:

| Operator | Meaning |
|:--:|:--|
| `+` | Sum |
| `-` | Subtraction |
| `*` | Product |
| `/` | Division |

Parentheses, `(` and `)`, group parts of an expression.

`+` and `-` also work as signs in front of any operand, including after another operator:
`-3`, `2 * -3`, `6 / +3`, `2 - -3` and `-(1 + 2)` are all valid. Runs of signs combine, so `--3` is `3`.

## Numbers

Numbers are decimal literals: `12`, `0.5`, `.5` and `5.`, optionally in exponent notation, such as `1e5`,
`2.5E-3` or `4e+2`.

Any other operand, such as `x`, `price_1`, `inf` or `2^3`, isn't a number: the transformation evaluates it. See
<doc:Transformations>.

## Whitespace

Whitespace, including tabs and line breaks, is ignored, with one exception: two numbers separated only by whitespace,
such as `1 2`, throw ``MathExpression/ValidationError/Reason-swift.enum/missingOperator(_:)``, because an operator is
almost certainly missing.

Whitespace inside a name is dropped, so `unit price` reaches the transformation as `unitprice`.

## Order of operations

Expressions follow the usual arithmetic rules:

1. Parenthesized parts are evaluated first.
2. Signs apply to the operand right after them: `-2 * 3` is `(-2) * 3`.
3. Products and divisions are evaluated before sums and subtractions: `1 + 2 * 3` is `7`.
4. Operators with the same precedence are evaluated from left to right: `8 / 2 / 2` is `2`, and `10 - 3 - 2` is
   `5`.

Arithmetic follows IEEE 754, like Swift's `Double`. Dividing by zero gives an infinity, and `0 / 0` gives `nan`,
rather than an error.

## Performance

Parsing and evaluation take time proportional to the length of the expression, plus the time spent in the
transformation. Neither is recursive, so very long or deeply nested expressions don't risk overflowing the stack,
even on threads with small stacks.
