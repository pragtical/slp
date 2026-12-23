import std.algorithm.sorting;
/// Return whether every adjacent pair respects the requested ordering.
bool isSorted(alias less = "a < b", Range)(Range r);
/// Test that every successive value is strictly ordered relative to the preceding value.
bool isStrictlyMonotonic(alias less = "a < b", Range)(Range r);

/// Like `isSorted`, returns `true` if the given `values` are ordered according to the comparison operation `less`. Unlike `isSorted`, takes values directly instead of structured in a range.
bool ordered(alias less = "a < b", T...)(T values);
/// Test whether successive inputs follow the supplied strict ordering predicate.
bool strictlyOrdered(alias less = "a < b", T...)(T values);

/// Partitions a range in two using the given `predicate`.
Range partition(alias predicate, SwapStrategy ss, Range)(Range r);

/// Partitions a range in two using the given `predicate`.
Range partition(alias predicate, SwapStrategy ss = SwapStrategy.unstable, Range)(Range r);

/// Partitions `r` around `pivot` using comparison function `less`, algorithm akin to `https://en.wikipedia.org/wiki/Quicksort#Hoare_partition_scheme, Hoare partition`.
size_t pivotPartition(alias less = "a < b", Range);

/// Params: pred = The predicate that the range should be partitioned by. r = The range to check. Returns: `true` if `r` is partitioned according to predicate `pred`.
bool isPartitioned(alias pred, Range)(Range r);

/// Rearranges elements in `r` in three adjacent ranges and returns them.
auto partition3(alias less = "a < b", SwapStrategy ss = SwapStrategy.unstable, Range, E);
/// Lazily combine already sorted input ranges using the same comparison predicate.
struct Merge(alias less = "a < b", Rs...);
/// Cache the comparison keys before sorting so an expensive projection is evaluated only once per element.
auto schwartzSort(alias transform, SwapStrategy ss, R)(R r);
/// Partition the input to select the leading elements according to the specified ordering.
void topNImpl(alias less, R)(R r, size_t n, ref bool useSampling);
/// Extend the existing partition around the pivot without fully sorting either side.
size_t expandPartition(alias lp, R)(R r, size_t lo, size_t pivot, size_t hi);
/// Copy the leading elements under the selected ordering into the destination without sorting the entire input.
TRange topNCopy(alias less = "a < b", SRange, TRange);

/// Permutes `range` in-place to the next lexicographically greater permutation.
bool nextPermutation(alias less="a < b", BidirectionalRange);

/// Permutes `range` in-place to the next lexicographically greater `even` permutation.
bool nextEvenPermutation(alias less="a < b", BidirectionalRange);

/// Returns: `true` in case the permutation worked, `false` in case `perm` had more digits in the factorial number system than range had elements. This case must not occur as this would lead to out of range accesses.
bool nthPermutationImpl(Range);
