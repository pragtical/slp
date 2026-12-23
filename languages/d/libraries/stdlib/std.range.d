import std.range;

/// Iterates a bidirectional range backwards. The original range can be accessed by using the `source` property. Applying retro twice to the same range yields the original range.
auto retro(Range)(Range r);

/// Iterates range `r` with stride `n`. If the range is a random-access range, moves by indexing into the range; otherwise, moves by successive calls to `popFront`. Applying stride twice to the same range results in a stride with a step that is the product of the two applications. It is an error for `n` to be 0.
auto stride(Range)(Range r, size_t n);

/// Spans multiple ranges in sequence.
auto chain(Ranges...)(Ranges rs);

/// Choose one of two ranges at runtime depending on a Boolean condition.
auto choose(R1, R2)(bool condition, return scope R1 r1, return scope R2 r2);

/// Choose one of multiple ranges at runtime.
auto chooseAmong(Ranges...)(size_t index, return scope Ranges rs);
/// $(D roundRobin(r1, r2, r3)) yields `r1.front`, then `r2.front`, then `r3.front`, after which it pops off one element from each and continues again from `r1`. For example, if two ranges are involved, it alternately yields elements off the two ranges. `roundRobin` stops after it has consumed all ranges (skipping over the ones that finish early).
auto roundRobin(Rs...)(Rs rs);

/// Iterates a random-access range starting from a given point and progressively extending left and right from that point. If no initial point is given, iteration starts from the middle of the range. Iteration spans the entire range.
auto radial(Range, I)(Range r, I startingIndex);

/// Iterates a random-access range starting from a given point and progressively extending left and right from that point. If no initial point is given, iteration starts from the middle of the range. Iteration spans the entire range.
auto radial(R)(R r);
/// Limit iteration to at most the requested number of elements, stopping earlier when the input ends.
struct Take(Range);

/// Similar to `take`, but assumes that `range` has at least `n` elements.
auto takeExactly(R)(R range, size_t n);
/// Returns a range with at most one element; for example, $(D takeOne([42, 43, 44])) returns a range consisting of the integer $(D 42). Calling `popFront()` off that range renders it empty.
auto takeOne(R)(R source);

/// Returns an empty range which is statically known to be empty and is guaranteed to have `length` and be random access regardless of `R`'s capabilities.
auto takeNone(R)();

/// Creates an empty range from the given range in `1`.
auto takeNone(R)(R range);

/// Return a range advanced to within `_n` elements of the end of `range`.
auto tail(Range)(Range range, size_t n);

/// `drop` is a convenience function which calls `popFrontN, std, range, primitives``(range, n)` and returns `range`. Unlike `popFrontN`, the range argument is passed by copy, not by `ref`.
R drop(R)(R range, size_t n);
/// Return a range with up to the requested number of trailing elements removed. A short input yields an empty range. `[0, 2, 1, 5, 0, 3].dropBack(3) == [0, 2, 1]`.
R dropBack(R)(R range, size_t n);
/// Skip exactly the specified number of elements at the front or back respectively. The input must contain that many elements. `a.dropExactly(2) == [3]`.
R dropExactly(R)(R range, size_t n);
/// Skip exactly the specified number of elements at the front or back respectively. The input must contain that many elements. `a.dropBackExactly(2) == [1]`.
R dropBackExactly(R)(R range, size_t n);

/// `dropOne` is a convenience function which calls `range.popFront()` and returns `range`. Unlike `popFront`, the range argument is passed by copy, not by `ref`.
R dropOne(R)(R range);
/// Return the remaining range after dropping its last element. `a.dropBackOne() == [1, 2]`.
R dropBackOne(R)(R range);

/// Create a range which repeats one value.
struct Repeat(T);

/// Given callable (`isCallable, std,traits`) `fun`, create as a range whose front is defined by successive calls to `fun()`.
auto generate(Fun)(Fun fun);

/// Given callable (`isCallable, std,traits`) `fun`, create as a range whose front is defined by successive calls to `fun()`.
auto generate(alias fun)();

/// Repeats the given forward range ad infinitum. If the original range is infinite (fact that would make `Cycle` the identity application), `Cycle` detects that and aliases itself to the range type itself. That works for non-forward ranges too. If the original range has random access, `Cycle` offers random access and also offers a constructor taking an initial position `index`. `Cycle` works with static arrays in addition to ranges, mostly for performance reasons.
struct Cycle(R);

/// Repeats the given forward range ad infinitum. If the original range is infinite (fact that would make `Cycle` the identity application), `Cycle` detects that and aliases itself to the range type itself. That works for non-forward ranges too. If the original range has random access, `Cycle` offers random access and also offers a constructor taking an initial position `index`. `Cycle` works with static arrays in addition to ranges, mostly for performance reasons.
struct Cycle(R);
/// Repeat the elements of a range indefinitely. Use `take` to bound consumption.
auto cycle(R)(R input);

/// Iterate several ranges in lockstep. The element type is a proxy tuple that allows accessing the current element in the `n`th range by using `e[n]`.
struct Zip(Ranges...);
/// Iterate over several ranges in parallel, yielding a tuple containing one element from each input per step. `zip([1, 2], repeat('a')).array == [tuple(1, 'a'), tuple(2, 'a')]`.
auto zip(Ranges...)(Ranges ranges);
/// Iterate over several ranges in parallel, yielding a tuple containing one element from each input per step. `zip([1, 2], repeat('a')).array == [tuple(1, 'a'), tuple(2, 'a')]`.
auto zip(Ranges...)(StoppingPolicy sp, Ranges ranges);

/// Iterate multiple ranges in lockstep using a `foreach` loop. In contrast to `zip` it allows reference access to its elements. If only a single range is passed in, the `Lockstep` aliases itself away. If the ranges are of different lengths and `s` == `StoppingPolicy.shortest` stop after the shortest range is empty. If the ranges are of different lengths and `s` == `StoppingPolicy.requireSameLength`, throw an exception. `s` may not be `StoppingPolicy.longest`, and passing this will throw an exception.
struct Lockstep(Ranges...);

/// Creates a mathematical sequence given the initial values and a recurrence function that computes the next value from the existing values. The sequence comes in the form of an infinite forward range. The type `Recurrence` itself is seldom used directly; most often, recurrences are obtained by calling the function `recurrence`.
struct Recurrence(alias fun, StateType, size_t stateSize);

/// `Sequence` is similar to `Recurrence` except that iteration is presented in the so-called closed form. This means that the `n`th element in the series is computable directly from the initial values and `n` itself. This implies that the interface offered by `Sequence` is a random-access range, as opposed to the regular `Recurrence`, which only offers forward iteration.
struct Sequence(alias fun, State);
/// Construct a lazy sequence from a recurrence and its initial values.
auto sequence(alias fun, State...)(State args);

/// Creates a range of values that span the given starting and stopping values.
auto iota(B, E, S)(B begin, E end, S step);

/// Creates a range of values that span the given starting and stopping values.
auto iota(B, E)(B begin, E end);

/// Creates a range of values that span the given starting and stopping values.
auto iota(B, E)(B begin, E end);

/// Creates a range of values that span the given starting and stopping values.
auto iota(E)(E end);
/// Creates a range of values that span the given starting and stopping values. `iota(ssize_t.max, 0, -1).length == ssize_t.max`.
auto iota(B, E, S)(B begin, E end, S step);
/// Creates a range of values that span the given starting and stopping values. `iota(ssize_t.max, 0, -1).length == ssize_t.max`.
auto iota(B, E)(B begin, E end);

/// This struct takes two ranges, `source` and `indices`, and creates a view of `source` as if its elements were reordered according to `indices`. `indices` may include only a subset of the elements of `source` and may also repeat elements.
struct Indexed(Source, Indices);

/// This range iterates over fixed-sized chunks of size `chunkSize` of a `source` range.
struct Chunks(Source);

/// This range splits a `source` range into `chunkCount` chunks of approximately equal length. `Source` must be a forward range with known length.
struct EvenChunks(Source);

/// Assemble `values` into a range that carries all its elements in-situ.
auto only(Values...)(return scope Values values);

/// Assemble `values` into a range that carries all its elements in-situ.
auto only()();

/// Iterate over `range` with an attached index variable.
auto enumerate(Enumerator = size_t, Range)(Range range, Enumerator start = 0);
/// Assumes `r` is sorted by predicate `pred` and returns the corresponding $(D SortedRange!(pred, R)) having `r` as support. To check for sorted-ness at cost $(BIGOH n), use $(REF isSorted, std,algorithm,sorting). `is(typeof(assumeSorted(a)) == typeof(assumeSorted(assumeSorted(a))))`.
auto assumeSorted(alias pred = "a < b", R)(R r);

/// Wrapper which effectively makes it possible to pass a range by reference. Both the original range and the RefRange will always have the exact same elements. Any operation done on one will affect the other. So, for instance, if it's passed to a function which would implicitly copy the original range if it were passed to it, the original range is `not` copied but is consumed as if it were a reference type.
struct RefRange(R);
/// Wrap a range by reference so consuming the wrapper advances the original.
auto refRange(R)(R* range);

/// Bitwise adapter over an integral type range. Consumes the range elements bit by bit, from the least significant bit to the most significant bit.
auto bitwise(R)(auto ref R range);

/// Implements a "tee" style pipe, wrapping an input range so that elements of the range can be passed to a provided function or `OutputRange` as they are iterated over. This is useful for printing out intermediate values in a long chain of range code, performing some operation with side-effects on each call to `front` or `popFront`, or diverting the elements of a range into an auxiliary `OutputRange`.
auto tee(Flag!"pipeOnPop" pipeOnPop = Yes.pipeOnPop, R1, R2)(R1 inputRange, R2 outputRange);

/// Implements a "tee" style pipe, wrapping an input range so that elements of the range can be passed to a provided function or `OutputRange` as they are iterated over. This is useful for printing out intermediate values in a long chain of range code, performing some operation with side-effects on each call to `front` or `popFront`, or diverting the elements of a range into an auxiliary `OutputRange`.
auto tee(alias fun, Flag!"pipeOnPop" pipeOnPop = Yes.pipeOnPop, R1)(R1 inputRange);

/// Extends the length of the input range `r` by padding out the start of the range with the element `e`. The element `e` must be of a common type with the element type of the range `r` as defined by `CommonType, std, traits`. If `n` is less than the length of of `r`, then `r` is returned unmodified.
auto padLeft(R, E)(R r, E e, size_t n);

/// Extend the length of the input range `r` by padding out the end of the range with the element `e`. The element `e` must be of a common type with the element type of the range `r` as defined by `CommonType, std, traits`. If `n` is less than the length of of `r`, then the contents of `r` are returned.
auto padRight(R, E)(R r, E e, size_t n);
