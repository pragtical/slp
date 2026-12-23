import std.algorithm.iteration;
/// Store the current front value so repeated reads do not recompute it until the range advances.
auto cache(Range)(Range range);
/// Cache both ends of a bidirectional range to avoid recomputing their values.
auto cacheBidirectional(Range)(Range range);

/// Similar to `cache`, but lazily evaluates the elements. Unlike `cache`, this function does not eagerly evaluate the front of the range until it's explicitly requested.
auto lazyCache(Range)(Range range);
/// Iterate over consecutive groups of equal elements and their repetition counts.
struct Group(alias pred, R);

/// Chunks an input range into subranges of equivalent adjacent elements. In other languages this is often called `partitionBy`, `groupBy` or `sliceWhen`.
auto chunkBy(alias pred, Range)(Range r);

/// Splits a forward range into subranges in places determined by a binary predicate called with adjacent elements.
auto splitWhen(alias pred, Range)(Range r);

/// Lazily joins a range of ranges with a separator. The separator itself is a range. If a separator is not provided, then the ranges are joined directly without anything in between them (often called `flatten` in other languages).
auto joiner(RoR, Separator)(RoR r, Separator sep);

/// Lazily joins a range of ranges with a separator. The separator itself is a range. If a separator is not provided, then the ranges are joined directly without anything in between them (often called `flatten` in other languages).
auto joiner(RoR)(RoR r);

/// Lazily splits a range `r` whenever a predicate `isTerminator` returns true for an element.
auto splitter(alias isTerminator, Range)(Range r);

/// Lazily splits the character-based range `s` into words, using whitespace as the delimiter.
auto splitter(Range)(Range s);
/// Expose a lazy view in which selected input values are replaced as the range is consumed.
auto substitute(alias pred = (a, b) => a == b, R, Substs...)(R r, Substs substs);
/// Add the elements in the input range. An explicit initial value establishes the accumulator type. `sum([ 1, 2, 3, 4]) == 10`.
auto sum(R)(R r);
/// Add the elements in the input range. An explicit initial value establishes the accumulator type. `sum([ 1, 2, 3, 4]) == 10`.
auto sum(R, E)(R r, E seed);

/// Finds the mean (colloquially known as the average) of a range.
T mean(T = double, R)(R r);

/// Finds the mean (colloquially known as the average) of a range.
auto mean(R, T)(R r, T seed);

/// Lazily iterates unique consecutive elements of the given range, which is assumed to be sorted (functionality akin to the _uniq system utility).
auto uniq(alias pred = "a == b", Range)(Range r);
/// Lazily enumerate permutations of the supplied sequence. The number of results grows factorially.
struct Permutations(Range);
