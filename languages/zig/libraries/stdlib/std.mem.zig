const std = @import("std");

/// Work with slices and raw memory. Pass the element type explicitly when a generic operation takes a comptime type.
pub const mem = struct {

  /// The standard library currently thoroughly depends on byte size
  /// being 8 bits.  (see the use of u8 throughout allocation code as
  /// the "byte" type.)  Code which depends on this can reference this
  /// declaration.  If we ever try to port the standard library to a
  /// non-8-bit-byte platform, this will allow us to search for things
  /// which need to be updated.
  pub const byte_size_in_bits = 8;

  /// Stored as a power-of-two.
  pub const Alignment = enum {

    /// Call `std.mem.Alignment.toByteUnits(a: Alignment)`. The result type is `usize`.
    pub fn toByteUnits(a: Alignment) usize { unreachable; }

    /// Call `std.mem.Alignment.fromByteUnits(n: usize)`. The result type is `Alignment`.
    pub fn fromByteUnits(n: usize) Alignment { unreachable; }

    /// Call `std.mem.Alignment.fromByteUnitsOptional(maybe_n: ?usize)`. The result type is `?Alignment`.
    pub fn fromByteUnitsOptional(maybe_n: ?usize) ?Alignment { unreachable; }

    /// Call `std.mem.Alignment.of(comptime T: type)`. The result type is `Alignment`.
    pub fn of(comptime T: type) Alignment { unreachable; }

    /// Call `std.mem.Alignment.order(lhs: Alignment, rhs: Alignment)`. The result type is `std.math.Order`.
    pub fn order(lhs: Alignment, rhs: Alignment) std.math.Order { unreachable; }

    /// Call `std.mem.Alignment.compare(lhs: Alignment, op: std.math.CompareOperator, rhs: Alignment)`. The result type is `bool`.
    pub fn compare(lhs: Alignment, op: std.math.CompareOperator, rhs: Alignment) bool { unreachable; }

    /// Call `std.mem.Alignment.max(lhs: Alignment, rhs: Alignment)`. The result type is `Alignment`.
    pub fn max(lhs: Alignment, rhs: Alignment) Alignment { unreachable; }

    /// Call `std.mem.Alignment.min(lhs: Alignment, rhs: Alignment)`. The result type is `Alignment`.
    pub fn min(lhs: Alignment, rhs: Alignment) Alignment { unreachable; }

    /// Return next address with this alignment.
    pub fn forward(a: Alignment, address: usize) usize { unreachable; }

    /// Return previous address with this alignment.
    pub fn backward(a: Alignment, address: usize) usize { unreachable; }

    /// Return whether address is aligned to this amount.
    pub fn check(a: Alignment, address: usize) bool { unreachable; }
  };

  /// Detects and asserts if the std.mem.Allocator interface is violated by the caller
  /// or the allocator.
  pub fn ValidationAllocator(comptime T: type) type { unreachable; }

  /// Wraps an allocator with basic validation checks.
  /// Asserts that allocation sizes are greater than zero and returned pointers have correct alignment.
  pub fn validationWrap(allocator: anytype) ValidationAllocator(@TypeOf(allocator)) { unreachable; }

  /// Copy all of source into dest at position 0.
  /// dest.len must be >= source.len.
  /// If the slices overlap, dest.ptr must be <= src.ptr.
  /// This function is deprecated; use @memmove instead.
  pub fn copyForwards(comptime T: type, dest: []T, source: []const T) void { unreachable; }

  /// Copy all of source into dest at position 0.
  /// dest.len must be >= source.len.
  /// If the slices overlap, dest.ptr must be >= src.ptr.
  /// This function is deprecated; use @memmove instead.
  pub fn copyBackwards(comptime T: type, dest: []T, source: []const T) void { unreachable; }

  /// Copy `source` into `dest`, excluding the sentinel.
  ///
  /// Asserts no overlap. Asserts `dest.len` greater or equal to source len. Returns number of elements copied,
  /// not counting the sentinel.
  pub fn copySentinel(comptime T: type, comptime s: T, dest: []T, source: [*:s]const T) usize { unreachable; }

  /// Copy `source` into `dest`, including the sentinel.
  ///
  /// Asserts no overlap. Asserts `dest.len` greater or equal to source len, including room for the sentinel.
  /// Returns number of elements copied, including the sentinel.
  pub fn copySentinelInclusive(comptime T: type, comptime s: T, dest: []T, source: [*:s]const T) usize { unreachable; }

  /// Generally, Zig users are encouraged to explicitly initialize all fields of a struct explicitly rather than using this function.
  /// However, it is recognized that there are sometimes use cases for initializing all fields to a "zero" value. For example, when
  /// interfacing with a C API where this practice is more common and relied upon. If you are performing code review and see this
  /// function used, examine closely - it may be a code smell.
  /// Zero initializes the type.
  /// This can be used to zero-initialize any type for which it makes sense. Structs will be initialized recursively.
  pub fn zeroes(comptime T: type) T { unreachable; }

  /// Initializes all fields of the struct with their default value, or zero values if no default value is present.
  /// If the field is present in the provided initial values, it will have that value instead.
  /// Structs are initialized recursively.
  pub fn zeroInit(comptime T: type, init: anytype) T { unreachable; }

  /// Sorts a slice in-place using a stable algorithm (maintains relative order of equal elements).
  /// Average time complexity: O(n log n), worst case: O(n log n)
  /// Space complexity: O(log n) for recursive calls
  ///
  /// For slice of primitives with default ordering, consider using `std.sort.block` directly.
  /// For unstable but potentially faster sorting, see `sortUnstable`.
  pub fn sort(comptime T: type, items: []T, context: anytype, comptime lessThanFn: fn (@TypeOf(context), lhs: T, rhs: T) bool) void { unreachable; }

  /// Sorts a slice in-place using an unstable algorithm (does not preserve relative order of equal elements).
  /// Time complexity: O(n) best case, O(n log n) worst case and average case.
  /// Generally faster than stable sort but order of equal elements is undefined.
  ///
  /// Uses pattern-defeating quicksort (PDQ) algorithm which performs well on many data patterns.
  /// For stable sorting that preserves equal element order, use `sort`.
  pub fn sortUnstable(comptime T: type, items: []T, context: anytype, comptime lessThanFn: fn (@TypeOf(context), lhs: T, rhs: T) bool) void { unreachable; }

  /// Stably sort indices from `a` up to but excluding `b`. The context supplies `lessThan(i, j)` and `swap(i, j)` so the data can live outside a slice.
  pub fn sortContext(a: usize, b: usize, context: anytype) void { unreachable; }

  /// Sorts a range [a, b) using an unstable algorithm with custom context.
  /// This is a lower-level interface for sorting that works with indices instead of slices.
  /// Does not preserve relative order of equal elements.
  ///
  /// The context must provide lessThan(a_idx, b_idx) and swap(a_idx, b_idx) methods.
  /// Uses pattern-defeating quicksort (PDQ) algorithm.
  pub fn sortUnstableContext(a: usize, b: usize, context: anytype) void { unreachable; }

  /// Compares two slices of numbers lexicographically. O(n).
  pub fn order(comptime T: type, lhs: []const T, rhs: []const T) math.Order { unreachable; }

  /// Compares two many-item pointers with NUL-termination lexicographically.
  pub fn orderZ(comptime T: type, lhs: [*:0]const T, rhs: [*:0]const T) math.Order { unreachable; }

  /// Compares two many-item pointers with NUL-termination lexicographically until some specified bound.
  pub fn boundedOrderZ(comptime T: type, lhs: [*:0]const T, rhs: [*:0]const T, bound: usize) math.Order { unreachable; }

  /// Returns true if lhs < rhs, false otherwise
  pub fn lessThan(comptime T: type, lhs: []const T, rhs: []const T) bool { unreachable; }

  /// Returns `true` if `lhs < rhs`; `false` otherwise, operating on null-terminated arrays.
  pub fn lessThanZ(comptime T: type, lhs: [*:0]const T, rhs: [*:0]const T) bool { unreachable; }

  /// Returns true if and only if the slices have the same length and all elements
  /// compare true using equality operator.
  pub fn eql(comptime T: type, a: []const T, b: []const T) bool { unreachable; }

  /// Deprecated in favor of `findDiff`.
  pub const indexOfDiff = findDiff;

  /// Compares two slices and returns the index of the first inequality.
  /// Returns null if the slices are equal.
  pub fn findDiff(comptime T: type, a: []const T, b: []const T) ?usize { unreachable; }

  /// Takes a sentinel-terminated pointer and returns a slice, iterating over the
  /// memory to find the sentinel and determine the length.
  /// Pointer attributes such as const are preserved.
  /// `[*c]` pointers are assumed to be non-null and 0-terminated.
  pub fn span(ptr: anytype) Span(@TypeOf(ptr)) { unreachable; }

  /// Takes a pointer to an array, a many-item pointer, or a slice, and returns a
  /// slice of the items up to the first occurrence of `end`.
  /// If `end` is not found, the resulting slice will include all items up to the
  /// input's length or sentinel.
  /// If the pointer type is unbounded (no length or sentinel), `end` will be the
  /// sentinel for the resulting slice.
  /// If the pointer type is sentinel-terminated by `end`, the resulting slice
  /// will also be sentinel-terminated by `end`.
  /// Pointer properties such as mutability and alignment are preserved.
  /// C pointers are assumed to be non-null.
  pub fn sliceTo(ptr: anytype, comptime end: std.meta.Elem(@TypeOf(ptr))) SliceTo(@TypeOf(ptr), end) { unreachable; }

  /// Takes a sentinel-terminated pointer and iterates over the memory to find the
  /// sentinel and determine the length.
  /// `[*c]` pointers are assumed to be non-null and 0-terminated.
  pub fn len(value: anytype) usize { unreachable; }

  /// Deprecated in favor of `findSentinel`.
  pub const indexOfSentinel = findSentinel;

  /// Returns the index of the sentinel value in a sentinel-terminated pointer.
  /// Linear search through memory until the sentinel is found.
  pub fn findSentinel(comptime T: type, comptime sentinel: T, p: [*:sentinel]const T) usize { unreachable; }

  /// Returns true if all elements in a slice are equal to the scalar value provided
  pub fn allEqual(comptime T: type, slice: []const T, scalar: T) bool { unreachable; }

  /// Remove a set of values from the beginning of a slice.
  pub fn trimStart(comptime T: type, slice: []const T, values_to_strip: []const T) []const T { unreachable; }

  /// Remove a set of values from the end of a slice.
  pub fn trimEnd(comptime T: type, slice: []const T, values_to_strip: []const T) []const T { unreachable; }

  /// Remove a set of values from the beginning and end of a slice.
  pub fn trim(comptime T: type, slice: []const T, values_to_strip: []const T) []const T { unreachable; }

  /// Deprecated in favor of `findScalar`.
  pub const indexOfScalar = findScalar;

  /// Linear search for the index of a scalar value inside a slice.
  pub fn findScalar(comptime T: type, slice: []const T, value: T) ?usize { unreachable; }

  /// Deprecated in favor of `findScalarLast`.
  pub const lastIndexOfScalar = findScalarLast;

  /// Linear search for the last index of a scalar value inside a slice.
  pub fn findScalarLast(comptime T: type, slice: []const T, value: T) ?usize { unreachable; }

  /// Deprecated in favor of `findScalarPos`.
  pub const indexOfScalarPos = findScalarPos;

  /// Linear search for the index of a scalar value inside a slice, starting from a given position.
  /// Returns null if the value is not found.
  pub fn findScalarPos(comptime T: type, slice: []const T, start_index: usize, value: T) ?usize { unreachable; }

  /// Deprecated in favor of `findAny`.
  pub const indexOfAny = findAny;

  /// Linear search for the index of any value in the provided list inside a slice.
  /// Returns null if no values are found.
  pub fn findAny(comptime T: type, slice: []const T, values: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `findLastAny`.
  pub const lastIndexOfAny = findLastAny;

  /// Linear search for the last index of any value in the provided list inside a slice.
  /// Returns null if no values are found.
  pub fn findLastAny(comptime T: type, slice: []const T, values: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `findAnyPos`.
  pub const indexOfAnyPos = findAnyPos;

  /// Linear search for the index of any value in the provided list inside a slice, starting from a given position.
  /// Returns null if no values are found.
  pub fn findAnyPos(comptime T: type, slice: []const T, start_index: usize, values: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `findNone`.
  pub const indexOfNone = findNone;

  /// Find the first item in `slice` which is not contained in `values`.
  ///
  /// Comparable to `strspn` in the C standard library.
  pub fn findNone(comptime T: type, slice: []const T, values: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `findLastNone`.
  pub const lastIndexOfNone = findLastNone;

  /// Find the last item in `slice` which is not contained in `values`.
  ///
  /// Like `strspn` in the C standard library, but searches from the end.
  pub fn findLastNone(comptime T: type, slice: []const T, values: []const T) ?usize { unreachable; }

  /// Use `std.mem.indexOfNonePos` from `std.mem`. Defined as `findNonePos`.
  pub const indexOfNonePos = findNonePos;

  /// Find the first item in `slice[start_index..]` which is not contained in `values`.
  /// The returned index will be relative to the start of `slice`, and never less than `start_index`.
  ///
  /// Comparable to `strspn` in the C standard library.
  pub fn findNonePos(comptime T: type, slice: []const T, start_index: usize, values: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `find`.
  pub const indexOf = find;

  /// Search for needle in haystack and return the index of the first occurrence.
  /// Uses Boyer-Moore-Horspool algorithm on large inputs; linear search on small inputs.
  /// Returns null if needle is not found.
  pub fn find(comptime T: type, haystack: []const T, needle: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `findLastLinear`.
  pub const lastIndexOfLinear = findLastLinear;

  /// Find the index in a slice of a sub-slice, searching from the end backwards.
  /// To start looking at a different index, slice the haystack first.
  /// Consider using `lastIndexOf` instead of this, which will automatically use a
  /// more sophisticated algorithm on larger inputs.
  pub fn findLastLinear(comptime T: type, haystack: []const T, needle: []const T) ?usize { unreachable; }

  /// Use `std.mem.indexOfPosLinear` from `std.mem`. Defined as `findPosLinear`.
  pub const indexOfPosLinear = findPosLinear;

  /// Consider using `findPos` instead of this, which will automatically use a
  /// more sophisticated algorithm on larger inputs.
  pub fn findPosLinear(comptime T: type, haystack: []const T, start_index: usize, needle: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `find`.
  pub const lastIndexOf = findLast;

  /// Find the index in a slice of a sub-slice, searching from the end backwards.
  /// To start looking at a different index, slice the haystack first.
  /// Uses the Reverse Boyer-Moore-Horspool algorithm on large inputs;
  /// `lastIndexOfLinear` on small inputs.
  pub fn findLast(comptime T: type, haystack: []const T, needle: []const T) ?usize { unreachable; }

  /// Deprecated in favor of `findPos`.
  pub const indexOfPos = findPos;

  /// Uses Boyer-Moore-Horspool algorithm on large inputs; `findPosLinear` on small inputs.
  pub fn findPos(comptime T: type, haystack: []const T, start_index: usize, needle: []const T) ?usize { unreachable; }

  /// Returns the number of needles inside the haystack
  /// needle.len must be > 0
  /// does not count overlapping needles
  pub fn count(comptime T: type, haystack: []const T, needle: []const T) usize { unreachable; }

  /// Returns the number of times `element` appears in a slice of memory.
  pub fn countScalar(comptime T: type, list: []const T, element: T) usize { unreachable; }

  /// See also: `containsAtLeastScalar`
  pub fn containsAtLeast(comptime T: type, haystack: []const T, expected_count: usize, needle: []const T) bool { unreachable; }

  /// Related:
  /// * `containsAtLeast`
  /// * `countScalar`
  pub fn containsAtLeastScalar(comptime T: type, list: []const T, element: T, minimum: usize) bool { unreachable; }

  /// Reads an integer from memory with size equal to bytes.len.
  /// ReturnType specifies the return type, which must be large enough to store
  /// the result.
  pub fn readVarInt(comptime ReturnType: type, bytes: []const u8, endian: Endian) ReturnType { unreachable; }

  /// Loads an integer from packed memory with provided bit_count, bit_offset, and signedness.
  /// Asserts that T is large enough to store the read value.
  pub fn readVarPackedInt(comptime T: type, bytes: []const u8, bit_offset: usize, bit_count: usize, endian: std.builtin.Endian, signedness: std.builtin.Signedness) T { unreachable; }

  /// Reads an integer from memory with bit count specified by T.
  /// The bit count of T must be evenly divisible by 8.
  /// This function cannot fail and cannot cause undefined behavior.
  pub fn readInt(comptime T: type, buffer: *const [@divExact(@typeInfo(T).int.bits, 8)]u8, endian: Endian) T { unreachable; }

  /// Loads an integer from packed memory.
  /// Asserts that buffer contains at least bit_offset + @bitSizeOf(T) bits.
  pub fn readPackedInt(comptime T: type, bytes: []const u8, bit_offset: usize, endian: Endian) T { unreachable; }

  /// Writes an integer to memory, storing it in twos-complement.
  /// This function always succeeds, has defined behavior for all inputs, but
  /// the integer bit width must be divisible by 8.
  pub fn writeInt(comptime T: type, buffer: *[@divExact(@typeInfo(T).int.bits, 8)]u8, value: T, endian: Endian) void { unreachable; }

  /// Stores an integer to packed memory.
  /// Asserts that buffer contains at least bit_offset + @bitSizeOf(T) bits.
  pub fn writePackedInt(comptime T: type, bytes: []u8, bit_offset: usize, value: T, endian: Endian) void { unreachable; }

  /// Stores an integer to packed memory with provided bit_offset, bit_count, and signedness.
  /// If negative, the written value is sign-extended.
  pub fn writeVarPackedInt(bytes: []u8, bit_offset: usize, bit_count: usize, value: anytype, endian: std.builtin.Endian) void { unreachable; }

  /// Deprecated: use `byteSwap` instead.
  pub const byteSwapAllFields = byteSwap;

  /// Deprecated: use `byteSwapAligned` instead.
  pub const byteSwapAllFieldsAligned = byteSwapAligned;

  /// Reverses the byte order.
  /// Handles structs, unions, arrays, enums, floats, and integers recursively.
  /// The order of extern struct fields and array elements remains unchanged and
  /// will be byte swapped recursively.
  /// Useful for converting between little-endian and big-endian representations.
  pub fn byteSwap(comptime S: type, ptr: *S) void { unreachable; }

  /// Reverses the byte order.
  /// Handles structs, unions, arrays, enums, floats, and integers recursively.
  /// The order of extern struct fields and array elements remains unchanged and
  /// will be byte swapped recursively.
  /// Useful for converting between little-endian and big-endian representations.
  pub fn byteSwapAligned(comptime S: type, comptime a: Alignment, ptr: *align(a.toByteUnits()) S) void { unreachable; }

  /// Reverses the byte order of all elements in a slice.
  /// Handles structs, unions, arrays, enums, floats, and integers recursively.
  /// Useful for converting between little-endian and big-endian representations.
  pub fn byteSwapAllElements(comptime Elem: type, slice: []Elem) void { unreachable; }

  /// Returns an iterator that iterates over the slices of `buffer` that are not
  /// any of the items in `delimiters`.
  ///
  /// `tokenizeAny(u8, "   abc|def ||  ghi  ", " |")` will return slices
  /// for "abc", "def", "ghi", null, in that order.
  ///
  /// If `buffer` is empty, the iterator will return null.
  /// If none of `delimiters` exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  ///
  /// See also: `tokenizeSequence`, `tokenizeScalar`,
  ///           `splitSequence`,`splitAny`, `splitScalar`,
  ///           `splitBackwardsSequence`, `splitBackwardsAny`, and `splitBackwardsScalar`
  pub fn tokenizeAny(comptime T: type, buffer: []const T, delimiters: []const T) TokenIterator(T, .any) { unreachable; }

  /// Returns an iterator that iterates over the slices of `buffer` that are not
  /// the sequence in `delimiter`.
  ///
  /// `tokenizeSequence(u8, "<>abc><def<><>ghi", "<>")` will return slices
  /// for "abc><def", "ghi", null, in that order.
  ///
  /// If `buffer` is empty, the iterator will return null.
  /// If `delimiter` does not exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  /// The delimiter length must not be zero.
  ///
  /// See also: `tokenizeAny`, `tokenizeScalar`,
  ///           `splitSequence`,`splitAny`, and `splitScalar`
  ///           `splitBackwardsSequence`, `splitBackwardsAny`, and `splitBackwardsScalar`
  pub fn tokenizeSequence(comptime T: type, buffer: []const T, delimiter: []const T) TokenIterator(T, .sequence) { unreachable; }

  /// Returns an iterator that iterates over the slices of `buffer` that are not
  /// `delimiter`.
  ///
  /// `tokenizeScalar(u8, "   abc def     ghi  ", ' ')` will return slices
  /// for "abc", "def", "ghi", null, in that order.
  ///
  /// If `buffer` is empty, the iterator will return null.
  /// If `delimiter` does not exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  ///
  /// See also: `tokenizeAny`, `tokenizeSequence`,
  ///           `splitSequence`,`splitAny`, and `splitScalar`
  ///           `splitBackwardsSequence`, `splitBackwardsAny`, and `splitBackwardsScalar`
  pub fn tokenizeScalar(comptime T: type, buffer: []const T, delimiter: T) TokenIterator(T, .scalar) { unreachable; }

  /// Returns an iterator that iterates over the slices of `buffer` that
  /// are separated by the byte sequence in `delimiter`.
  ///
  /// `splitSequence(u8, "abc||def||||ghi", "||")` will return slices
  /// for "abc", "def", "", "ghi", null, in that order.
  ///
  /// If `delimiter` does not exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  /// The delimiter length must not be zero.
  ///
  /// See also: `splitAny`, `splitScalar`, `splitBackwardsSequence`,
  ///           `splitBackwardsAny`,`splitBackwardsScalar`,
  ///           `tokenizeAny`, `tokenizeSequence`, and `tokenizeScalar`.
  pub fn splitSequence(comptime T: type, buffer: []const T, delimiter: []const T) SplitIterator(T, .sequence) { unreachable; }

  /// Returns an iterator that iterates over the slices of `buffer` that
  /// are separated by any item in `delimiters`.
  ///
  /// `splitAny(u8, "abc,def||ghi", "|,")` will return slices
  /// for "abc", "def", "", "ghi", null, in that order.
  ///
  /// If none of `delimiters` exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  ///
  /// See also: `splitSequence`, `splitScalar`, `splitBackwardsSequence`,
  ///           `splitBackwardsAny`,`splitBackwardsScalar`,
  ///           `tokenizeAny`, `tokenizeSequence`, and `tokenizeScalar`.
  pub fn splitAny(comptime T: type, buffer: []const T, delimiters: []const T) SplitIterator(T, .any) { unreachable; }

  /// Returns an iterator that iterates over the slices of `buffer` that
  /// are separated by `delimiter`.
  ///
  /// `splitScalar(u8, "abc|def||ghi", '|')` will return slices
  /// for "abc", "def", "", "ghi", null, in that order.
  ///
  /// If `delimiter` does not exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  ///
  /// See also: `splitSequence`, `splitAny`, `splitBackwardsSequence`,
  ///           `splitBackwardsAny`,`splitBackwardsScalar`,
  ///           `tokenizeAny`, `tokenizeSequence`, and `tokenizeScalar`.
  pub fn splitScalar(comptime T: type, buffer: []const T, delimiter: T) SplitIterator(T, .scalar) { unreachable; }

  /// Returns an iterator that iterates backwards over the slices of `buffer` that
  /// are separated by the sequence in `delimiter`.
  ///
  /// `splitBackwardsSequence(u8, "abc||def||||ghi", "||")` will return slices
  /// for "ghi", "", "def", "abc", null, in that order.
  ///
  /// If `delimiter` does not exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  /// The delimiter length must not be zero.
  ///
  /// See also: `splitBackwardsAny`, `splitBackwardsScalar`,
  ///           `splitSequence`, `splitAny`,`splitScalar`,
  ///           `tokenizeAny`, `tokenizeSequence`, and `tokenizeScalar`.
  pub fn splitBackwardsSequence(comptime T: type, buffer: []const T, delimiter: []const T) SplitBackwardsIterator(T, .sequence) { unreachable; }

  /// Returns an iterator that iterates backwards over the slices of `buffer` that
  /// are separated by any item in `delimiters`.
  ///
  /// `splitBackwardsAny(u8, "abc,def||ghi", "|,")` will return slices
  /// for "ghi", "", "def", "abc", null, in that order.
  ///
  /// If none of `delimiters` exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  ///
  /// See also: `splitBackwardsSequence`, `splitBackwardsScalar`,
  ///           `splitSequence`, `splitAny`,`splitScalar`,
  ///           `tokenizeAny`, `tokenizeSequence`, and `tokenizeScalar`.
  pub fn splitBackwardsAny(comptime T: type, buffer: []const T, delimiters: []const T) SplitBackwardsIterator(T, .any) { unreachable; }

  /// Returns an iterator that iterates backwards over the slices of `buffer` that
  /// are separated by `delimiter`.
  ///
  /// `splitBackwardsScalar(u8, "abc|def||ghi", '|')` will return slices
  /// for "ghi", "", "def", "abc", null, in that order.
  ///
  /// If `delimiter` does not exist in buffer,
  /// the iterator will return `buffer`, null, in that order.
  ///
  /// See also: `splitBackwardsSequence`, `splitBackwardsAny`,
  ///           `splitSequence`, `splitAny`,`splitScalar`,
  ///           `tokenizeAny`, `tokenizeSequence`, and `tokenizeScalar`.
  pub fn splitBackwardsScalar(comptime T: type, buffer: []const T, delimiter: T) SplitBackwardsIterator(T, .scalar) { unreachable; }

  /// Returns an iterator with a sliding window of slices for `buffer`.
  /// The sliding window has length `size` and on every iteration moves
  /// forward by `advance`.
  ///
  /// Extract data for moving average with:
  /// `window(u8, "abcdefg", 3, 1)` will return slices
  /// "abc", "bcd", "cde", "def", "efg", null, in that order.
  ///
  /// Chunk or split every N items with:
  /// `window(u8, "abcdefg", 3, 3)` will return slices
  /// "abc", "def", "g", null, in that order.
  ///
  /// Pick every even index with:
  /// `window(u8, "abcdefg", 1, 2)` will return slices
  /// "a", "c", "e", "g" null, in that order.
  ///
  /// The `size` and `advance` must be not be zero.
  pub fn window(comptime T: type, buffer: []const T, size: usize, advance: usize) WindowIterator(T) { unreachable; }

  /// Iterator type returned by the `window` function for sliding window operations.
  pub fn WindowIterator(comptime T: type) type { unreachable; }

  /// Returns true if haystack starts with needle.
  /// Time complexity: O(needle.len)
  pub fn startsWith(comptime T: type, haystack: []const T, needle: []const T) bool { unreachable; }

  /// Returns true if haystack ends with needle.
  /// Time complexity: O(needle.len)
  pub fn endsWith(comptime T: type, haystack: []const T, needle: []const T) bool { unreachable; }

  /// If `slice` starts with `prefix`, returns the rest of `slice` starting at `prefix.len`.
  pub fn cutPrefix(comptime T: type, slice: []const T, prefix: []const T) ?[]const T { unreachable; }

  /// If `slice` ends with `suffix`, returns `slice` from beginning to start of `suffix`.
  pub fn cutSuffix(comptime T: type, slice: []const T, suffix: []const T) ?[]const T { unreachable; }

  /// Returns slice of `haystack` before and after first occurrence of `needle`,
  /// or `null` if not found.
  ///
  /// See also:
  /// * `cutScalar`
  /// * `split`
  /// * `tokenizeAny`
  pub fn cut(comptime T: type, haystack: []const T, needle: []const T) ?struct { []const T, []const T } { unreachable; }

  /// Returns slice of `haystack` before and after last occurrence of `needle`,
  /// or `null` if not found.
  ///
  /// See also:
  /// * `cut`
  /// * `cutScalarLast`
  pub fn cutLast(comptime T: type, haystack: []const T, needle: []const T) ?struct { []const T, []const T } { unreachable; }

  /// Returns slice of `haystack` before and after first occurrence `needle`, or
  /// `null` if not found.
  ///
  /// See also:
  /// * `cut`
  /// * `splitScalar`
  /// * `tokenizeScalar`
  pub fn cutScalar(comptime T: type, haystack: []const T, needle: T) ?struct { []const T, []const T } { unreachable; }

  /// Returns slice of `haystack` before and after last occurrence of `needle`,
  /// or `null` if not found.
  ///
  /// See also:
  /// * `cut`
  /// * `splitScalar`
  /// * `tokenizeScalar`
  pub fn cutScalarLast(comptime T: type, haystack: []const T, needle: T) ?struct { []const T, []const T } { unreachable; }

  /// Delimiter type for tokenization and splitting operations.
  pub const DelimiterType = enum { sequence, any, scalar };

  /// Iterator type for tokenization operations, skipping empty sequences and delimiter sequences.
  pub fn TokenIterator(comptime T: type, comptime delimiter_type: DelimiterType) type { unreachable; }

  /// Iterator type for splitting operations, including empty sequences between delimiters.
  pub fn SplitIterator(comptime T: type, comptime delimiter_type: DelimiterType) type { unreachable; }

  /// Iterator type for splitting operations from the end backwards, including empty sequences.
  pub fn SplitBackwardsIterator(comptime T: type, comptime delimiter_type: DelimiterType) type { unreachable; }

  /// Naively combines a series of slices with a separator.
  /// Allocates memory for the result, which must be freed by the caller.
  pub fn join(allocator: Allocator, separator: []const u8, slices: []const []const u8) Allocator.Error![]u8 { unreachable; }

  /// Naively combines a series of slices with a separator and null terminator.
  /// Allocates memory for the result, which must be freed by the caller.
  pub fn joinZ(allocator: Allocator, separator: []const u8, slices: []const []const u8) Allocator.Error![:0]u8 { unreachable; }

  /// Copies each T from slices into a new slice that exactly holds all the elements.
  pub fn concat(allocator: Allocator, comptime T: type, slices: []const []const T) Allocator.Error![]T { unreachable; }

  /// Copies each T from slices into a new slice that exactly holds all the elements.
  pub fn concatWithSentinel(allocator: Allocator, comptime T: type, slices: []const []const T, comptime s: T) Allocator.Error![:s]T { unreachable; }

  /// Copies each T from slices into a new slice that exactly holds all the elements as well as the sentinel.
  pub fn concatMaybeSentinel(allocator: Allocator, comptime T: type, slices: []const []const T, comptime s: ?T) Allocator.Error![]T { unreachable; }

  /// Returns the smallest number in a slice. O(n).
  /// `slice` must not be empty.
  pub fn min(comptime T: type, slice: []const T) T { unreachable; }

  /// Returns the largest number in a slice. O(n).
  /// `slice` must not be empty.
  pub fn max(comptime T: type, slice: []const T) T { unreachable; }

  /// Finds the smallest and largest number in a slice. O(n).
  /// Returns an anonymous struct with the fields `min` and `max`.
  /// `slice` must not be empty.
  pub fn minMax(comptime T: type, slice: []const T) struct { T, T } { unreachable; }

  /// Deprecated in favor of `findMin`.
  pub const indexOfMin = findMin;

  /// Returns the index of the smallest number in a slice. O(n).
  /// `slice` must not be empty.
  pub fn findMin(comptime T: type, slice: []const T) usize { unreachable; }

  /// Use `std.mem.indexOfMax` from `std.mem`. Defined as `findMax`.
  pub const indexOfMax = findMax;

  /// Returns the index of the largest number in a slice. O(n).
  /// `slice` must not be empty.
  pub fn findMax(comptime T: type, slice: []const T) usize { unreachable; }

  /// Deprecated in favor of `findMinMax`.
  pub const indexOfMinMax = findMinMax;

  /// Finds the indices of the smallest and largest number in a slice. O(n).
  /// Returns the indices of the smallest and largest numbers in that order.
  /// `slice` must not be empty.
  pub fn findMinMax(comptime T: type, slice: []const T) struct { usize, usize } { unreachable; }

  /// Exchanges contents of two memory locations.
  pub fn swap(comptime T: type, noalias a: *T, noalias b: *T) void { unreachable; }

  /// In-place order reversal of a slice
  pub fn reverse(comptime T: type, items: []T) void { unreachable; }

  /// Returned by `reverseIterator`.
  pub fn ReverseIterator(comptime T: type) type { unreachable; }

  /// Iterates over a slice in reverse.
  pub fn reverseIterator(slice: anytype) ReverseIterator(@TypeOf(slice)) { unreachable; }

  /// In-place rotation of the values in an array ([0 1 2 3] becomes [1 2 3 0] if we rotate by 1)
  /// Assumes 0 <= amount <= items.len
  pub fn rotate(comptime T: type, items: []T, amount: usize) void { unreachable; }

  /// Replace needle with replacement as many times as possible, writing to an output buffer which is assumed to be of
  /// appropriate size. Use replacementSize to calculate an appropriate buffer size.
  /// The `input` and `output` slices must not overlap.
  /// The needle must not be empty.
  /// Returns the number of replacements made.
  pub fn replace(comptime T: type, input: []const T, needle: []const T, replacement: []const T, output: []T) usize { unreachable; }

  /// Replace all occurrences of `match` with `replacement`.
  pub fn replaceScalar(comptime T: type, slice: []T, match: T, replacement: T) void { unreachable; }

  /// Collapse consecutive duplicate elements into one entry.
  pub fn collapseRepeatsLen(comptime T: type, slice: []T, elem: T) usize { unreachable; }

  /// Collapse consecutive duplicate elements into one entry.
  pub fn collapseRepeats(comptime T: type, slice: []T, elem: T) []T { unreachable; }

  /// Calculate the size needed in an output buffer to perform a replacement.
  /// The needle must not be empty.
  pub fn replacementSize(comptime T: type, input: []const T, needle: []const T, replacement: []const T) usize { unreachable; }

  /// Perform a replacement on an allocated buffer of pre-determined size. Caller must free returned memory.
  pub fn replaceOwned(comptime T: type, allocator: Allocator, input: []const T, needle: []const T, replacement: []const T) Allocator.Error![]T { unreachable; }

  /// Converts a little-endian integer to host endianness.
  pub fn littleToNative(comptime T: type, x: T) T { unreachable; }

  /// Converts a big-endian integer to host endianness.
  pub fn bigToNative(comptime T: type, x: T) T { unreachable; }

  /// Converts an integer from specified endianness to host endianness.
  pub fn toNative(comptime T: type, x: T, endianness_of_x: Endian) T { unreachable; }

  /// Converts an integer which has host endianness to the desired endianness.
  pub fn nativeTo(comptime T: type, x: T, desired_endianness: Endian) T { unreachable; }

  /// Converts an integer which has host endianness to little endian.
  pub fn nativeToLittle(comptime T: type, x: T) T { unreachable; }

  /// Converts an integer which has host endianness to big endian.
  pub fn nativeToBig(comptime T: type, x: T) T { unreachable; }

  /// Returns the number of elements that, if added to the given pointer, align it
  /// to a multiple of the given quantity, or `null` if one of the following
  /// conditions is met:
  /// - The aligned pointer would not fit the address space,
  /// - The delta required to align the pointer is not a multiple of the pointee's
  ///   type.
  pub fn alignPointerOffset(ptr: anytype, align_to: usize) ?usize { unreachable; }

  /// Aligns a given pointer value to a specified alignment factor.
  /// Returns an aligned pointer or null if one of the following conditions is
  /// met:
  /// - The aligned pointer would not fit the address space,
  /// - The delta required to align the pointer is not a multiple of the pointee's
  ///   type.
  pub fn alignPointer(ptr: anytype, align_to: usize) ?@TypeOf(ptr) { unreachable; }

  /// Given a pointer to a single item, returns a slice of the underlying bytes, preserving pointer attributes.
  pub fn asBytes(ptr: anytype) AsBytesReturnType(@TypeOf(ptr)) { unreachable; }

  /// Given any value, returns a copy of its bytes in an array.
  pub fn toBytes(value: anytype) [@sizeOf(@TypeOf(value))]u8 { unreachable; }

  /// Given a pointer to an array of bytes, returns a pointer to a value of the specified type
  /// backed by those bytes, preserving pointer attributes.
  pub fn bytesAsValue(comptime T: type, bytes: anytype) BytesAsValueReturnType(T, @TypeOf(bytes)) { unreachable; }

  /// Given a pointer to an array of bytes, returns a value of the specified type backed by a
  /// copy of those bytes.
  pub fn bytesToValue(comptime T: type, bytes: anytype) T { unreachable; }

  /// Given a slice of bytes, returns a slice of the specified type
  /// backed by those bytes, preserving pointer attributes.
  /// If `T` is zero-bytes sized, the returned slice has a len of zero.
  pub fn bytesAsSlice(comptime T: type, bytes: anytype) BytesAsSliceReturnType(T, @TypeOf(bytes)) { unreachable; }

  /// Given a slice, returns a slice of the underlying bytes, preserving pointer attributes.
  pub fn sliceAsBytes(slice: anytype) SliceAsBytesReturnType(@TypeOf(slice)) { unreachable; }

  /// If the provided slice is not sentinel terminated, do nothing and return that slice.
  /// If it is sentinel-terminated, return a non-sentinel-terminated slice with the
  /// length increased by one to include the absorbed sentinel element.
  pub fn absorbSentinel(slice: anytype) AbsorbSentinel(@TypeOf(slice)) { unreachable; }

  /// Round an address down to the next (or current) aligned address.
  /// Unlike `alignForward`, `alignment` can be any positive number, not just a power of 2.
  pub fn alignForwardAnyAlign(comptime T: type, addr: T, alignment: T) T { unreachable; }

  /// Round an address up to the next (or current) aligned address.
  /// The alignment must be a power of 2 and greater than 0.
  /// Asserts that rounding up the address does not cause integer overflow.
  pub fn alignForward(comptime T: type, addr: T, alignment: T) T { unreachable; }

  /// Rounds an address up to the next alignment boundary using log2 representation.
  /// Equivalent to alignForward with alignment = 1 << log2_alignment.
  /// More efficient when alignment is known to be a power of 2.
  pub fn alignForwardLog2(addr: usize, log2_alignment: u8) usize { unreachable; }

  /// Keep a result observable to the optimizer, for example when measuring a calculation in a benchmark.
  pub fn doNotOptimizeAway(val: anytype) void { unreachable; }

  /// Round an address down to the previous (or current) aligned address.
  /// Unlike `alignBackward`, `alignment` can be any positive number, not just a power of 2.
  pub fn alignBackwardAnyAlign(comptime T: type, addr: T, alignment: T) T { unreachable; }

  /// Round an address down to the previous (or current) aligned address.
  /// The alignment must be a power of 2 and greater than 0.
  pub fn alignBackward(comptime T: type, addr: T, alignment: T) T { unreachable; }

  /// Returns whether `alignment` is a valid alignment, meaning it is
  /// a positive power of 2.
  pub fn isValidAlign(alignment: usize) bool { unreachable; }

  /// Returns whether `alignment` is a valid alignment, meaning it is
  /// a positive power of 2.
  pub fn isValidAlignGeneric(comptime T: type, alignment: T) bool { unreachable; }

  /// Returns true if i is aligned to the given alignment.
  /// Works with any positive alignment value, not just powers of 2.
  /// For power-of-2 alignments, `isAligned` is more efficient.
  pub fn isAlignedAnyAlign(i: usize, alignment: usize) bool { unreachable; }

  /// Returns true if addr is aligned to 2^log2_alignment.
  /// More efficient than `isAligned` when alignment is known to be a power of 2.
  /// log2_alignment must be < @bitSizeOf(usize).
  pub fn isAlignedLog2(addr: usize, log2_alignment: u8) bool { unreachable; }

  /// Given an address and an alignment, return true if the address is a multiple of the alignment
  /// The alignment must be a power of 2 and greater than 0.
  pub fn isAligned(addr: usize, alignment: usize) bool { unreachable; }

  /// Generic version of `isAligned` that works with any integer type.
  /// Returns true if addr is aligned to the given alignment.
  /// Alignment must be a power of 2 and greater than 0.
  pub fn isAlignedGeneric(comptime T: type, addr: T, alignment: T) bool { unreachable; }

  /// Returns the largest slice in the given bytes that conforms to the new alignment,
  /// or `null` if the given bytes contain no conforming address.
  pub fn alignInBytes(bytes: []u8, comptime new_alignment: usize) ?[]align(new_alignment) u8 { unreachable; }

  /// Returns the largest sub-slice within the given slice that conforms to the new alignment,
  /// or `null` if the given slice contains no conforming address.
  pub fn alignInSlice(slice: anytype, comptime new_alignment: usize) ?AlignedSlice(@TypeOf(slice), new_alignment) { unreachable; }

  /// Use `std.mem.PrintError` from `std.mem`. See `mem.zig` for the target-specific definition.
  pub const PrintError = undefined;

  /// Render a formatted string into `buffer`. Returns a slice of `buffer`
  /// starting at index 0 containing the result, or `error.NoSpaceLeft` if one or
  /// more bytes were truncated.
  ///
  /// See `std.Io.Writer.print`.
  pub fn print(buffer: []u8, comptime format: []const u8, args: anytype) PrintError![]u8 { unreachable; }

  /// Like `print` but returned slice has the provided sentinel.
  pub fn printSentinel(buffer: []u8, comptime format: []const u8, args: anytype, comptime sentinel: u8) PrintError![:sentinel]u8 { unreachable; }
};
