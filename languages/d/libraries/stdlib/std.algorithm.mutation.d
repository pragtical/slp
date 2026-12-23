import std.algorithm.mutation;

/// `bringToFront` takes two ranges `front` and `back`, which may be of different types. Considering the concatenation of `front` and `back` one unified range, `bringToFront` rotates that unified range such that all elements in `back` are brought to the beginning of the unified range. The relative ordering of elements in `front` and `back`, respectively, remains unchanged.
size_t bringToFront(InputRange, ForwardRange)(InputRange front, ForwardRange back);

/// Copies the content of `source` into `target` and returns the remaining (unfilled) part of `target`.
TargetRange copy(SourceRange, TargetRange)(SourceRange source, TargetRange target);

/// Assigns `value` to each element of input range `range`.
void fill(Range, Value)(auto ref Range range, auto ref Value value);

/// Assigns `value` to each element of input range `range`.
void fill(InputRange, ForwardRange)(InputRange range, ForwardRange filler);

/// Initializes all elements of `range` with their `.init` value. Assumes that the elements of the range are uninitialized.
void initializeAll(Range)(Range range);

/// Initializes all elements of `range` with their `.init` value. Assumes that the elements of the range are uninitialized.
void initializeAll(Range)(Range range);

/// Moves `source` into `target`, via a destructive copy when necessary.
void move(T)(ref T source, ref T target);

/// Moves `source` into `target`, via a destructive copy when necessary.
T move(T)(return scope ref T source);

/// Similar to `move` but assumes `target` is uninitialized. This is more efficient because `source` can be blitted over `target` without destroying or initializing it first.
void moveEmplace(T)(ref T source, ref T target);

/// Calls `move(a, b)` for each element `a` in `src` and the corresponding element `b` in `tgt`, in increasing order.
InputRange2 moveAll(InputRange1, InputRange2)(InputRange1 src, InputRange2 tgt);

/// Similar to `moveAll` but assumes all elements in `tgt` are uninitialized. Uses `moveEmplace` to move elements from `src` over elements from `tgt`.
InputRange2 moveEmplaceAll(InputRange1, InputRange2)(InputRange1 src, InputRange2 tgt);
/// Remove matching elements from the input and return its remaining range. Use the returned length after compaction. `remove(a, 1) == [ 3, 7, 8 ]`.
Range remove(alias pred, SwapStrategy s = SwapStrategy.stable, Range)(Range range);

/// Reverses `r` in-place. Performs `r.length / 2` evaluations of `swap`. UTF sequences consisting of multiple code units are preserved properly.
Range reverse(Range)(Range r);

/// The strip group of functions allow stripping of either leading, trailing, or both leading and trailing elements.
Range strip(Range, E)(Range range, E element);

/// The strip group of functions allow stripping of either leading, trailing, or both leading and trailing elements.
Range strip(alias pred, Range)(Range range);
/// Trim leading or trailing matches respectively while retaining the unmodified part of the string. `" foobar ".stripLeft(' ') == "foobar "`.
Range stripLeft(Range, E)(Range range, E element);
/// Trim leading or trailing matches respectively while retaining the unmodified part of the string. `" foobar ".stripLeft(' ') == "foobar "`.
Range stripLeft(alias pred, Range)(Range range);
/// Trim leading or trailing matches respectively while retaining the unmodified part of the string. `" foobar ".stripRight(' ') == " foobar"`.
Range stripRight(Range, E)(Range range, E element);
/// Trim leading or trailing matches respectively while retaining the unmodified part of the string. `" foobar ".stripRight(' ') == " foobar"`.
Range stripRight(alias pred, Range)(Range range);

/// Swaps `lhs` and `rhs`. The instances `lhs` and `rhs` are moved in memory, without ever calling `opAssign`, nor any other function. `T` need not be assignable at all to be swapped.
void swap(T)(ref T lhs, ref T rhs);

/// Swaps `lhs` and `rhs`. The instances `lhs` and `rhs` are moved in memory, without ever calling `opAssign`, nor any other function. `T` need not be assignable at all to be swapped.
void swap(T)(ref T lhs, ref T rhs);

/// Swaps two elements in-place of a range `r`, specified by their indices `i1` and `i2`.
void swapAt(R)(auto ref R r, size_t i1, size_t i2);

/// Initializes each element of `range` with `value`. Assumes that the elements of the range are uninitialized. This is of interest for structs that define copy constructors (for all other types, `fill` and uninitializedFill are equivalent).
void uninitializedFill(Range, Value)(Range range, Value value);
