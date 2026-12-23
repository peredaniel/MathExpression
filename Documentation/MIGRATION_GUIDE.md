# Migrating from MathExpression 1.x to 2.0

Version 2.0 modernizes the library and rewrites its parser. Most apps only need a few mechanical edits, which this
guide walks through in the order you'll meet them: first what you need before upgrading, then the compile errors and
how to fix each one, and finally the behaviour that changes without a compile error.

For the complete list of changes, see the [CHANGELOG](../CHANGELOG.md).

## Before you upgrade

### Requirements

| | 1.3.0 | 2.0 |
|:--|:--|:--|
| Swift | 5.0 | 6.0 (Xcode 16 or later) |
| iOS | 12.0 | 15.0 |
| macOS | 10.14 | 12.0 |
| tvOS | 12.0 | 15.0 |
| watchOS | Not supported | 9.0 |
| visionOS | Not supported | 1.0 |
| Linux | Not tested | Tested in CI |

Your app doesn't need to use the Swift 6 language mode: MathExpression 2.0 compiles in its own Swift 6 mode, and your
code can stay in Swift 5 mode.

### Installation

**Swift Package Manager is now the only supported way to install MathExpression.** CocoaPods and Carthage support
were removed.

- **Swift Package Manager:** raise the requirement to `2.0.0`:

  ```swift
  .package(url: "https://github.com/peredaniel/MathExpression.git", from: "2.0.0")
  ```

- **CocoaPods or Carthage:** remove MathExpression from your `Podfile` or `Cartfile`, then add it with Swift Package
  Manager. In Xcode, choose **File › Add Package Dependencies…** and enter
  `https://github.com/peredaniel/MathExpression.git`. Version 1.3.0 remains available on CocoaPods if you can't
  switch yet.
- **Manual installation:** the sources moved from `MathExpression/Source` to `Sources/MathExpression`. See the
  [installation guide](INSTALLATION_GUIDE.md).

## Fixing compile errors

### Handling `ValidationError`

`MathExpression.ValidationError` is now a struct instead of an enum. Its cases moved, unchanged, to
`ValidationError.Reason`, and the error gained a `range` and a `message`. The initializer also uses typed throws, so
the error you catch is already a `ValidationError`.

**Switching over the error.** Switch over `error.reason` instead of `error`, and drop the cast:

```swift
// 1.x
do {
    let expression = try MathExpression(input)
    show(expression.evaluate())
} catch let error as MathExpression.ValidationError {
    switch error {
    case .emptyExpression:
        show("Type an expression")
    default:
        show("Invalid expression")
    }
} catch {
    show("Unexpected error")
}

// 2.0
do {
    let expression = try MathExpression(input)
    show(expression.evaluate())
} catch {
    switch error.reason {
    case .emptyExpression:
        show("Type an expression")
    default:
        show("Invalid expression")
    }
}
```

New reasons may be added in minor 2.x releases, so keep a `default` case in switches over `error.reason`, as above.

If you keep `catch let error as MathExpression.ValidationError`, it still compiles, with an "'as' test is always
true" warning. A generic `catch` after it never runs any more, so you can remove it along with the cast.

**Casting the error.** `error as? MathExpression.ValidationError` still works where the error is `any Error`. Read
the reason from the result:

```swift
// 1.x
if let error = error as? MathExpression.ValidationError, case .emptyExpression = error { ... }

// 2.0
if let error = error as? MathExpression.ValidationError, error.reason == .emptyExpression { ... }
```

**Catching a single case.** A `catch` clause can no longer match a case directly. Use a `where` clause:

```swift
// 1.x
do {
    _ = try MathExpression(input)
} catch MathExpression.ValidationError.emptyExpression {
    show("Type an expression")
} catch {
    show("Invalid expression")
}

// 2.0
do {
    _ = try MathExpression(input)
} catch where error.reason == .emptyExpression {
    show("Type an expression")
} catch {
    show("Invalid expression")
}
```

**Referring to the type of a case.** If you stored or passed cases around, use `MathExpression.ValidationError.Reason`
where you used `MathExpression.ValidationError`. `Reason` is `Equatable`, so you can also compare with `==`.

### Handling the new `missingOperator` reason

2.0 rejects implicit multiplication, such as `2(3 + 4)`, with the new reason `missingOperator(String)`. In 1.x, those
expressions were evaluated wrongly: `2(3 + 4)` returned `27`. A `switch` over the reason that lists every case needs a
new one, unless it already has a `default` case:

```swift
case .missingOperator(let characters):
    show("Add an operator between \(characters.first!) and \(characters.last!)")
```

The new `message` property already describes every reason, so you may not need your own text at all. See
[Showing errors to users](#showing-errors-to-users).

### `@Sendable` transformations

The `transformation` parameter is now `@escaping @Sendable (String) -> Double`, because `MathExpression` is
`Sendable`.

- **Closures written inline**, such as `MathExpression(input) { Double($0) ?? 0 }`, keep compiling as long as they only
  capture `Sendable` values.
- **Transformations stored in a property or variable** must be declared `@Sendable`:

  ```swift
  // 1.x
  let transformation: (String) -> Double = { Double($0.count) }

  // 2.0
  let transformation: @Sendable (String) -> Double = { Double($0.count) }
  ```

- **Transformations that read mutable state**, such as a dictionary on a view controller, should capture an immutable
  copy instead, or read thread-safe storage. In the Swift 6 language mode, capturing a non-`Sendable` `self` is an
  error:

  ```swift
  // 1.x
  let expression = try MathExpression(input) { self.prices[$0] ?? 0 }

  // 2.0
  let prices = self.prices
  let expression = try MathExpression(input) { prices[$0] ?? 0 }
  ```

## Behaviour changes

These changes compile without edits, so check whether your code relies on them.

### Results that 1.x got wrong

The new parser fixes expressions that 1.x evaluated incorrectly without throwing an error. If you stored or displayed
these results, they now change:

| Expression | 1.x | 2.0 |
|:--|:--|:--|
| `2 * +3` | `5` | `6` |
| `6 / +3` | `9` | `2` |
| `1e-5 * 100000` | `-500000` | `1` |
| `(1 / 3) * 3` | `0.9999999999999989` | `1` |
| `(1 / 0) + 1` | `1` | `inf` |
| `(0 - 5) * 2`, in locales such as Swedish | `0` | `-10` |
| `1\t+ 2` (with a tab) | `2` | `3` |
| `2(3 + 4)` | `27` | Throws `missingOperator` |

Two numbers separated only by whitespace are now rejected with `missingOperator` too: 1.x read `1 2` as `12`.
Whitespace inside names is still dropped, so `unit price` reaches your transformation as `unitprice`.

Divisions and subtractions are now evaluated strictly from left to right, as Swift does: `a / b / c` is `(a / b) / c`,
not `a / (b * c)`. That can change the last digit of a result.

### Different errors for some invalid expressions

If you show different messages for different reasons, some inputs now report another reason:

- **An opening bracket that is never closed**, as in `(1 + 2`, throws `unevenOpeningClosingBracketNumber`, as the
  documentation always said. 1.x threw `misplacedBrackets`.
- **Brackets are checked first.** Otherwise, the first problem from the left is reported. For example, `* (1 + 2`
  throws `unevenOpeningClosingBracketNumber`; 1.x threw `startsWithNonSumOrSubtractionOperator`.
- **Operators in errors are the ones in the expression.** For `10 - -`, `endsWithOperator` holds `-`; 1.x combined the
  signs first and reported `+`.

### What transformations receive

If you wrote your own transformation, check these cases:

- **`_` is an ordinary character.** 1.x used it internally for negative numbers, so operands containing it, such as
  `item_1`, were evaluated wrongly. They now reach the transformation unchanged.
- **Only decimal literals count as numbers.** Operands such as `inf`, `nan` or `0x10` now go to the transformation.
  1.x read them as numbers. The default transformation still gives the same results.
- **Values of parenthesized parts are written exactly.** In an operand such as `x^(1 / 3)`, the transformation
  receives the value in Swift's shortest exact form, `x^0.3333333333333333`, whatever the user's locale. Whole numbers
  are still written without a fractional part (`x^3`), and very small or large values use exponent notation
  (`x^1e-20`). 1.x rounded them (`x^0.333333333333333`, and `x^0` for `1e-20`) and used the user's locale, which broke
  negative values in some locales.

## New in 2.0

These are optional, but worth adopting while you're updating your code.

### Showing errors to users

Instead of mapping each reason to your own text, show the error's `message`, or `localizedDescription`, which returns
the same text. To point at the problem, highlight `error.range` in the input:

```swift
do {
    _ = try MathExpression(input)
} catch {
    show(error.message)         // An operator is missing between “2” and “(”.
    highlight(input[error.range])  // 2(
}
```

Messages are in English.

### Evaluating many times

An expression is parsed once, when you create it. Calling `evaluate()` again reuses the parsed form, and calls the
transformation again. If you recreated an expression just to pick up new values from your transformation, you can
keep it and evaluate it again instead.

## Checklist

1. Install with Swift Package Manager, version 2.0.0 or later, on Xcode 16 or later.
2. Switch over `error.reason` instead of `error`, and remove casts to `MathExpression.ValidationError` in `catch`
   clauses.
3. Handle `missingOperator`, or use `error.message`, and keep a `default` case in switches over `error.reason`.
4. Declare stored transformations `@Sendable`, and have them capture immutable copies of the values they read.
5. Check whether your app depends on any of the [behaviour changes](#behaviour-changes).
