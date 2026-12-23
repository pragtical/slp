import std.numeric;

/// Find a real root of a real function f(x) via bracketing.
T findRoot(T, DF, DT);

/// Find a real root of a real function f(x) via bracketing.
T findRoot(T, DF)(scope DF f, const T a, const T b);

/// Find a real root of a real function f(x) via bracketing.
T findRoot(T, R);
/// Compute the sum of products of corresponding components. The inputs must have matching dimensions. `dotProduct(a, b) == 16`.
F dotProduct(F, uint N)(const ref scope F[N] a, const ref scope F[N] b);

/// Normalizes values in `range` by multiplying each element with a number chosen such that values sum up to `sum`. If elements in `range` sum to zero, assigns `sum / range.length` to all. Normalization makes sense only if all elements in `range` are positive. `normalize` assumes that is the case without checking it.
bool normalize(R)(R range, ElementType!(R) sum = 1);

/// The so-called "all-lengths gap-weighted string kernel" computes a similarity measure between `s` and `t` based on all of their common subsequences of all lengths. Gapped subsequences are also included.
F gapWeightedSimilarity(alias comp = "a == b", R1, R2, F)(R1 s, R2 t, F lambda);

/// Similar to `gapWeightedSimilarity`, just works in an incremental manner by first revealing the matches of length 1, then gapped matches of length 2, and so on. The memory requirement is `s.length * t.length`. The time complexity is `s.length * t.length` time for computing each step. Continuing on the previous example:
struct GapWeightedSimilarityIncremental(Range, F = double);
/// Compute the greatest common divisor of two integers. `gcd(2 * 5 * 7 * 7, 5 * 7 * 11) == 5 * 7`.
auto gcd(T)(T a, T b);
/// Compute the least common multiple of two integers. `lcm(1, 2) == 2`.
auto lcm(T)(T a, T b);
/// Compute the discrete Fourier transform of the input to obtain frequency-domain coefficients. `fft(empty) == null`.
void fft(Ret, R)(R range, Ret buf);
/// Transform frequency-domain coefficients back into samples with the inverse Fourier transform. `inverseFft(fft(empty)) == null`.
void inverseFft(Ret, R)(R range, Ret buf);
/// Exchange the real and imaginary parts of a complex value.
C swapRealImag(C)(C input);

/// This function transforms `decimal` value into a value in the factorial number system stored in `fac`.
size_t decimalToFactorial(ulong decimal, ref ubyte[21] fac);
/// Access elements at regular intervals in a sequence without copying the intervening values.
struct Stride(R);
/// Reference implementation of a small discrete Fourier transform. Use `fft` for general input lengths.
void slowFourier2(Ret, R)(R range, Ret buf);
/// Reference implementation of a small discrete Fourier transform. Use `fft` for general input lengths.
void slowFourier4(Ret, R)(R range, Ret buf);
/// Find the greatest power of two no larger than the given positive integer. `roundDownToPowerOf2(7) == 4`.
N roundDownToPowerOf2(N)(N num);
