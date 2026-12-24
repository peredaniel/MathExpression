//  Copyright © 2019 Pedro Daniel Prieto Martínez. Distributed under MIT License.

import Benchmark
import BenchmarkHelpers
import Foundation
import MathExpression

func validationBenchmarks() {
    // Fixed seed: every run benchmarks the same expressions, so runs on different revisions are comparable.
    var generator = SeededRandomNumberGenerator(seed: 2019)

    let a = Int16.random(using: &generator)
    let b = Int16.random(using: &generator)
    let c = Int16.random(using: &generator)
    let d = Int16.random(using: &generator)
    let e = Int16.randomExcluding(d, using: &generator)

    do {
        Benchmark("Validation/invalidFormulaThrowsError_emptyExpression") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(""))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.unevenBracketNumber, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_unevenBracketNumber") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.misplacedBrackets, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_misplacedBrackets") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.misplacedSumAndClosingBracket, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_misplacedSumAndClosingBracket") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.misplacedSubtractionAndClosingBracket, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_misplacedSubtractionAndClosingBracket") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.misplacedProductAndClosingBracket, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_misplacedProductAndClosingBracket") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.misplacedDivisionAndClosingBracket, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_misplacedDivisionAndClosingBracket") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.misplacedOpeningBracketAndProduct, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_misplacedOpeningBracketAndProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.misplacedOpeningBracketAndDivision, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_misplacedOpeningBracketAndDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.productFollowedByDivision, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_productFollowedByDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.divisionFollowedByProduct, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_divisionFollowedByProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.consecutiveProducts, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_consecutiveProducts") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.consecutiveDivisions, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_consecutiveDivisions") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.sumFollowedByProduct, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_sumFollowedByProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.sumFollowedByDivision, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_sumFollowedByDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.subtractionFollowedByProduct, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_subtractionFollowedByProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.subtractionFollowedByDivision, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_subtractionFollowedByDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.startsWithProduct, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_startsWithProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.startsWithDivision, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_startsWithDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.endsWithSum, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_endsWithSum") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.endsWithSubtraction, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_endsWithSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.endsWithProduct, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_endsWithProduct") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Invalid.endsWithDivision, a, b, c, d, e)
        Benchmark("Validation/invalidFormulaThrowsError_endsWithDivision") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Valid.generic, a, b, c, d, e)
        Benchmark("Validation/validFormulaNotThrowingError_generic") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Valid.consecutiveSubtractions, a, b, c, d, e)
        Benchmark("Validation/validFormulaNotThrowingError_consecutiveSubtractions") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Valid.consecutiveSums, a, b, c, d, e)
        Benchmark("Validation/validFormulaNotThrowingError_consecutiveSums") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Valid.consecutiveSumAndSubtraction, a, b, c, d, e)
        Benchmark("Validation/validFormulaNotThrowingError_consecutiveSumAndSubtraction") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }

    do {
        let formula = String(format: Formula.ValidationTests.Valid.consecutiveSubtractionAndSum, a, b, c, d, e)
        Benchmark("Validation/validFormulaNotThrowingError_consecutiveSubtractionAndSum") { benchmark in
            for _ in benchmark.scaledIterations {
                blackHole(try? MathExpression(formula))
            }
        }
    }
}
