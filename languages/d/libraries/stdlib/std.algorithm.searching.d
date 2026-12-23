import std.algorithm.searching;

/// Checks whether `r` has "balanced parentheses", i.e. all instances of `lPar` are closed by corresponding instances of `rPar`. The parameter `maxNestingLevel` controls the nesting level allowed. The most common uses are the default or `0`. In the latter case, no nesting is allowed.
bool balancedParens(Range, E);

/// Sets up Boyer-Moore matching for use with `find` below. By default, elements are compared for equality.
struct BoyerMooreFinder(alias pred, Range);

/// Returns the common prefix of two ranges.
auto commonPrefix(alias pred = "a == b", R1, R2)(R1 r1, R2 r2);

/// Returns the common prefix of two ranges.
auto commonPrefix(alias pred, R1, R2)(R1 r1, R2 r2);

/// Returns the common prefix of two ranges.
auto commonPrefix(R1, R2)(R1 r1, R2 r2);

/// Returns the common prefix of two ranges.
auto commonPrefix(R1, R2)(R1 r1, R2 r2);

/// Counts matches of `needle` in `haystack`.
size_t count(alias pred = "a == b", Range, E)(Range haystack, E needle);

/// Counts matches of `needle` in `haystack`.
size_t count(alias pred = "a == b", R1, R2)(R1 haystack, R2 needle);

/// Counts all elements or elements satisfying a predicate in `haystack`.
size_t count(alias pred, R)(R haystack);

/// Counts all elements or elements satisfying a predicate in `haystack`.
size_t count(R)(R haystack);
/// Count the elements preceding the first match. A negative result indicates that the pattern was absent. `countUntil("hello world", "world") == 6`.
auto countUntil(alias pred = "a == b", R, Rs...)(R haystack, Rs needles);
/// Count the elements preceding the first match. A negative result indicates that the pattern was absent. `countUntil("hello world", "world") == 6`.
ptrdiff_t countUntil(alias pred = "a == b", R, N)(R haystack, N needle);
/// Count the elements preceding the first match. A negative result indicates that the pattern was absent. `countUntil("hello world", "world") == 6`.
ptrdiff_t countUntil(alias pred, R)(R haystack);

/// Checks if the given range ends with (one of) the given needle(s). The reciprocal of `startsWith`.
uint endsWith(alias pred = "a == b", Range, Needles...)(Range doesThisEnd, Needles withOneOfThese);

/// Checks if the given range ends with (one of) the given needle(s). The reciprocal of `startsWith`.
bool endsWith(alias pred = "a == b", R1, R2)(R1 doesThisEnd, R2 withThis);

/// Checks if the given range ends with (one of) the given needle(s). The reciprocal of `startsWith`.
bool endsWith(alias pred = "a == b", R, E)(R doesThisEnd, E withThis);

/// Checks if the given range ends with (one of) the given needle(s). The reciprocal of `startsWith`.
bool endsWith(alias pred, R)(R doesThisEnd);
/// Finds `needle` in `haystack` efficiently using the `https://en.wikipedia.org/wiki/Boyer%E2%80%93Moore_string_search_algorithm, Boyer-Moore` method. `arr.find(4) == [4, 4, 4, 4, 5, 6, 9]`.
InputRange find(alias pred, InputRange)(InputRange haystack);
/// Finds `needle` in `haystack` efficiently using the `https://en.wikipedia.org/wiki/Boyer%E2%80%93Moore_string_search_algorithm, Boyer-Moore` method. `arr.find(4) == [4, 4, 4, 4, 5, 6, 9]`.
InputRange find(alias pred = "a == b", InputRange, Element)(InputRange haystack, scope Element needle);
/// Finds `needle` in `haystack` efficiently using the `https://en.wikipedia.org/wiki/Boyer%E2%80%93Moore_string_search_algorithm, Boyer-Moore` method. `arr.find(4) == [4, 4, 4, 4, 5, 6, 9]`.
R1 find(alias pred = "a == b", R1, R2)(R1 haystack, scope R2 needle);

/// Finds `needle` in `haystack` efficiently using the `https://en.wikipedia.org/wiki/Boyer%E2%80%93Moore_string_search_algorithm, Boyer-Moore` method.
RandomAccessRange find(RandomAccessRange, alias pred, InputRange);

/// Advances `r` until it finds the first two adjacent elements `a`, `b` that satisfy `pred(a, b)`. Performs `r.length` evaluations of `pred`.
Range findAdjacent(alias pred = "a == b", Range)(Range r);

/// Searches the given range for an element that matches one of the given choices.
InputRange findAmong(alias pred = "a == b", InputRange, ForwardRange);

/// Finds `needle` in `haystack` and positions `haystack` right after the first occurrence of `needle`.
bool findSkip(alias pred = "a == b", R1, R2)(ref R1 haystack, R2 needle);

/// Finds `needle` in `haystack` and positions `haystack` right after the first occurrence of `needle`.
size_t findSkip(alias pred, R1)(ref R1 haystack);

/// These functions find the first occurrence of `needle` in `haystack` and then split `haystack` as follows.
auto findSplit(alias pred = "a == b", R1, R2)(R1 haystack, R2 needle);
/// Split at the first match. The second range begins with the matched sequence. `[1, 2, 3, 4].findSplitBefore(only(3))[0] == [1, 2]`.
auto findSplitBefore(alias pred = "a == b", R1, R2)(R1 haystack, R2 needle);
/// Split a range at the first match, including the matched sequence in the first part.
auto findSplitAfter(alias pred = "a == b", R1, R2)(R1 haystack, R2 needle);

/// Iterates the passed range and returns the minimal element. A custom mapping function can be passed to `map`. In other languages this is sometimes called `argmin`.
auto minElement(alias map = (a => a), Range)(Range r);

/// Iterates the passed range and returns the minimal element. A custom mapping function can be passed to `map`. In other languages this is sometimes called `argmin`.
auto minElement(alias map = (a => a), Range, RangeElementType = ElementType!Range);

/// Iterates the passed range and returns the maximal element. A custom mapping function can be passed to `map`. In other languages this is sometimes called `argmax`.
auto maxElement(alias map = (a => a), Range)(Range r);

/// Iterates the passed range and returns the maximal element. A custom mapping function can be passed to `map`. In other languages this is sometimes called `argmax`.
auto maxElement(alias map = (a => a), Range, RangeElementType = ElementType!Range);

/// Computes a subrange of `range` starting at the first occurrence of `range`'s minimum (respectively maximum) and with the same ending as `range`, or the empty range if `range` itself is empty.
Range minPos(alias pred = "a < b", Range)(Range range);
/// Return a suffix beginning at the maximal element under the given ordering.
Range maxPos(alias pred = "a < b", Range)(Range range);

/// Computes the index of the first occurrence of `range`'s minimum element.
ptrdiff_t minIndex(alias pred = "a < b", Range)(Range range);

/// Computes the index of the first occurrence of `range`'s maximum element.
ptrdiff_t maxIndex(alias pred = "a < b", Range)(Range range);
/// Test whether the beginning of the input matches the supplied prefix. `ext.any!(e => path.asRelativePath("/foo").startsWith(e)) == false`.
uint startsWith(alias pred = (a, b) => a == b, Range, Needles...)(Range doesThisStart, Needles withOneOfThese);
/// Test whether the beginning of the input matches the supplied prefix. `ext.any!(e => path.asRelativePath("/foo").startsWith(e)) == false`.
bool startsWith(alias pred = "a == b", R1, R2)(R1 doesThisStart, R2 withThis);
/// Test whether the beginning of the input matches the supplied prefix. `ext.any!(e => path.asRelativePath("/foo").startsWith(e)) == false`.
bool startsWith(alias pred = "a == b", R, E)(R doesThisStart, E withThis);
/// Test whether the beginning of the input matches the supplied prefix. `ext.any!(e => path.asRelativePath("/foo").startsWith(e)) == false`.
bool startsWith(alias pred, R)(R doesThisStart);
/// Expose a range that stops when the specified sentinel or predicate is reached.
struct Until(alias pred, Range, Sentinel);
