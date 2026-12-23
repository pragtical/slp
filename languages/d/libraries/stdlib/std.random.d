import std.random;

/// Linear Congruential generator. When m = 0, no modulus is used.
struct LinearCongruentialEngine(UIntType, UIntType a, UIntType c, UIntType m);

/// Xorshift generator. Implemented according to Xorshift RNGs (Marsaglia, 2003) when the size is small. For larger sizes the generator uses Sebastino Vigna's optimization of using an index to avoid needing to rotate the internal array.
struct XorshiftEngine(UIntType, uint nbits, int sa, int sb, int sc);

/// Generates a number between `a` and `b`.
auto uniform(string boundaries = "[);

/// Generates a number between `a` and `b`.
auto uniform(string boundaries = "[);

/// Generates a number between `a` and `b`.
auto uniform(string boundaries = "[);

/// Generates a uniformly-distributed number in the range `[T.min, T.max]` for any integral or character type `T`. If no random number generator is passed, uses the default `rndGen`.
auto uniform(T, UniformRandomNumberGenerator);

/// Generates a uniformly-distributed number in the range `[T.min, T.max]` for any integral or character type `T`. If no random number generator is passed, uses the default `rndGen`.
auto uniform(T)();

/// Generates a uniformly-distributed number in the range `[T.min, T.max]` for any integral or character type `T`. If no random number generator is passed, uses the default `rndGen`.
auto uniform(E, UniformRandomNumberGenerator);

/// Generates a uniformly-distributed number in the range `[T.min, T.max]` for any integral or character type `T`. If no random number generator is passed, uses the default `rndGen`.
auto uniform(E)();
/// Sample a uniformly distributed real value from zero inclusive to one exclusive.
T uniform01(T = double)();
/// Sample a uniformly distributed real value from zero inclusive to one exclusive.
T uniform01(T = double, UniformRNG)(ref UniformRNG rng);

/// Generates a uniform probability distribution of size `n`, i.e., an array of size `n` of positive numbers of type `F` that sum to `1`. If `useThis` is provided, it is used as storage.
F[] uniformDistribution(F = double)(size_t n, F[] useThis = null);

/// Shuffles elements of `r` using `gen` as a shuffler. `r` must be a random-access range with length. If no RNG is specified, `rndGen` will be used.
Range randomShuffle(Range, RandomGen)(Range r, ref RandomGen gen);

/// Shuffles elements of `r` using `gen` as a shuffler. `r` must be a random-access range with length. If no RNG is specified, `rndGen` will be used.
Range randomShuffle(Range)(Range r);

/// Partially shuffles the elements of `r` such that upon returning `r[0 .. n]` is a random subset of `r` and is randomly ordered. `r[n .. r.length]` will contain the elements not in `r[0 .. n]`. These will be in an undefined order, but will not be random in the sense that their order after `partialShuffle` returns will not be independent of their order before `partialShuffle` was called.
Range partialShuffle(Range, RandomGen)(Range r, in size_t n, ref RandomGen gen);

/// Partially shuffles the elements of `r` such that upon returning `r[0 .. n]` is a random subset of `r` and is randomly ordered. `r[n .. r.length]` will contain the elements not in `r[0 .. n]`. These will be in an undefined order, but will not be random in the sense that their order after `partialShuffle` returns will not be independent of their order before `partialShuffle` was called.
Range partialShuffle(Range)(Range r, in size_t n);

/// Get a random index into a list of weights corresponding to each index
size_t dice(Rng, Num)(ref Rng rnd, Num[] proportions...);

/// Get a random index into a list of weights corresponding to each index
size_t dice(R, Range)(ref R rnd, Range proportions);

/// Get a random index into a list of weights corresponding to each index
size_t dice(Range)(Range proportions);

/// Get a random index into a list of weights corresponding to each index
size_t dice(Num)(Num[] proportions...);

/// Covers a given range `r` in a random manner, i.e. goes through each element of `r` once and only once, just in a random order. `r` must be a random-access range with length.
struct RandomCover(Range, UniformRNG = void);
/// Traverse a random permutation of the input, visiting every element once.
auto randomCover(Range, UniformRNG)(Range r, auto ref UniformRNG rng);
/// Traverse a random permutation of the input, visiting every element once.
auto randomCover(Range)(Range r);

/// Selects a random subsample out of `r`, containing exactly `n` elements. The order of elements is the same as in the original range. The total length of `r` must be known. If `total` is passed in, the total number of sample is considered to be `total`. Otherwise, `RandomSample` uses `r.length`.
struct RandomSample(Range, UniformRNG = void);
/// Select a sample without replacement from the input range. The sample retains the relative order of selected entries. `randomSample(a, 5).length == 5`.
auto randomSample(Range)(Range r, size_t n, size_t total);
/// Select a sample without replacement from the input range. The sample retains the relative order of selected entries. `randomSample(a, 5).length == 5`.
auto randomSample(Range)(Range r, size_t n);
/// Select a sample without replacement from the input range. The sample retains the relative order of selected entries. `randomSample(a, 5).length == 5`.
auto randomSample(Range, UniformRNG)(Range r, size_t n, size_t total, auto ref UniformRNG rng);
/// Select a sample without replacement from the input range. The sample retains the relative order of selected entries. `randomSample(a, 5).length == 5`.
auto randomSample(Range, UniformRNG)(Range r, size_t n, auto ref UniformRNG rng);
