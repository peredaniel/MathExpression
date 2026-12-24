# MathExpression benchmarks

Performance benchmarks for MathExpression, built with [Benchmark](https://github.com/ordo-one/benchmark).

They live in their own package so that apps depending on MathExpression never resolve the benchmarking dependency.
The formulae are shared with the unit tests: `Sources/BenchmarkHelpers` is a symlink to `../Tests/MathExpressionTestHelpers`.

## Requirements

- macOS 15 or later.
- Xcode selected as the active developer directory (`xcode-select -s /Applications/Xcode.app`), not just the Command Line Tools.

## Running

Run every command from this `Benchmarks` directory.

```sh
# Run all benchmarks
swift package benchmark

# Run a single group, or filter by name
swift package benchmark --target StressBenchmarks
swift package benchmark --filter "Validation/.*"
```

## Baselines

Baselines are stored in `.benchmarkBaselines/`, which is gitignored. They hold raw histograms (several MB per target) and
details of the machine that recorded them, and timings are only comparable on the same hardware.

```sh
# Record a baseline of the current code, e.g. on master before starting performance work
swift package --allow-writing-to-package-directory benchmark baseline update master

# Compare the current code against it
swift package benchmark baseline compare master

# Fail (non-zero exit) if any metric regressed beyond its tolerance, comparing two stored baselines
swift package benchmark baseline check master my-branch
```

## Known noise

- Inputs are generated from a fixed seed (`SeededRandomNumberGenerator`), so every run measures the same expressions.
- The `CountTransformation/*` benchmarks still vary between processes: their allocation count flips between two values
  (for example 206 and 325) even for identical inputs and with `SWIFT_DETERMINISTIC_HASHING=1`. Treat their results
  as noisy when comparing baselines.
