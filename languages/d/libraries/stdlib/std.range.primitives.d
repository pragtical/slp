import std.range.primitives;

/// Outputs `e` to `r`. The exact effect is dependent upon the two types. Several cases are accepted, as described below. The code snippets are attempted in order, and the first to compile "wins" and gets evaluated.
void put(R, E)(ref R r, E e);

/// This is a best-effort implementation of `length` for any kind of range.
auto walkLength(Range)(Range range);

/// This is a best-effort implementation of `length` for any kind of range.
auto walkLength(Range)(Range range, const size_t upTo);

/// `popFrontN` eagerly advances `r` itself (not a copy) up to `n` times (by calling `r.popFront`). `popFrontN` takes `r` by `ref`, so it mutates the original range. Completes in `1` steps for ranges that support slicing and have length. Completes in `n` time for all other ranges.
size_t popFrontN(Range)(ref Range r, size_t n);
/// Discard up to the requested number of elements from the end of a bidirectional range.
size_t popBackN(Range)(ref Range r, size_t n);

/// Eagerly advances `r` itself (not a copy) exactly `n` times (by calling `r.popFront`). `popFrontExactly` takes `r` by `ref`, so it mutates the original range. Completes in `1` steps for ranges that support slicing, and have either length or are infinite. Completes in `n` time for all other ranges.
void popFrontExactly(Range)(ref Range r, size_t n);
/// Discard exactly the requested number of trailing elements. The range must contain at least that many.
void popBackExactly(Range)(ref Range r, size_t n);

/// Implements the range interface primitive `popFront` for built-in arrays. Due to the fact that nonmember functions can be called with the first argument using the dot notation, `array.popFront` is equivalent to `popFront(array)`. For `narrow strings`, `popFront` automatically advances to the next `code point`.
void popFront(T)(scope ref inout(T)[] a);

/// Implements the range interface primitive `popFront` for built-in arrays. Due to the fact that nonmember functions can be called with the first argument using the dot notation, `array.popFront` is equivalent to `popFront(array)`. For `narrow strings`, `popFront` automatically advances to the next `code point`.
void popFront(C)(scope ref inout(C)[] str);

/// Implements the range interface primitive `popBack` for built-in arrays. Due to the fact that nonmember functions can be called with the first argument using the dot notation, `array.popBack` is equivalent to `popBack(array)`. For `narrow strings`, `popFront` automatically eliminates the last `code point`.
void popBack(T)(scope ref inout(T)[] a);

/// Implements the range interface primitive `popBack` for built-in arrays. Due to the fact that nonmember functions can be called with the first argument using the dot notation, `array.popBack` is equivalent to `popBack(array)`. For `narrow strings`, `popFront` automatically eliminates the last `code point`.
void popBack(T)(scope ref inout(T)[] a);
