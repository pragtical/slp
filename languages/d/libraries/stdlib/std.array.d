import std.array;

/// Creates an associative array from a range of key/value tuples.
auto assocArray(Range)(Range r);

/// Creates an associative array from a range of keys and a range of values.
auto assocArray(Keys, Values)(Keys keys, Values values);

/// Construct a range iterating over an associative array by key/value tuples.
auto byPair(AA)(AA aa);

/// Returns a new array of type `T` allocated on the garbage collected heap without initializing its elements. This can be a useful optimization if every element will be immediately initialized. `T` may be a multidimensional array. In this case sizes may be specified for any number of dimensions from 0 to the number in `T`.
auto uninitializedArray(T, I...)(I sizes);

/// Returns a new array of type `T` allocated on the garbage collected heap without initializing its elements. This can be a useful optimization if every element will be immediately initialized. `T` may be a multidimensional array. In this case sizes may be specified for any number of dimensions from 0 to the number in `T`.
auto uninitializedArray(T, I...)(I sizes);

/// Returns a new array of type `T` allocated on the garbage collected heap.
auto minimallyInitializedArray(T, I...)(I sizes);

/// Inserts `stuff` (which must be an input range or any number of implicitly convertible items) in `array` at position `pos`.
void insertInPlace(T, U...)(ref T[] array, size_t pos, U stuff);

/// Inserts `stuff` (which must be an input range or any number of implicitly convertible items) in `array` at position `pos`.
void insertInPlace(T, U...)(ref T[] array, size_t pos, U stuff);

/// Eagerly splits `range` into an array, using `sep` as the delimiter.
S[] split(S)(S s);

/// Eagerly splits `range` into an array, using `sep` as the delimiter.
auto split(Range, Separator)(Range range, Separator sep);

/// Eagerly splits `range` into an array, using `sep` as the delimiter.
auto split(alias isTerminator, Range)(Range range);

/// Replace occurrences of `from` with `to` in `subject` in a new array.
E[] replace(E, R1, R2)(E[] subject, R1 from, R2 to);

/// Replace occurrences of `from` with `to` in `subject` in a new array. `changed` counts how many replacements took place.
E[] replace(E, R1, R2)(E[] subject, R1 from, R2 to, ref size_t changed);

/// Replace occurrences of `from` with `to` in `subject` and output the result into `sink`.
void replaceInto(E, Sink, R1, R2)(Sink sink, E[] subject, R1 from, R2 to);

/// Replace occurrences of `from` with `to` in `subject` and output the result into `sink`. `changed` counts how many replacements took place.
void replaceInto(E, Sink, R1, R2)(Sink sink, E[] subject, R1 from, R2 to, ref size_t changed);

/// Replaces elements from `array` with indices ranging from `from` (inclusive) to `to` (exclusive) with the range `stuff`.
T[] replace(T, Range)(T[] subject, size_t from, size_t to, Range stuff);

/// Replaces elements from `array` with indices ranging from `from` (inclusive) to `to` (exclusive) with the range `stuff`. Expands or shrinks the array as needed.
void replaceInPlace(T, Range)(ref T[] array, size_t from, size_t to, Range stuff);

/// Replaces the first occurrence of `from` with `to` in `subject`.
E[] replaceFirst(E, R1, R2)(E[] subject, R1 from, R2 to);

/// Replaces the last occurrence of `from` with `to` in `subject`.
E[] replaceLast(E, R1, R2)(E[] subject, R1 from , R2 to);

/// Implements an output range that appends data to an array. This is recommended over `array ~= data` when appending many elements because it is more efficient. `Appender` maintains its own array metadata locally, so it can avoid the `spec/arrays, capacity-reserve, performance hit of looking up slice `capacity`` for each append.
struct Appender(A);

/// A version of `Appender` that can update an array in-place. It forwards all calls to an underlying appender implementation. Any calls made to the appender also update the pointer to the original array passed in.
struct RefAppender(A);

/// Constructs a static array from a range. When `a.length` is not known at compile time, the number of elements must be given as a template argument (e.g. `myrange.staticArray!2`). Size and type can be combined, if the source range elements are implicitly convertible to the requested element type (eg: `2.iota.staticArray!(long[2])`).
auto staticArray(size_t n, T)(scope T a);

/// Constructs a static array from a range. When `a.length` is not known at compile time, the number of elements must be given as a template argument (e.g. `myrange.staticArray!2`). Size and type can be combined, if the source range elements are implicitly convertible to the requested element type (eg: `2.iota.staticArray!(long[2])`).
auto staticArray(size_t n, T)(scope T a, out size_t rangeLength);

/// Constructs a static array from a range. When `a.length` is not known at compile time, the number of elements must be given as a template argument (e.g. `myrange.staticArray!2`). Size and type can be combined, if the source range elements are implicitly convertible to the requested element type (eg: `2.iota.staticArray!(long[2])`).
auto staticArray(Un : U[n], U, size_t n, T)(scope T a);

/// Constructs a static array from a range. When `a.length` is not known at compile time, the number of elements must be given as a template argument (e.g. `myrange.staticArray!2`). Size and type can be combined, if the source range elements are implicitly convertible to the requested element type (eg: `2.iota.staticArray!(long[2])`).
auto staticArray(Un : U[n], U, size_t n, T)(scope T a, out size_t rangeLength);

/// Constructs a static array from a range. When `a.length` is not known at compile time, the number of elements must be given as a template argument (e.g. `myrange.staticArray!2`). Size and type can be combined, if the source range elements are implicitly convertible to the requested element type (eg: `2.iota.staticArray!(long[2])`).
auto staticArray(alias a)();

/// Constructs a static array from a range. When `a.length` is not known at compile time, the number of elements must be given as a template argument (e.g. `myrange.staticArray!2`). Size and type can be combined, if the source range elements are implicitly convertible to the requested element type (eg: `2.iota.staticArray!(long[2])`).
auto staticArray(U, alias a)();
