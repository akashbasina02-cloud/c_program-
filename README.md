# C Programming Practice

<p align="center"><a href="#reproducible-validation"><img src="readme-overview.svg" width="100%" alt="C PROGRAMMING: 255 Learning files; 12 Compiled files; 27 Behavior checks"/></a></p>

[![Try: Quick start](https://img.shields.io/badge/Try-Quick%20start-16A085?style=for-the-badge)](#reproducible-validation) [![Inspect: View validation](https://img.shields.io/badge/Inspect-View%20validation-7C3AED?style=for-the-badge)](verify_practice.sh) [![CI: Verified run](https://img.shields.io/badge/CI-Verified%20run-DB2777?style=for-the-badge)](https://github.com/akashbasina02-cloud/c_program-/actions/runs/53114704689)


**255 learning files · C · Programming foundations**

[![C](https://img.shields.io/badge/Language-C-00599C?style=for-the-badge&logo=c&logoColor=white)](Hello%20world%20.c) [![Practice](https://img.shields.io/badge/Focus-Problem%20Solving-0D9488?style=for-the-badge)](#learning-map)

A learning archive of C programs and exercise snippets covering arithmetic, control flow, loops, arrays, strings and matrices. File count is not a claim that every exercise has been tested or solved correctly.

## Learning map

[Browse every original exercise in the complete alphabetical index](EXERCISE_INDEX.md). The historical archive paths stay unchanged.

| Area | Representative examples |
|---|---|
| Fundamentals | [Hello World](Hello%20world%20.c), [Even or Odd](Even%20or%20Odd) |
| Loops / mathematics | [Prime](Prime), [Find Factors](Find%20Factors), [Basic Pattern 3.1](Basic%20Pattern%203.1) |
| Arrays | [Maximum of an Array](Maximum%20of%20an%20Array), [Element Search](Element%20search%20in%20an%20Array) |
| Strings | [Reverse a String](Reverse%20a%20String), [Camel case word count](Camel%20case%20word%20count) |
| Matrix exercises | [Matrix Addition](Matrix%20Addition), [Row-wise Sum](Row%20wise%20sum%20of%20a%20matrix) |

## Reproducible validation

On Linux with Bash, GCC (or Clang), GNU `timeout`, awk and sed installed:

```bash
bash verify_practice.sh
SANITIZE=1 bash verify_practice.sh
```

The runner builds twelve existing programs independently using C11 and strict warnings, exercising 27 behavior checks with no changes to the historical source. Cases cover zero and negative parity, boundary primes, signed matrix sums, negative maxima, duplicate search values and missing search values. It normalizes output whitespace for comparison, uses temporary executables and bounds each execution.

The optional UndefinedBehaviorSanitizer mode passed all 27 checks in GCC as well. It checks for selected runtime undefined behavior on these inputs, not every possible memory bug. The tests exercise valid problem inputs only; they do not assert robust handling of arbitrary input. Variable-length array examples require valid positive sizes and compatible C compiler support. Matrix Addition assumes the two given matrix dimensions match; some archived snippets use nonstandard functions such as `strrev` (not covered by this run). The twelve-source subset is a reproducible check, not certification of the full 255-file archive.

### Complexity of selected verified exercises

| Exercise | Time | Extra space (excluding input/output) |
| --- | --- | --- |
| Row and column sums | O(rows × cols) | O(rows × cols), original matrix allocated |
| Sum of even/odd entries | O(rows × cols) | O(1) |
| Element search | O(n) | O(n) original array |
| Maximum/minimum by matching frequency | O(n²) | O(n) original array |
| Numeric palindrome | O(digits) | O(1) |

## Compile a standalone exercise

Use GCC or Clang. For GCC from a terminal:

```bash
gcc -std=c11 -Wall -Wextra "Hello world .c" -o hello
./hello
gcc -x c -std=c11 -Wall -Wextra "Even or Odd" -o parity
./parity
```

The hello example prints `Hello World`. Input `8` for parity prints `Even`.

Many files have no `.c` extension; `-x c` tells GCC to treat the file as C. Compile exercises independently, never all together because they typically each implement `main`. A few are snippets or assume exercise-specific input and compiler support; this is a practice archive, not an integrated application. Some math examples require `-lm` on GCC.

[MIT License](LICENSE) · [Project portfolio](https://github.com/akashbasina02-cloud)
