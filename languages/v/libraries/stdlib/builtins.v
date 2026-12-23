// error_sentinel is a reusable, allocation-free `IError` for hot "not found"/stateless
// error paths. Unlike `error('...')`, which heap-allocates a fresh `MessageError` on every
// call, `error_sentinel` is a single cached const (mirroring how `none` works for `?T`),
// so `return error_sentinel` from a `!T` function avoids the per-call allocation.
// Use it when the caller discards the error (e.g. `x() or { ... }`) and the specific
// message is not needed; its `.msg()` is just `'error'`.
// Example: find := fn (x int) !int { if x < 0 { return error_sentinel } return x }; assert find(-1) or { -1 } == -1
pub const error_sentinel
// Max i16 in `builtins`, defined as `i16(32767)`.
pub const max_i16
// Max i32 in `builtins`, defined as `i32(2147483647)`.
pub const max_i32
// Max i64 in `builtins`, defined as `i64(9223372036854775807)`.
pub const max_i64
// Max i8 in `builtins`, defined as `i8(127)`.
pub const max_i8
// Max int constant used by `builtins`. Refer to the named constant so the value follows the selected target.
pub const max_int
// Max u16 in `builtins`, defined as `u16(65535)`.
pub const max_u16
// Max u32 in `builtins`, defined as `u32(4294967295)`.
pub const max_u32
// Max u64 in `builtins`, defined as `u64(18446744073709551615)`.
pub const max_u64
// Max u8 in `builtins`, defined as `u8(255)`.
pub const max_u8
// Min i16 in `builtins`, defined as `i16(-32768)`.
pub const min_i16
// Min i32 in `builtins`, defined as `i32(-2147483648)`.
pub const min_i32

// -9223372036854775808 is wrong, because C compilers parse literal values
// without sign first, and 9223372036854775808 overflows i64, hence the
// consecutive subtraction by 1
pub const min_i64
// Min i8 in `builtins`, defined as `i8(-128)`.
pub const min_i8

// Portable C (`-os cross`) leaves the width of `int` to the C compiler's target.
pub const min_int
// Min u16 in `builtins`, defined as `u16(0)`.
pub const min_u16
// Min u32 in `builtins`, defined as `u32(0)`.
pub const min_u32
// Min u64 in `builtins`, defined as `u64(0)`.
pub const min_u64
// Min u8 in `builtins`, defined as `u8(0)`.
pub const min_u8
// Si g32 code in `builtins`, defined as `'0xfe0e'`.
pub const si_g32_code
// Si g64 code in `builtins`, defined as `'0xfe0f'`.
pub const si_g64_code

// The consts here are utilities for the compiler's "auto_str_methods.v".
// They are used to substitute old _STR calls.
// FIXME: this const is not released from memory => use a precalculated string const for now.
// si_s_code = "0x" + int(StrIntpType.si_s).hex() // code for a simple string.
pub const si_s_code
// Select one of the array flags alternatives in `builtins`. Use the named variants when matching a value.
pub enum ArrayFlags
// Select one of the attribute kind alternatives in `builtins`. Use the named variants when matching a value.
pub enum AttributeKind

// ChanState describes the result of an attempted channel transaction.
pub enum ChanState

// StrIntpType is an enumeration of all the supported format types (max 32 types).
pub enum StrIntpType
// Return the numeric code associated with this error.
pub fn (s Error) code() int
// Return the error message for display or logging. Use the error type for programmatic handling.
pub fn (s Error) msg() string
// Release the storage owned by this instance. Discard outstanding views into its data before freeing it.
pub fn (s IError) free()

// str returns the message of IError.
pub fn (s IError) str() string

// next returns the next rune from the input stream.
pub fn (s InputRuneIterator) next() ?rune

// code returns only the code of MessageError.
pub fn (s MessageError) code() int
// Release the storage owned by this instance. Discard outstanding views into its data before freeing it.
pub fn (s MessageError) free()

// msg returns only the message of MessageError.
pub fn (s MessageError) msg() string

// str returns both the .msg and .code of MessageError, when .code is != 0 .
pub fn (s MessageError) str() string

// next is the method that will be called for each iteration in `for r in s.runes_iterator() {` .
pub fn (s RunesIterator) next() ?rune
// Delete using the `builtins` API. Use `SortedMap.delete` with the sorted map state.
pub fn (s SortedMap) delete(key string)
// Release the storage owned by this instance. Discard outstanding views into its data before freeing it.
pub fn (s SortedMap) free()
// Keys using the `builtins` API. Use `SortedMap.keys` with the sorted map state.
pub fn (s SortedMap) keys() []string
// Return a printable representation of the value, as used by string interpolation.
pub fn (s StrIntpType) str() string

// free frees the memory occupied by the assertion meta data. It is called automatically by
// the code, that V's test framework generates, after all other callbacks have been called.
pub fn (s VAssertMetaInfo) free()

// all tests whether all elements in the array pass the test.
// Ignore the function signature. `all` does not take an actual callback. Rather, it
// takes an `it` expression.
// It returns `false` if any element fails the test. Otherwise,
// it returns `true`. It doesn't modify the array.
//
// Example: a := [3,5,7,9]; assert a.all(it % 2 == 1) // will return true if every element is odd
pub fn (s array) all(predicate fn (voidptr) bool) bool

// any tests whether at least one element in the array passes the test.
// Ignore the function signature. `any` does not take an actual callback. Rather, it
// takes an `it` expression.
// It returns `true` if it finds an element passing the test. Otherwise,
// it returns `false`. It doesn't modify the array.
//
// Example: a := [2,3,4]; assert a.any(it % 2 == 1) // 3 is odd, so this will pass
// Example: struct Named { name string }; a := [Named{'Bob'}, Named{'Bilbo'}]; assert a.any(it.name == 'Bob') // the first element will match
pub fn (s array) any(predicate fn (voidptr) bool) bool

// clear clears the array without deallocating the allocated data.
// It does it by setting the array length to `0`
// Example: mut a := [1,2]; a.clear(); assert a.len == 0
pub fn (s array) clear()

// clone returns an independent copy of a given array.
// this will be overwritten by `cgen` with an appropriate call to `.clone_to_depth()`
// However the `checker` needs it here.
pub fn (s array) clone() array

// recursively clone given array - `unsafe` when called directly because depth is not checked
pub fn (s array) clone_to_depth(depth int) array

// contains determines whether an array includes a certain value among its elements.
// It will return `true` if the array contains an element with this value.
// It is similar to `.any` but does not take an `it` expression.
//
// Example: assert [1, 2, 3].contains(4) == false
pub fn (s array) contains(value voidptr) bool

// count counts how many elements in array pass the test.
// Ignore the function signature. `count` does not take an actual callback. Rather, it
// takes an `it` expression.
//
// Example: a := [10,3,5,7]; assert a.count(it % 2 == 1) == 3 // will return how many elements are odd
pub fn (s array) count(predicate fn (voidptr) bool) int

// delete deletes array element at index `i`, preserving element order.
// For unique arrays, it shifts elements left in-place, preserves spare
// capacity, and clears the obsolete tail slot.
// If the backing buffer is shared with slices, delete creates a detached
// array, so existing slices keep their view of the old contents.
//
// Example:
// ```v
// mut a := ['0', '1', '2', '3', '4', '5']
// a.delete(1) // a is now ['0', '2', '3', '4', '5']
// ```
pub fn (s array) delete(i int)

// delete_last efficiently deletes the last element of the array.
// It does it simply by reducing the length of the array by 1.
// If the array is empty, this will panic.
// For unique arrays, it also clears the obsolete tail slot.
// See also: [trim](#array.trim)
pub fn (s array) delete_last()

// delete_many deletes `size` elements beginning with index `i`
// For unique arrays, it shifts elements left in-place, preserves spare
// capacity, and clears the obsolete tail range.
// If the backing buffer is shared with slices, delete_many creates a
// detached array, so existing slices keep their view of the old contents.
//
// Example:
// ```v
// mut a := [1, 2, 3, 4, 5, 6, 7, 8, 9]
// b := unsafe { a[..9] } // creates a `slice` of `a`, not a clone
// a.delete_many(4, 3) // replaces `a` with a modified clone
// dump(a) // a: [1, 2, 3, 4, 8, 9] // `a` is now different
// dump(b) // b: [1, 2, 3, 4, 5, 6, 7, 8, 9] // `b` is still the same
// ```
pub fn (s array) delete_many(i int, size int)

// drop advances the array past the first `num` elements whilst preserving spare capacity.
// If `num` is greater than `len` the array will be emptied.
// Example:
// ```v
// mut a := [1,2]
// a << 3
// a.drop(2)
// assert a == [3]
// assert a.cap > a.len
// ```
pub fn (s array) drop(num int)

// ensure_cap increases the `cap` of an array to the required value, if needed.
// It does so by copying the data to a new memory location (creating a clone),
// unless `a.cap` is already large enough.
pub fn (s array) ensure_cap(required int)

// filter creates a new array with all elements that pass the test.
// Ignore the function signature. `filter` does not take an actual callback. Rather, it
// takes an `it` expression.
//
// Certain array functions (`filter` `any` `all`) support a simplified
// domain-specific-language by the backend compiler to make these operations
// more idiomatic to V. These functions are described here, but their implementation
// is compiler specific.
//
// Each function takes a boolean test expression as its single argument.
// These test expressions may use `it` as a pointer to a single element at a time.
//
// Example: a := [10,20,30,3,5,99]; assert a.filter(it < 5) == [3] // create an array of elements less than 5
// Example: a := [10,20,30,3,5,99]; assert a.filter(it % 2 == 1) == [3,5,99] // create an array of only odd elements
// Example: struct Named { name string }; a := [Named{'Abc'}, Named{'Bcd'}, Named{'Az'}]; assert a.filter(it.name[0] == `A`).len == 2
pub fn (s array) filter(predicate fn (voidptr) bool) array

// first returns the first element of the `array`.
// If the `array` is empty, this will panic.
// However, `a[0]` returns an error object
// so it can be handled with an `or` block.
pub fn (s array) first() voidptr

// free frees all memory occupied by the array.
pub fn (s array) free()

// grow_cap grows the array's capacity by `amount` elements.
// Internally, it does this by copying the entire array to
// a new memory location (creating a clone).
pub fn (s array) grow_cap(amount int)

// grow_len ensures that an array has a.len + amount of length
// Internally, it does this by copying the entire array to
// a new memory location (creating a clone) unless the array.cap
// is already large enough.
pub fn (s array) grow_len(amount int)

// index returns the first index at which a given element can be found in the array or `-1` if the value is not found.
pub fn (s array) index(value voidptr) int

// insert inserts a value in the array at index `i` and increases
// the index of subsequent elements by 1.
//
// This function is type-aware and can insert items of the same
// or lower dimensionality as the original array. That is, if
// the original array is `[]int`, then the insert `val` may be
// `int` or `[]int`. If the original array is `[][]int`, then `val`
// may be `[]int` or `[][]int`. Consider the examples.
//
// Example:
// ```v
// mut a := [1, 2, 4]
// a.insert(2, 3)          // a now is [1, 2, 3, 4]
// mut b := [3, 4]
// b.insert(0, [1, 2])     // b now is [1, 2, 3, 4]
// mut c := [[3, 4]]
// c.insert(0, [1, 2])     // c now is [[1, 2], [3, 4]]
// ```
pub fn (s array) insert(i int, val voidptr)

// last returns the last element of the `array`.
// If the `array` is empty, this will panic.
pub fn (s array) last() voidptr

// last_index returns the last index at which a given element can be found in the array or `-1` if the value is not found.
pub fn (s array) last_index(value voidptr) int

// map creates a new array populated with the results of calling a provided function
// on every element in the calling array.
// It also accepts an `it` expression.
//
// Example:
// ```v
// words := ['hello', 'world']
// r1 := words.map(it.to_upper())
// assert r1 == ['HELLO', 'WORLD']
//
// // map can also accept anonymous functions
// r2 := words.map(fn (w string) string {
// 	return w.to_upper()
// })
// assert r2 == ['HELLO', 'WORLD']
// ```
pub fn (s array) map(callback fn (voidptr) voidptr) array

// pointers returns a new array, where each element
// is the address of the corresponding element in the array.
pub fn (s array) pointers() []voidptr

// pop returns the last element of the array, and removes it.
// If the `array` is empty, this will panic.
// NOTE: this function reduces the length of the given array,
// but arrays sliced from this one will not change. They still
// retain their "view" of the underlying memory.
//
// Example:
// ```v
// mut a := [1, 2, 3, 4, 5, 6, 7, 8, 9]
// b := unsafe{ a[..9] } // creates a "view" (also called a slice) into the same memory
// c := a.pop()
// assert c == 9
// a[1] = 5
// dump(a) // a: [1, 5, 3, 4, 5, 6, 7, 8]
// dump(b) // b: [1, 5, 3, 4, 5, 6, 7, 8, 9]
// assert a.len == 8
// assert b.len == 9
// ```
pub fn (s array) pop() voidptr

// pop_left returns the first element of the array and removes it by advancing the data pointer.
// If the `array` is empty, this will panic.
// NOTE: This function:
//   - Reduces both length and capacity by 1
//   - Advances the underlying data pointer by one element
//   - Leaves subsequent elements in-place (no memory copying)
// Sliced views will retain access to the original first element position,
// which is now detached from the array's active memory range.
//
// Example:
// ```v
// mut a := [1, 2, 3, 4, 5]
// b := unsafe { a[..5] } // full slice view
// first := a.pop_left()
//
// // Array now starts from second element
// dump(a) // a: [2, 3, 4, 5]
// assert a.len == 4
// assert a.cap == 4
//
// // Slice retains original memory layout
// dump(b) // b: [1, 2, 3, 4, 5]
// assert b.len == 5
//
// assert first == 1
//
// // Modifications affect both array and slice views
// a[0] = 99
// assert b[1] == 99  // changed in both
// ```
pub fn (s array) pop_left() voidptr

// prepend prepends one or more elements to an array.
// It is shorthand for `.insert(0, val)`
pub fn (s array) prepend(val voidptr)

// push_many implements the functionality for pushing another array.
// `val` is array.data and user facing usage is `a << [1,2,3]`
pub fn (s array) push_many(val voidptr, size int)

// repeat returns a new array with the given array elements repeated given times.
// `cgen` will replace this with an appropriate call to `repeat_to_depth()`
//
// This is a dummy placeholder that will be overridden by `cgen` with an appropriate
// call to `repeat_to_depth()`. However the `checker` needs it here.
pub fn (s array) repeat(count int) array

// repeat_to_depth is an unsafe version of `repeat()` that handles
// multi-dimensional arrays.
//
// It is `unsafe` to call directly because `depth` is not checked
pub fn (s array) repeat_to_depth(count int, depth int) array

// reset quickly sets the bytes of all elements of the array to 0.
// Useful mainly for numeric arrays. Note, that calling reset()
// is not safe, when your array contains more complex elements,
// like structs, maps, pointers etc, since setting them to 0,
// can later lead to hard to find bugs.
pub fn (s array) reset()

// reverse returns a new array with the elements of the original array in reverse order.
pub fn (s array) reverse() array

// reverse_in_place reverses existing array data, modifying original array.
pub fn (s array) reverse_in_place()

// sort sorts the array in place.
// Ignore the function signature. Passing a callback to `.sort` is not supported
// for now. Consider using the `.sort_with_compare` method if you need it.
//
// sort can take a boolean test expression as its single argument.
// The expression uses 2 'magic' variables `a` and `b` as pointers to the two elements
// being compared.
// Equal elements keep their original relative order.
// Without an argument, the order is ascending by `<`; float NaNs, which `<` cannot
// order, come last, in their original relative order. A test expression is used
// as given, so `sort(a < b)` does not order floats around a NaN.
//
// Example: mut aa := [5,2,1,10]; aa.sort(); assert aa == [1,2,5,10] // will sort the array in ascending order
// Example: mut aa := [5,2,1,10]; aa.sort(b < a); assert aa == [10,5,2,1] // will sort the array in descending order
// Example: struct Named { name string }; mut aa := [Named{'Abc'}, Named{'Xyz'}]; aa.sort(b.name < a.name); assert aa.map(it.name) == ['Xyz','Abc'] // will sort descending by the .name field
pub fn (s array) sort(callback fn (voidptr, voidptr) int)

// sort_with_compare sorts the array in-place using the results of the
// given function to determine sort order.
//
// The function should return one of three values:
// - `-1` when `a` should come before `b` ( `a < b` )
// - `1`  when `b` should come before `a` ( `b < a` )
// - `0`  when the order cannot be determined ( `a == b` )
// Returning `0` keeps equal elements in their original relative order.
//
// Example:
// ```v
// mut a := ['hi', '1', '5', '3']
// a.sort_with_compare(fn (a &string, b &string) int {
// 		if a < b {
// 			return -1
// 		}
// 		if a > b {
// 			return 1
// 		}
// 		return 0
// })
// assert a == ['1', '3', '5', 'hi']
// ```
pub fn (s array) sort_with_compare(callback FnSortCB)

// sorted returns a sorted copy of the original array. The original array is *NOT* modified.
// See also .sort() .
// Equal elements keep their original relative order.
// Without an argument, float NaNs come last, as in .sort() .
// Example: assert [9,1,6,3,9].sorted() == [1,3,6,9,9]
// Example: assert [9,1,6,3,9].sorted(b < a) == [9,9,6,3,1]
pub fn (s array) sorted(callback fn (voidptr, voidptr) int) array

// sorted_with_compare sorts a clone of the array. The original array is not modified.
// It uses the results of the given function to determine sort order.
// See also .sort_with_compare()
// Equal elements keep their original relative order.
pub fn (s array) sorted_with_compare(callback FnSortCB) array

// trim trims the array length to `index` without modifying the allocated data.
// If `index` is greater than `len` nothing will be changed.
// Example: mut a := [1,2,3,4]; a.trim(3); assert a.len == 3
pub fn (s array) trim(index int)

// str returns the value of the `bool` as a `string`.
// Example: assert (2 > 1).str() == 'true'
pub fn (s bool) str() string

// str returns the value of the `byteptr` as a '0x'-prefixed hexadecimal `string`.
// Note that the output after '0x' is ***not*** zero padded.
pub fn (s byteptr) str() string

// byteptr.vbytes() - makes a V []u8 structure from a C style memory buffer. Note: the data is reused, NOT copied!
pub fn (s byteptr) vbytes(len int) []u8

// vstring converts a C style string to a V string. Note: the string data is reused, NOT copied.
// strings returned from this function will be normal V strings beside that (i.e. they would be
// freed by V's -autofree mechanism, when they are no longer used).
pub fn (s byteptr) vstring() string

// vstring_literal converts a C style string to a V string.
// Note: the string data is reused, NOT copied.
// NB2: unlike vstring, vstring_literal will mark the string
// as a literal, so it will not be freed by autofree.
// This is suitable for readonly strings, C string literals etc,
// that can be read by the V program, but that should not be
// managed by it, for example `os.args` is implemented using it.
pub fn (s byteptr) vstring_literal() string

// vstring_with_len converts a C style string to a V string.
// Note: the string data is reused, NOT copied.
pub fn (s byteptr) vstring_literal_with_len(len int) string

// vstring_with_len converts a C style string to a V string.
// Note: the string data is reused, NOT copied.
pub fn (s byteptr) vstring_with_len(len int) string

// close closes the channel for further push transactions.
// closed channels cannot be pushed to, and after the buffer is drained
// `<-ch or {}` and `<-ch?` use `err` or default to `channel closed`.
pub fn (s chan) close(err ...IError)

// try_pop returns `ChanState.success` if an object is popped from the channel.
// try_pop effectively pops from the channel without waiting for objects to become available.
// Both the test and pop transaction is done atomically.
// Pass the destination as `mut`: `ch.try_pop(mut value)`, not `ch.try_pop(&value)`.
pub fn (s chan) try_pop(obj voidptr) ChanState

// try_push returns `ChanState.success` if the object is pushed to the channel.
// try_push effectively both push and test if the transaction `ch <- a` succeeded.
// Both the test and push transaction is done atomically.
pub fn (s chan) try_push(obj voidptr) ChanState

// hex returns a hexadecimal representation of `c` (as an 8 bit unsigned number).
// The output is zero padded for values below 16.
// Example: assert char(`A`).hex() == '41'
// Example: assert char(`Z`).hex() == '5a'
// Example: assert char(` `).hex() == '20'
pub fn (s char) hex() string

// str returns a string with the address stored in the pointer cptr.
pub fn (s char) str() string

// vstring converts a C style string to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// Strings returned from this function will be normal V strings beside that,
// (i.e. they would be freed by V's -autofree mechanism, when they are
// no longer used).
// Note: instead of `&u8(a.data).vstring()`, use `tos_clone(&u8(a.data))`.
// See also `tos_clone`.
pub fn (s char) vstring() string

// vstring_literal converts a C style string char* pointer to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// See also `byteptr.vstring_literal` for more details.
// See also `tos_clone`.
pub fn (s char) vstring_literal() string

// vstring_literal_with_len converts a C style string char* pointer,
// to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// This method has lower overhead compared to .vstring_literal(), since it
// does not need to calculate the length of the 0 terminated string.
// See also `tos_clone`.
pub fn (s char) vstring_literal_with_len(len int) string

// vstring_with_len converts a C style 0 terminated string to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// This method has lower overhead compared to .vstring(), since it
// does not calculate the length of the 0 terminated string.
// See also `tos_clone`.
pub fn (s char) vstring_with_len(len int) string

// str returns the value of the `charptr` as a '0x'-prefixed hexadecimal `string`.
// Note that the output after '0x' is ***not*** zero padded.
pub fn (s charptr) str() string

// vstring converts C char* to V string.
// Note: the string data is reused, NOT copied.
pub fn (s charptr) vstring() string

// vstring_literal converts C char* to V string.
// See also vstring_literal defined on byteptr for more details.
// Note: the string data is reused, NOT copied.
pub fn (s charptr) vstring_literal() string

// vstring_literal_with_len converts C char* to V string.
// See also vstring_literal_with_len defined on byteptr.
// Note: the string data is reused, NOT copied.
pub fn (s charptr) vstring_literal_with_len(len int) string

// vstring_with_len converts C char* to V string.
// Note: the string data is reused, NOT copied.
pub fn (s charptr) vstring_with_len(len int) string

// eq_epsilon returns true if the `f32` is equal to input `b`.
// using an epsilon of typically 1E-5 or higher (backend/compiler dependent).
// Example: assert f32(2.0).eq_epsilon(2.0)
pub fn (s f32) eq_epsilon(b f32) bool

// str returns a `f32` as `string` in suitable notation.
pub fn (s f32) str() string

// strg return a `f32` as `string` in "g" printf format
pub fn (s f32) strg() string

// strlong returns a decimal notation of the `f32` as a `string`.
pub fn (s f32) strlong() string

// strsci returns the `f32` as a `string` in scientific notation with `digit_num` decimals displayed, max 8 digits.
// Example: assert f32(1.234).strsci(3) == '1.234e+00'
pub fn (s f32) strsci(digit_num int) string

// eq_epsilon returns true if the `f64` is equal to input `b`.
// using an epsilon of typically 1E-9 or higher (backend/compiler dependent).
// Example: assert f64(2.0).eq_epsilon(2.0)
pub fn (s f64) eq_epsilon(b f64) bool

// str returns a string representation of the given `f64` in a suitable notation.
pub fn (s f64) str() string

// strg return a `f64` as `string` in "g" printf format.
pub fn (s f64) strg() string

// strlong returns a decimal notation of the `f64` as a `string`.
// Example: assert f64(1.23456).strlong() == '1.23456'
pub fn (s f64) strlong() string

// strsci returns the `f64` as a `string` in scientific notation with `digit_num` decimals displayed, max 17 digits.
// Example: assert f64(1.234).strsci(3) == '1.234e+00'
pub fn (s f64) strsci(digit_num int) string

// str returns the value of the `float_literal` as a `string`.
pub fn (s float_literal) str() string

// char_str writes the code point in the low bits as text, from the bit pattern, so
// a negative value prints the same code point as its unsigned counterpart.
pub fn (s i128) char_str() string

// hex returns the value of the `i128` as a hexadecimal `string`, the two's
// complement bits of the value.
// Example: assert i128(-1).hex() == 'ffffffffffffffffffffffffffffffff'
pub fn (s i128) hex() string

// str returns the value of the `i128` as a `string`.
// Example: assert i128(-20000).str() == '-20000'
pub fn (s i128) str() string

// hex returns the value of the `i16` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert i16(2).hex() == '2'
// Example: assert i16(200).hex() == 'c8'
pub fn (s i16) hex() string

// hex_full returns the value of the `i16` as a *full* 4-digit hexadecimal `string`.
// Example: assert i16(-5).hex_full() == 'fffb'
pub fn (s i16) hex_full() string

// str returns the value of the `i16` as a `string`.
// Example: assert i16(-20).str() == '-20'
pub fn (s i16) str() string

// str returns the value of the `i32` as a `string`.
// Example: assert i32(-32769).str() == '-32769'
pub fn (s i32) str() string

// hex returns the value of the `i64` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert i64(2).hex() == '2'
// Example: assert i64(-200).hex() == 'ffffffffffffff38'
// Example: assert i64(2021).hex() == '7e5'
pub fn (s i64) hex() string

// hex_full returns the value of the `i64` as a *full* 16-digit hexadecimal `string`.
// Example: assert i64(-5).hex_full() == 'fffffffffffffffb'
pub fn (s i64) hex_full() string

// str returns the value of the `i64` as a `string`.
// Example: assert i64(-200000).str() == '-200000'
pub fn (s i64) str() string

// hex returns the value of the `i8` as a hexadecimal `string`.
// Note that the output is zero padded for values below 16.
// Example: assert i8(8).hex() == '08'
// Example: assert i8(10).hex() == '0a'
// Example: assert i8(15).hex() == '0f'
pub fn (s i8) hex() string

// hex_full returns the value of the `i8` as a *full* 2-digit hexadecimal `string`.
// Example: assert i8(-5).hex_full() == 'fb'
pub fn (s i8) hex_full() string

// str returns the value of the `i8` as a `string`.
// Example: assert i8(-2).str() == '-2'
pub fn (s i8) str() string

// hex returns the value of the `int` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert int(2).hex() == '2'
// Example: assert int(200).hex() == 'c8'
pub fn (s int) hex() string

// hex2 returns the value of the `int` as a `0x`-prefixed hexadecimal `string`.
// Note that the output after `0x` is ***not*** zero padded.
// Example: assert int(8).hex2() == '0x8'
// Example: assert int(15).hex2() == '0xf'
// Example: assert int(18).hex2() == '0x12'
pub fn (s int) hex2() string

// hex_full returns the value of the `int` as a *full* 8-digit hexadecimal `string`.
// Example: assert int(20).hex_full() == '00000014'
// Example: assert int(-20).hex_full() == 'ffffffec'
pub fn (s int) hex_full() string

// str returns the value of the `int` as a `string`.
// Example: assert int(-2020).str() == '-2020'
pub fn (s int) str() string

// hex returns the value of the `int_literal` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert 255.hex() == 'ff'
pub fn (s int_literal) hex() string

// hex_full returns the value of the `int_literal` as a *full* 16-digit hexadecimal `string`.
// Example: assert 255.hex_full() == '00000000000000ff'
pub fn (s int_literal) hex_full() string

// str returns the value of the `int_literal` as a `string`.
pub fn (s int_literal) str() string

// clear clears the map without deallocating the allocated data.
// It does it by setting the map length to `0`
// Example: mut m := {'abc': 'xyz', 'def': 'aaa'}; m.clear(); assert m.len == 0
pub fn (s map) clear()

// clone returns a clone of the `map`.
pub fn (s map) clone() map

// delete removes the mapping of a particular key from the map.
pub fn (s map) delete(key voidptr)

// free releases all memory resources occupied by the `map`.
pub fn (s map) free()

// keys returns all keys in the map.
pub fn (s map) keys() array

// move moves the map to a new location in memory and resets the old location
// to an empty map with the same key/value operations.
pub fn (s map) move() map

// reserve ensures that the map can store at least `n` entries without rehashing.
pub fn (s map) reserve(n u32)

// values returns all values in the map.
pub fn (s map) values() array

// str for none, returns 'none'.
pub fn (s none) str() string

// bytes converts a rune to an array of bytes.
pub fn (s rune) bytes() []u8

// hex returns a hexadecimal representation of the rune `r` (as a 32 bit unsigned number).
// Example: assert `A`.hex() == '41'
// Example: assert `💣`.hex() == '1f4a3'
pub fn (s rune) hex() string

// length_in_bytes returns the number of bytes needed to store the code point.
// Returns -1 if the data is not a valid code point.
pub fn (s rune) length_in_bytes() int

// repeat returns a new string with `count` number of copies of the rune it was called on.
pub fn (s rune) repeat(count int) string

// str converts a rune to string.
pub fn (s rune) str() string

// string converts a rune array to a string.
pub fn (s rune) string() string

// `to_lower` convert to lowercase mode.
pub fn (s rune) to_lower() rune

// `to_title` convert to title mode.
pub fn (s rune) to_title() rune

// `to_upper` convert to uppercase mode.
pub fn (s rune) to_upper() rune

// after returns the contents after the last occurrence of `sub` in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.after(':') == '45.234'
// Example: assert 'abcd'.after('z') == 'abcd'
// TODO: deprecate either .all_after_last or .after
pub fn (s string) after(sub string) string

// after_char returns the contents after the first occurrence of `sub` character in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.after_char(`:`) == '34:45.234'
// Example: assert 'abcd'.after_char(`:`) == 'abcd'
pub fn (s string) after_char(sub u8) string

// all_after returns the contents after `sub` in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.all_after('.') == '234'
// Example: assert 'abcd'.all_after('z') == 'abcd'
pub fn (s string) all_after(sub string) string

// all_after_first returns the contents after the first occurrence of `sub` in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.all_after_first(':') == '34:45.234'
// Example: assert 'abcd'.all_after_first('z') == 'abcd'
pub fn (s string) all_after_first(sub string) string

// all_after_last returns the contents after the last occurrence of `sub` in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.all_after_last(':') == '45.234'
// Example: assert 'abcd'.all_after_last('z') == 'abcd'
pub fn (s string) all_after_last(sub string) string

// all_before returns the contents before `sub` in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.all_before('.') == '23:34:45'
// Example: assert 'abcd'.all_before('.') == 'abcd'
pub fn (s string) all_before(sub string) string

// all_before_last returns the contents before the last occurrence of `sub` in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.all_before_last(':') == '23:34'
// Example: assert 'abcd'.all_before_last('.') == 'abcd'
pub fn (s string) all_before_last(sub string) string

// before returns the contents before `sub` in the string.
// If the substring is not found, it returns the full input string.
// Example: assert '23:34:45.234'.before('.') == '23:34:45'
// Example: assert 'abcd'.before('.') == 'abcd'
// TODO: deprecate and remove either .before or .all_before
pub fn (s string) before(sub string) string

// bool returns `true` if the string equals the word "true" it will return `false` otherwise.
pub fn (s string) bool() bool

// bytes returns the string converted to a byte array.
pub fn (s string) bytes() []u8

// camel_to_snake convert string from camelCase to snake_case
// Example: assert 'Abcd'.camel_to_snake() == 'abcd'
// Example: assert 'aaBB'.camel_to_snake() == 'aa_bb'
// Example: assert 'BBaa'.camel_to_snake() == 'bb_aa'
// Example: assert 'HTTPServer'.camel_to_snake() == 'http_server'
// Example: assert 'HTTP2Server'.camel_to_snake() == 'http2_server'
// Example: assert 'XML2JSON'.camel_to_snake() == 'xml_2_json'
pub fn (s string) camel_to_snake() string

// capitalize returns the string with the first character capitalized.
// Example: assert 'hello'.capitalize() == 'Hello'
pub fn (s string) capitalize() string

// clone returns a copy of the V string `a`.
pub fn (s string) clone() string

// compare returns -1 if `s` < `a`, 0 if `s` == `a`, and 1 if `s` > `a`
pub fn (s string) compare(a string) int

// contains returns `true` if the string contains `substr`.
// See also: [`string.index`](#string.index)
pub fn (s string) contains(substr string) bool

// contains_any returns `true` if the string contains any chars in `chars`.
pub fn (s string) contains_any(chars string) bool

// contains_any_substr returns `true` if the string contains any of the strings in `substrs`.
pub fn (s string) contains_any_substr(substrs []string) bool

// contains_only returns `true`, if the string contains only the characters in `chars`.
pub fn (s string) contains_only(chars string) bool

// contains_u8 returns `true` if the string contains the byte value `x`.
// See also: [`string.index_u8`](#string.index_u8) , to get the index of the byte as well.
pub fn (s string) contains_u8(x u8) bool

// count returns the number of occurrences of `substr` in the string.
// count returns -1 if no `substr` could be found.
pub fn (s string) count(substr string) int

// ends_with returns `true` if the string ends with `p`.
pub fn (s string) ends_with(p string) bool

// expand_tabs replaces tab characters (\t) in the input string with spaces to achieve proper column alignment .
// Example: assert 'AB\tHello!'.expand_tabs(4) == 'AB  Hello!'
pub fn (s string) expand_tabs(tab_len int) string

// f32 returns the value of the string as f32 `'1.0'.f32() == f32(1)`.
pub fn (s string) f32() f32

// f64 returns the value of the string as f64 `'1.0'.f64() == f64(1)`.
pub fn (s string) f64() f64

// fields returns a string array of the string split by `\t` and ` ` .
// Example: assert '\t\tv = v'.fields() == ['v', '=', 'v']
// Example: assert '  sss   ssss'.fields() == ['sss', 'ssss']
pub fn (s string) fields() []string

// find_between returns the string found between `start` string and `end` string.
// Example: assert 'hey [man] how you doin'.find_between('[', ']') == 'man'
pub fn (s string) find_between(start string, end string) string

// format replaces positional placeholders like `{0}` and `{1}` in `s`
// with the corresponding values from `args`.
// Use `{{` and `}}` to output literal braces.
pub fn (s string) format(args ...string) string

// free allows for manually freeing the memory occupied by the string
pub fn (s string) free()

// graphemes returns the string split into Unicode grapheme clusters.
pub fn (s string) graphemes() []string

// hash returns an integer hash of the string.
pub fn (s string) hash() int

// hex returns a string with the hexadecimal representation of the bytes of the string `s` .
pub fn (s string) hex() string

// i128 returns the value of the string as an `i128`, reading an optional sign and
// decimal digits. A string that is not a decimal number gives `i128(0)`.
// Example: assert '-12345'.i128() == i128(-12345)
pub fn (s string) i128() i128

// i16 returns the value of the string as i16 `'1'.i16() == i16(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) i16() i16

// i32 returns the value of the string as i32 `'1'.i32() == i32(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) i32() i32

// i64 returns the value of the string as i64 `'1'.i64() == i64(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) i64() i64

// i8 returns the value of the string as i8 `'1'.i8() == i8(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) i8() i8

// indent_width returns the number of spaces or tabs at the beginning of the string.
// Example: assert '  v'.indent_width() == 2
// Example: assert '\t\tv'.indent_width() == 2
pub fn (s string) indent_width() int

// index returns the position of the first character of the first occurrence of the `needle` string in `s`.
// It will return `none` if the `needle` string can't be found in `s`.
// An empty needle is found at position `0`, including in an empty `s`.
pub fn (s string) index(p string) ?int

// index_ returns the position of the first character of the input string.
// It will return `-1` if the input string can't be found, or `0` for an empty input string.
pub fn (s string) index_(p string) int

// index_after returns the position of the input string, starting search from `start` position.
pub fn (s string) index_after(p string, start int) ?int

// index_after_ returns the position of the input string, starting search from `start` position.
pub fn (s string) index_after_(p string, start int) int

// index_any returns the position of any of the characters in the input string - if found.
pub fn (s string) index_any(chars string) int

// index_u8 returns the index of byte `c` if found in the string.
// index_u8 returns -1 if the byte can not be found.
pub fn (s string) index_u8(c u8) int

// int returns the value of the string as an integer `'1'.int() == 1`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) int() int

// is_ascii returns true if all characters belong to the US-ASCII set ([` `..`~`])
pub fn (s string) is_ascii() bool

// is_bin returns `true` if the string is a binary value.
pub fn (s string) is_bin() bool

// is_blank returns true if the string is empty or contains only white-space.
// Example: assert ' '.is_blank()
// Example: assert '\t'.is_blank()
// Example: assert 'v'.is_blank() == false
pub fn (s string) is_blank() bool

// is_capital returns `true`, if the first character in the string `s`,
// is a capital letter, and the rest are NOT.
// Example: assert 'Hello'.is_capital() == true
// Example: assert 'HelloWorld'.is_capital() == false
pub fn (s string) is_capital() bool

// is_hex returns 'true' if the string is a hexadecimal value.
pub fn (s string) is_hex() bool

// is_identifier checks if a string is a valid identifier (starts with letter/underscore, followed by letters, digits, or underscores)
pub fn (s string) is_identifier() bool

// Check if a string is an integer value. Returns 'true' if it is, or 'false' if it is not
pub fn (s string) is_int() bool

// is_lower returns `true` if all ASCII letters in the string are lowercase,
// and the string contains at least one lowercase ASCII letter.
// It only works when the input is composed entirely from ASCII characters.
// Example: assert 'hello developer'.is_lower() == true
pub fn (s string) is_lower() bool

// Check if a string is an octal value. Returns 'true' if it is, or 'false' if it is not
pub fn (s string) is_oct() bool

// is_pure_ascii returns whether the string contains only ASCII characters.
// Note that UTF8 encodes such characters in just 1 byte:
// 1 byte:  0xxxxxxx
// 2 bytes: 110xxxxx 10xxxxxx
// 3 bytes: 1110xxxx 10xxxxxx 10xxxxxx
// 4 bytes: 11110xxx 10xxxxxx 10xxxxxx 10xxxxxx
pub fn (s string) is_pure_ascii() bool

// is_title returns true if all words of the string are capitalized.
// Example: assert 'Hello V Developer'.is_title() == true
pub fn (s string) is_title() bool

// is_upper returns `true` if all ASCII letters in the string are uppercase,
// and the string contains at least one uppercase ASCII letter.
// It only works when the input is composed entirely from ASCII characters.
// See also: [`u8.is_capital`](#u8.is_capital)
// Example: assert 'HELLO V'.is_upper() == true
pub fn (s string) is_upper() bool

// join joins a string array into a string using `sep` separator.
// Example: assert ['Hello','V'].join(' ') == 'Hello V'
pub fn (s string) join(sep string) string

// join_lines joins a string array into a string using a `\n` newline delimiter.
pub fn (s string) join_lines() string

// last_index returns the position of the first character of the *last* occurrence of the `needle` string in `s`.
// An empty needle is found at position `s.len`, including in an empty `s`.
pub fn (s string) last_index(needle string) ?int

// last_index_u8 returns the index of the last occurrence of byte `c` if it was found in the string.
pub fn (s string) last_index_u8(c u8) int

// len_utf8 returns the number of runes contained in the string `s`.
pub fn (s string) len_utf8() int

// lfill fills the left side of the string with the rune till max_len
pub fn (s string) lfill(value rune, max_len int) string

// limit returns a portion of the string, starting at `0` and extending for a given number of characters afterward.
// A non-positive limit returns an empty string.
// 'hello'.limit(2) => 'he'
// 'hi'.limit(10) => 'hi'
pub fn (s string) limit(max int) string

// lpad pads left side of the string using the value * times supplied
pub fn (s string) lpad(value string, times int) string

// match_glob matches the string, with a Unix shell-style wildcard pattern.
// Note: wildcard patterns are NOT the same as regular expressions.
//   They are much simpler, and do not allow backtracking, captures, etc.
//   The special characters used in shell-style wildcards are:
// `*` - matches everything
// `?` - matches any single character
// `[seq]` - matches any of the characters in the sequence
// `[^seq]` - matches any character that is NOT in the sequence
//   Any other character in `pattern`, is matched 1:1 to the corresponding
// character in `name`, including / and \.
//   You can wrap the meta-characters in brackets too, i.e. `[?]` matches `?`
// in the string, and `[*]` matches `*` in the string.
// Example: assert 'ABCD'.match_glob('AB*')
// Example: assert 'ABCD'.match_glob('*D')
// Example: assert 'ABCD'.match_glob('*B*')
// Example: assert !'ABCD'.match_glob('AB')
pub fn (s string) match_glob(pattern string) bool

// normalize_tabs replaces all tab characters with `tab_len` amount of spaces.
// Example: assert '\t\tpop rax\t; pop rax'.normalize_tabs(2) == '    pop rax  ; pop rax'
pub fn (s string) normalize_tabs(tab_len int) string

// parse_int interprets a string s in the given base (0, 2 to 36) and
// bit size (0 to 64) and returns the corresponding value i.
//
// If the base argument is 0, the true base is implied by the string's
// prefix: 2 for "0b", 8 for "0" or "0o", 16 for "0x", and 10 otherwise.
// Also, for argument base 0 only, underscore characters are permitted
// as defined by the Go syntax for integer literals.
//
// The bitSize argument specifies the integer type
// that the result must fit into. Bit sizes 0, 8, 16, 32, and 64
// correspond to int, int8, int16, int32, and int64.
// If bitSize is below 0 or above 64, an error is returned.
//
// This method directly exposes the `parse_int` function from `strconv`
// as a method on `string`. For more advanced features,
// consider calling `strconv.common_parse_int` directly.
pub fn (s string) parse_int(_base int, _bit_size int) !i64

// parse_uint is like `parse_int` but for unsigned numbers
//
// This method directly exposes the `parse_uint` function from `strconv`
// as a method on `string`. For more advanced features,
// consider calling `strconv.common_parse_uint` directly.
pub fn (s string) parse_uint(_base int, _bit_size int) !u64

// repeat returns a new string with `count` number of copies of the string it was called on.
pub fn (s string) repeat(count int) string

// replace replaces all occurrences of `rep` with the string passed in `with`.
pub fn (s string) replace(rep string, with string) string

// replace_char replaces all occurrences of the character `rep`, with `repeat` x the character passed in `with`.
// Example: assert '\tHello!'.replace_char(`\t`,` `,8) == '        Hello!'
pub fn (s string) replace_char(rep u8, with u8, repeat int) string

// replace_each replaces all occurrences of the string pairs given in `vals`.
// Pairs with an empty search string are ignored; empty replacement strings remove matches.
// Earlier pairs take precedence over overlapping matches. Replacements are not searched again.
// Search and replacement strings may contain NUL bytes.
// Example: assert 'ABCD'.replace_each(['B','C/','C','D','D','C']) == 'AC/DC'
pub fn (s string) replace_each(vals []string) string

// replace_once replaces the first occurrence of `rep` with the string passed in `with`.
// An empty `rep` inserts `with` at the start of `s`.
pub fn (s string) replace_once(rep string, with string) string

// reverse returns a reversed string.
// Example: assert 'Hello V'.reverse() == 'V olleH'
pub fn (s string) reverse() string

// rfill fills the right side of the string with the rune till max_len
pub fn (s string) rfill(value rune, max_len int) string

// rpad pads right side of the string using the value * times supplied
pub fn (s string) rpad(value string, times int) string

// rsplit splits the string into an array of strings at the given delimiter, starting from the right.
// If `delim` is empty the string is split by it's characters.
// Example: assert 'DEF'.rsplit('') == ['F','E','D']
// Example: assert 'A B C'.rsplit(' ') == ['C','B','A']
pub fn (s string) rsplit(delim string) []string

// rsplit_any splits the string by UTF-8 runes in `delim`, in reverse order.
// If the delimiter string is empty then `.rsplit()` is used.
// Example: assert "first row\nsecond row".rsplit_any(" \n") == ['row', 'second', 'row', 'first']
pub fn (s string) rsplit_any(delim string) []string

// rsplit_nth splits the string based on the passed `delim` substring in reverse order.
// It returns the first Nth parts. When N=0, return all the splits.
// The last returned element has the remainder of the string, even if
// the remainder contains more `delim` substrings.
// When splitting at a nonempty delimiter, an end match produces an empty first part.
// An empty delimiter splits complete UTF-8 runes in reverse order.
pub fn (s string) rsplit_nth(delim string, nth int) []string

// rsplit_once splits the string into a pair of strings at the given delimiter, starting from the right.
// NOTE: rsplit_once returns the string at the left side of the delimiter as first part of the pair.
// Example:
// ```v
// path, ext := 'file.ts.dts'.rsplit_once('.')?
// assert path == 'file.ts'
// assert ext == 'dts'
// ```
pub fn (s string) rsplit_once(delim string) ?(string, string)

// runes returns an array of all the utf runes in the string `s`
// which is useful if you want random access to them
pub fn (s string) runes() []rune

// runes_iterator creates an iterator over all the runes in the given string `s`.
// It can be used in `for r in s.runes_iterator() {`, as a direct substitute to
// calling .runes(): `for r in s.runes() {`, which needs an intermediate allocation
// of an array.
pub fn (s string) runes_iterator() RunesIterator

// snake_to_camel convert string from snake_case to camelCase
// Example: assert 'abcd'.snake_to_camel() == 'Abcd'
// Example: assert 'ab_cd'.snake_to_camel() == 'AbCd'
// Example: assert '_abcd'.snake_to_camel() == 'Abcd'
// Example: assert '_abcd_'.snake_to_camel() == 'Abcd'
pub fn (s string) snake_to_camel() string

// sort_by_len sorts the string array by each string's `.len` length.
pub fn (s string) sort_by_len()

// sort_ignore_case sorts the string array using case insensitive comparing.
pub fn (s string) sort_ignore_case()

// split splits the string into an array of strings at the given delimiter.
// If `delim` is empty the string is split by it's characters.
// Example: assert 'DEF'.split('') == ['D','E','F']
// Example: assert 'A B C'.split(' ') == ['A','B','C']
pub fn (s string) split(delim string) []string

// split_any splits the string to an array by any of the UTF-8 runes in `delim`.
// If the delimiter string is empty then `.split()` is used.
// Example: assert "first row\nsecond row".split_any(" \n") == ['first', 'row', 'second', 'row']
pub fn (s string) split_any(delim string) []string

// split_by_space splits the string by whitespace (any of ` `, `\n`, `\t`, `\v`, `\f`, `\r`).
// Repeated, trailing or leading whitespaces will be omitted.
pub fn (s string) split_by_space() []string

// split_into_lines splits the string by newline characters.
// newlines are stripped.
// `\r` (MacOS), `\n` (POSIX), and `\r\n` (WinOS) line endings are all supported (including mixed line endings).
// NOTE: algorithm is "greedy", consuming '\r\n' as a single line ending with higher priority than '\r' and '\n' as multiple endings
pub fn (s string) split_into_lines() []string

// split_n splits the string based on the passed `delim` substring.
// It returns the first Nth parts. When N=0, return all the splits.
// The last returned element has the remainder of the string, even if
// the remainder contains more `delim` substrings.
pub fn (s string) split_n(delim string, n int) []string

// split_nth splits the string based on the passed `delim` substring.
// It returns the first Nth parts. When N=0, return all the splits.
// The last returned element has the remainder of the string, even if
// the remainder contains more `delim` substrings.
// With an empty `delim` each part is one rune, not one byte, so a multi-byte
// character is never split across parts; see https://github.com/vlang/v/issues/29834 .
// Example: assert 'αβγ'.split('') == ['α', 'β', 'γ']
pub fn (s string) split_nth(delim string, nth int) []string

// split_once splits the string into a pair of strings at the given delimiter.
// Example:
// ```v
// path, ext := 'file.ts.dts'.split_once('.')?
// assert path == 'file'
// assert ext == 'ts.dts'
pub fn (s string) split_once(delim string) ?(string, string)

// starts_with returns `true` if the string starts with `p`.
pub fn (s string) starts_with(p string) bool

// starts_with_capital returns `true`, if the first character in the string `s`,
// is a capital letter, even if the rest are not.
// Example: assert 'Hello'.starts_with_capital() == true
// Example: assert 'Hello. World.'.starts_with_capital() == true
pub fn (s string) starts_with_capital() bool

// str returns a string representation of an array of strings.
// Example: assert ['a', 'b', 'c'].str() == "['a', 'b', 'c']"
pub fn (s string) str() string

// strip_margin allows multi-line strings to be formatted in a way that removes white-space
// before a delimiter. By default `|` is used.
// Note: the delimiter has to be a byte at this time. That means surrounding
// the value in ``.
//
// See also: string.trim_indent()
//
// Example:
// ```v
// st := 'Hello there,
//        |  this is a string,
//        |  Everything before the first | is removed'.strip_margin()
//
// assert st == 'Hello there,
//   this is a string,
//   Everything before the first | is removed'
// ```
pub fn (s string) strip_margin() string

// strip_margin_custom does the same as `strip_margin` but will use `del` as delimiter instead of `|`.
// The first line also drops its prefix through the delimiter, when present.
// A trailing region without a delimiter is retained, except for its final whitespace-only lines.
pub fn (s string) strip_margin_custom(del u8) string

// substr returns the string between index positions `start` and `end`.
// Example: assert 'ABCD'.substr(1,3) == 'BC'
pub fn (s string) substr(start int, _end int) string

// substr_ni returns the string between index positions `start` and `end` allowing negative indexes
// This function always return a valid string.
pub fn (s string) substr_ni(_start int, _end int) string

// substr_or returns substr(start, end) if bounds are valid, otherwise returns fallback.
// Used by the native backend for `s[start..end] or { fallback }` expressions.
pub fn (s string) substr_or(start int, _end int, fallback string) string

// substr_unsafe works like substr(), but doesn't copy (allocate) the substring
pub fn (s string) substr_unsafe(start int, _end int) string

// version of `substr()` that is used in `a[start..end] or {`
// return an error when the index is out of range
pub fn (s string) substr_with_check(start int, _end int) !string

// title returns the string with each word capitalized.
// Example: assert 'hello v developer'.title() == 'Hello V Developer'
pub fn (s string) title() string

// to_lower returns the string in all lowercase characters.
// Example: assert 'Hello V'.to_lower() == 'hello v'
pub fn (s string) to_lower() string

// to_lower_ascii returns the string in all lowercase characters.
// It is faster than `s.to_lower()`, but works only when the input
// string `s` is composed *entirely* from ASCII characters.
// Use `s.to_lower()` instead, if you are not sure.
pub fn (s string) to_lower_ascii() string

// to_owned creates an owned copy of the string.
// When ownership checking is enabled, owned strings have move semantics:
// assigning an owned string to another variable moves ownership,
// making the original variable invalid.
pub fn (s string) to_owned() string

// to_upper returns the string in all uppercase characters.
// Example: assert 'Hello V'.to_upper() == 'HELLO V'
pub fn (s string) to_upper() string

// to_upper_ascii returns the string in all UPPERCASE characters.
// It is faster than `s.to_upper()`, but works only when the input
// string `s` is composed *entirely* from ASCII characters.
// Use `s.to_upper()` instead, if you are not sure.
pub fn (s string) to_upper_ascii() string

// to_wide returns a pointer to an UTF-16 version of the string receiver.
// In V, strings are encoded using UTF-8 internally, but on windows most APIs,
// that accept strings, need them to be in UTF-16 encoding.
// The returned pointer of .to_wide(), has a type of &u16, and is suitable
// for passing to Windows APIs that expect LPWSTR or wchar_t* parameters.
// See also MultiByteToWideChar ( https://learn.microsoft.com/en-us/windows/win32/api/stringapiset/nf-stringapiset-multibytetowidechar )
// See also builtin.wchar.from_string/1, for a version, that produces a
// platform dependant L"" C style wchar_t* wide string.
pub fn (s string) to_wide(param ToWideConfig) &u16

// trim strips any of the characters given in `cutset` from the start and end of the string.
// Example: assert ' ffHello V ffff'.trim(' f') == 'Hello V'
pub fn (s string) trim(cutset string) string

// trim_indent detects a common minimal indent of all the input lines,
// removes it from every line and also removes the first and the last
// lines if they are blank (notice difference blank vs empty).
//
// Note that blank lines do not affect the detected indent level.
//
// In case if there are non-blank lines with no leading whitespace characters
// (no indent at all) then the common indent is 0, and therefore this function
// doesn't change the indentation.
//
// Example:
// ```v
// st := '
//      Hello there,
//      this is a string,
//      all the leading indents are removed
//      and also the first and the last lines if they are blank
// '.trim_indent()
//
// assert st == 'Hello there,
// this is a string,
// all the leading indents are removed
// and also the first and the last lines if they are blank'
// ```
pub fn (s string) trim_indent() string

// trim_indexes gets the new start and end indices of a string when any of the characters given in `cutset` were stripped from the start and end of the string. Should be used as an input to `substr()`. If the string contains only the characters in `cutset`, both values returned are zero.
// Example: left, right := '-hi-'.trim_indexes('-'); assert left == 1; assert right == 3
pub fn (s string) trim_indexes(cutset string) (int, int)

// trim_left strips any of the characters given in `cutset` from the left of the string.
// Example: assert 'd Hello V developer'.trim_left(' d') == 'Hello V developer'
pub fn (s string) trim_left(cutset string) string

// trim_right strips any of the characters given in `cutset` from the right of the string.
// Example: assert ' Hello V d'.trim_right(' d') == ' Hello V'
pub fn (s string) trim_right(cutset string) string

// trim_space strips any of ` `, `\n`, `\t`, `\v`, `\f`, `\r` from the start and end of the string.
// Example: assert ' Hello V '.trim_space() == 'Hello V'
pub fn (s string) trim_space() string

// trim_space_left strips any of ` `, `\n`, `\t`, `\v`, `\f`, `\r` from the start of the string.
// Example: assert ' Hello V '.trim_space_left() == 'Hello V '
pub fn (s string) trim_space_left() string

// trim_space_right strips any of ` `, `\n`, `\t`, `\v`, `\f`, `\r` from the end of the string.
// Example: assert ' Hello V '.trim_space_right() == ' Hello V'
pub fn (s string) trim_space_right() string

// trim_string_left strips `str` from the start of the string.
// Example: assert 'WorldHello V'.trim_string_left('World') == 'Hello V'
pub fn (s string) trim_string_left(str string) string

// trim_string_right strips `str` from the end of the string.
// Example: assert 'Hello VWorld'.trim_string_right('World') == 'Hello V'
pub fn (s string) trim_string_right(str string) string

// u128 returns the value of the string as a `u128`, reading decimal digits.
// A string that is not a decimal number gives `u128(0)`, the same as `string.u64()`.
// Example: assert '12345'.u128() == u128(12345)
pub fn (s string) u128() u128

// u16 returns the value of the string as u16 `'1'.u16() == u16(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) u16() u16

// u32 returns the value of the string as u32 `'1'.u32() == u32(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) u32() u32

// u64 returns the value of the string as u64 `'1'.u64() == u64(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) u64() u64

// u8 returns the value of the string as u8 `'1'.u8() == u8(1)`.
// Bare leading zeros remain decimal; use an explicit 0b, 0o, or 0x prefix for other bases.
pub fn (s string) u8() u8

// u8_array returns the value of the hex/bin string as u8 array.
// hex string example: `'0x11223344ee'.u8_array() == [u8(0x11),0x22,0x33,0x44,0xee]`.
// bin string example: `'0b1101_1101'.u8_array() == [u8(0xdd)]`.
// underscore in the string will be stripped.
pub fn (s string) u8_array() []u8

// uncapitalize returns the string with the first character uncapitalized.
// Example: assert 'Hello, Bob!'.uncapitalize() == 'hello, Bob!'
pub fn (s string) uncapitalize() string

// Convert utf8 to utf32
// the original implementation did not check for
// valid utf8 in the string, and could result in
// values greater than the utf32 spec
// it has been replaced by `utf8_to_utf32` which
// has an option return type.
//
// this function is left for backward compatibility
// it is used in vlib/builtin/string.v,
// and also by the V compiler's C backend
pub fn (s string) utf32_code() int

// wrap wraps the string `s` when each line exceeds the width specified in `width` .
// (default value is 80), and will use `end` (default value is '\n') as a line break.
// Example: assert 'Hello, my name is Carl and I am a delivery'.wrap(width: 20) == 'Hello, my name is\nCarl and I am a\ndelivery'
pub fn (s string) wrap(config WrapConfig) string

// bin returns the value of the `u128` as a binary `string`.
// Note that the output is ***not*** zero padded.
// Example: assert u128(5).bin() == '101'
pub fn (s u128) bin() string

// char_str writes the code point in the low bits as text. Interpolation reaches
// for this on `c`; the cast the 64-bit path would use is one the transform cannot
// put on a 128-bit value, since the C representation of one is a struct.
pub fn (s u128) char_str() string

// hex returns the value of the `u128` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert u128(255).hex() == 'ff'
pub fn (s u128) hex() string

// hex_full returns the value of the `u128` as a full 32-digit hexadecimal `string`.
// Example: assert u128(255).hex_full() == '000000000000000000000000000000ff'
pub fn (s u128) hex_full() string

// str returns the value of the `u128` as a `string`.
// Example: assert u128(20000).str() == '20000'
pub fn (s u128) str() string

// str_base writes the value in the given base, using `a` to `f` for the digits
// above nine. Interpolation reaches for this on `x`, `o` and `b`, where the
// 64-bit path has nothing to call but a cast down to the low half.
pub fn (s u128) str_base(base int) string

// hex returns the value of the `u16` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert u16(2).hex() == '2'
// Example: assert u16(200).hex() == 'c8'
pub fn (s u16) hex() string

// hex_full returns the value of the `u16` as a *full* 4-digit hexadecimal `string`.
// Example: assert u16(5).hex_full() == '0005'
pub fn (s u16) hex_full() string

// str returns the value of the `u16` as a `string`.
// Example: assert u16(20).str() == '20'
pub fn (s u16) str() string

// hex returns the value of the `u32` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert u32(2).hex() == '2'
// Example: assert u32(200).hex() == 'c8'
pub fn (s u32) hex() string

// hex_full returns the value of the `u32` as a *full* 8-digit hexadecimal `string`.
// Example: assert u32(5).hex_full() == '00000005'
pub fn (s u32) hex_full() string

// str returns the value of the `u32` as a `string`.
// Example: assert u32(20000).str() == '20000'
pub fn (s u32) str() string

// hex returns the value of the `u64` as a hexadecimal `string`.
// Note that the output is ***not*** zero padded.
// Example: assert u64(2).hex() == '2'
// Example: assert u64(2000).hex() == '7d0'
pub fn (s u64) hex() string

// hex_full returns the value of the `u64` as a *full* 16-digit hexadecimal `string`.
// Example: assert u64(2).hex_full() == '0000000000000002'
// Example: assert u64(255).hex_full() == '00000000000000ff'
pub fn (s u64) hex_full() string

// str returns the value of the `u64` as a `string`.
// Example: assert u64(2000000).str() == '2000000'
pub fn (s u64) str() string

// ascii_str returns the contents of `u8` as a zero terminated ASCII `string` character.
// Example: assert u8(97).ascii_str() == 'a'
pub fn (s u8) ascii_str() string

// byterune attempts to decode a sequence of bytes, from utf8 to utf32.
// It return the result as a rune.
// It will produce an error, if there are more than four bytes in the array.
pub fn (s u8) byterune() !rune

// bytestr produces a string from *all* the bytes in the array.
// Note: the returned string will have .len equal to the array.len,
// even when some of the array bytes were `0`.
// If you want to get a V string, that contains only the bytes till
// the first `0` byte, use `tos_clone(&u8(array.data))` instead.
pub fn (s u8) bytestr() string

// free frees the memory allocated
pub fn (s u8) free()

// hex returns the value of the `u8` as a hexadecimal `string`.
// Note that the output is zero padded for values below 16.
// Example: assert u8(2).hex() == '02'
// Example: assert u8(15).hex() == '0f'
// Example: assert u8(255).hex() == 'ff'
pub fn (s u8) hex() string

// hex_full returns the value of the `u8` as a *full* 2-digit hexadecimal `string`.
// Example: assert u8(5).hex_full() == '05'
pub fn (s u8) hex_full() string

// is_alnum returns `true` if the byte is in range a-z, A-Z, 0-9 and `false` otherwise.
// Example: assert u8(`V`).is_alnum() == true
pub fn (s u8) is_alnum() bool

// is_bin_digit returns `true` if the byte is a binary digit (0 or 1) and `false` otherwise.
// Example: assert u8(`0`).is_bin_digit() == true
pub fn (s u8) is_bin_digit() bool

// is_capital returns `true`, if the byte is a Latin capital letter.
// Example: assert u8(`H`).is_capital() == true
// Example: assert u8(`h`).is_capital() == false
pub fn (s u8) is_capital() bool

// is_digit returns `true` if the byte is in range 0-9 and `false` otherwise.
// Example: assert u8(`9`).is_digit() == true
pub fn (s u8) is_digit() bool

// is_hex_digit returns `true` if the byte is either in range 0-9, a-f or A-F and `false` otherwise.
// Example: assert u8(`F`).is_hex_digit() == true
pub fn (s u8) is_hex_digit() bool

// is_letter returns `true` if the byte is in range a-z or A-Z and `false` otherwise.
// Example: assert u8(`V`).is_letter() == true
pub fn (s u8) is_letter() bool

// is_oct_digit returns `true` if the byte is in range 0-7 and `false` otherwise.
// Example: assert u8(`7`).is_oct_digit() == true
pub fn (s u8) is_oct_digit() bool

// is_space returns `true` if the byte is a white space character.
// The following list is considered white space characters: ` `, `\t`, `\n`, `\v`, `\f`, `\r`, 0x85, 0xa0
// Example: assert u8(` `).is_space() == true
pub fn (s u8) is_space() bool

// repeat returns a new string with `count` number of copies of the byte it was called on.
pub fn (s u8) repeat(count int) string

// str returns the contents of `u8` as a zero terminated `string`.
// See also: [`u8.ascii_str`](#u8.ascii_str)
// Example: assert u8(111).str() == '111'
pub fn (s u8) str() string

// str_escaped returns the contents of `u8` as an escaped `string`.
// Example: assert u8(0).str_escaped() == r'`\0`'
pub fn (s u8) str_escaped() string

// convert array of utf8 bytes to single utf32 value
// will error if more than 4 bytes are submitted
pub fn (s u8) utf8_to_utf32() !rune

// vbytes on `&u8` makes a V []u8 structure from a C style memory buffer.
// NOTE: the data is reused, NOT copied!
pub fn (s u8) vbytes(len int) []u8

// vstring converts a C style string to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// Note: instead of `&u8(arr.data).vstring()`, do use `tos_clone(&u8(arr.data))`.
// Strings returned from this function will be normal V strings beside that,
// (i.e. they would be freed by V's -autofree mechanism, when they are no longer used).
// See also `tos_clone`.
pub fn (s u8) vstring() string

// vstring_literal converts a C style string to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// NB2: unlike vstring, vstring_literal will mark the string
// as a literal, so it will not be freed by -autofree.
// This is suitable for readonly strings, C string literals etc,
// that can be read by the V program, but that should not be
// managed/freed by it, for example `os.args` is implemented using it.
// See also `tos_clone`.
pub fn (s u8) vstring_literal() string

// vstring_with_len converts a C style string to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// This method has lower overhead compared to .vstring_literal(), since it
// does not need to calculate the length of the 0 terminated string.
// See also `tos_clone`.
pub fn (s u8) vstring_literal_with_len(len int) string

// vstring_with_len converts a C style 0 terminated string to a V string.
// Note: the memory block pointed by `bp` is *reused, not copied*!
// This method has lower overhead compared to .vstring(), since it
// does not need to calculate the length of the 0 terminated string.
// See also `tos_clone`.
pub fn (s u8) vstring_with_len(len int) string

// str returns the string equivalent of x.
pub fn (s uint) str() string

// hex_full returns the value of the `voidptr` as a *full* 16-digit hexadecimal `string`.
// Note that the output has ***no*** '0x' prefix, unlike `voidptr.str()`.
// Example: assert voidptr(255).hex_full() == '00000000000000ff'
pub fn (s voidptr) hex_full() string

// str returns the value of the `voidptr` as a '0x'-prefixed hexadecimal `string`.
// Note that the output after '0x' is ***not*** zero padded.
pub fn (s voidptr) str() string

// vbytes on`voidptr` makes a V []u8 structure from a C style memory buffer.
// NOTE: the data is reused, NOT copied!
pub fn (s voidptr) vbytes(len int) []u8

// arguments returns the command line arguments, used for starting the current program as a V array of strings.
// The first string in the array (index 0), is the name of the program, used for invoking the program.
// The second string in the array (index 1), if it exists, is the first argument to the program, etc.
// For example, if you started your program as `myprogram -option`, then arguments() will return ['myprogram', '-option'].
// Note: if you `v run file.v abc def`, then arguments() will return ['file', 'abc', 'def'], or ['file.exe', 'abc', 'def'] (on Windows).
pub fn arguments() []string

// at_exit registers a fn callback, that will be called at normal process termination.
// It returns an error, if the registration was not successful.
// The registered callback functions, will be called either via exit/1,
// or via return from the main program, in the reverse order of their registration.
// The same fn may be registered multiple times.
// Each callback fn will called once for each registration.
pub fn at_exit(cb FnExitCb) !

// return a C-API error message matching to `errnum`
pub fn c_error_number_str(errnum int) string

// compare_strings returns `-1` if `a < b`, `1` if `a > b` else `0`.
pub fn compare_strings(a &string, b &string) int

// copy copies elements from `src` to `dst`, like Go's `copy`, and returns the number
// of elements copied, which is the minimum of the lengths of both arguments.
// `dst` can be a dynamic array, a fixed size array, or a slice of either. The elements
// are written in place, so `copy(mut fixed[2..], src)` updates `fixed` itself.
// `src` can be a dynamic array, a fixed size array, a slice of either, or a string
// when `dst` holds bytes. Both must have the same element type. They may overlap.
// With `-d ownership`, elements that need destruction are cloned into `dst`, and the
// elements they replace are dropped.
// Example: mut a := [3]int{}; n := copy(mut a, [1, 2, 3, 4]); assert n == 3; assert a == [1, 2, 3]!
// NOTE: This is not an `array` method. The compiler accepts any of the argument types
// above; the `[]u8` parameters here only describe the byte case.
// See also: `arrays.copy`.
pub fn copy(mut dst []u8, src []u8) int

// cstring_to_vstring creates a new V string copy of the C style string,
// pointed by `s`. This function is most likely what you want to use when
// working with C style pointers to 0 terminated strings (i.e. `char*`).
// It is recommended to use it, unless you *do* understand the implications of
// tos/tos2/tos3/tos4/tos5 in terms of memory management and interactions with
// -autofree and `@[manualfree]`.
// It will panic, if the pointer `s` is 0.
pub fn cstring_to_vstring(const_s &char) string

// drop_owned destroys an owned value in place.
//
// This is an ownership-mode compiler intrinsic used by ownership containers
// whose payload type is only known after generic specialization.
pub fn drop_owned(value T)

// eprint prints a message to stderr. Both stderr and stdout are flushed.
pub fn eprint(s string)

// eprintln prints a message with a line end, to stderr. Both stderr and stdout are flushed.
pub fn eprintln(s string)

// error returns a default error instance containing the error given in `message`.
// Example: f := fn (ouch bool) ! { if ouch { return error('an error occurred') } }; f(false)!
pub fn error(message string) IError

// error_with_code returns a default error instance containing the given `message` and error `code`.
// Example: f := fn (ouch bool) ! { if ouch { return error_with_code('an error occurred', 1) } }; f(false)!
pub fn error_with_code(message string, code int) IError

// exit ends the process. The WASM backend has an `exit` intrinsic that lowers
// to proc_exit, so this declaration is here for the checker to resolve the
// call and the body is never linked.
pub fn exit(code int)

// f32_abs returns the absolute value of `a` as a `f32` value.
// Example: assert f32_abs(-2.0) == 2.0
pub fn f32_abs(a f32) f32

// f32_max returns the larger `f32` of input `a` and `b`.
// Example: assert f32_max(2.0,3.0) == 3.0
pub fn f32_max(a f32, b f32) f32

// f32_min returns the smaller `f32` of input `a` and `b`.
// Example: assert f32_min(2.0,3.0) == 2.0
pub fn f32_min(a f32, b f32) f32

// f64_abs returns the absolute value of `a` as a `f64` value.
// Example: assert f64_abs(-2.0) == f64(2.0)
pub fn f64_abs(a f64) f64

// f64_max returns the larger `f64` of input `a` and `b`.
// Example: assert f64_max(2.0,3.0) == 3.0
pub fn f64_max(a f64, b f64) f64

// f64_min returns the smaller `f64` of input `a` and `b`.
// Example: assert f64_min(2.0,3.0) == 2.0
pub fn f64_min(a f64, b f64) f64

// flush_stderr is a no-op on WASM: output goes straight to the fd with no stdio
// buffer to drain.
pub fn flush_stderr()

// flush_stdout flushes the stdout buffer, ensuring all remaining data is written.
// See also unbuffer_stdout() .
pub fn flush_stdout()

// free allows for manually freeing memory allocated at the address `ptr`.
pub fn free(ptr voidptr)

// gc_check_leaks is useful for leak detection (it does an explicit garbage collections, but only when a program is compiled with `-gc boehm_leak`).
pub fn gc_check_leaks()

// gc_collect explicitly performs a single garbage collection run.
// Note, that garbage collections, are done automatically, when needed in most cases,
// so usually you should NOT need to call gc_collect() often.
// Note that gc_collect() is a NOP with `-gc none`.
pub fn gc_collect()

// gc_disable explicitly disables the GC. Do not forget to enable it again by calling gc_enable(), when your program is otherwise idle, and can afford it.
// See also gc_enable() and gc_collect().
// Note that gc_disable() is a NOP with `-gc none`.
pub fn gc_disable()

// gc_enable explicitly enables the GC.
// Note, that garbage collections are done automatically, when needed in most cases,
// and also that by default the GC is on, so you do not need to enable it.
// See also gc_disable() and gc_collect().
// Note that gc_enable() is a NOP with `-gc none`.
pub fn gc_enable()

// gc_get_warn_proc returns the current callback fn, that will be used for printing GC warnings.
// When the GC is not on, it is a NOP.
pub fn gc_get_warn_proc()

// gc_get_warn_proc returns the current callback fn, that will be used for printing GC warnings.
pub fn gc_get_warn_proc() FnGC_WarnCB

// gc_heap_usage returns the info about heap usage.
pub fn gc_heap_usage() GCHeapUsage

// gc_is_enabled() returns true, if the GC is enabled at runtime.
// It will always return false, with `-gc none`.
// See also gc_disable() and gc_enable().
pub fn gc_is_enabled() bool

// gc_memory_use returns the total memory use in bytes by all allocated blocks: the heap_size
// of gc_heap_usage() without its free_bytes.
pub fn gc_memory_use() uint

// gc_set_warn_proc sets the callback fn, that will be used for printing GC warnings.
// When the GC is not on, it is a NOP.
pub fn gc_set_warn_proc(cb FnGC_WarnCB)

// convert from data format to compact u32
pub fn get_str_intp_u32_format(fmt_type StrIntpType, in_width int, in_precision int, in_tail_zeros bool, in_sign bool, in_pad_ch u8, in_base int, in_upper_case bool) u32

// convert from data format to compact u64
pub fn get_str_intp_u64_format(fmt_type StrIntpType, in_width int, in_precision int, in_tail_zeros bool, in_sign bool, in_pad_ch u8, in_base int, in_upper_case bool) u64

// input_character gives back a single character, read from the standard input.
// It returns -1 on error (when the input is finished (EOF), on a broken pipe etc).
pub fn input_character() int

// input_rune returns a single rune from the standart input (an unicode codepoint).
// It expects, that the input is utf8 encoded.
// It will return `none` on EOF.
pub fn input_rune() ?rune

// input_rune_iterator returns an iterator to allow for `for i, r in input_rune_iterator() {`.
// When the input stream is closed, the loop will break.
pub fn input_rune_iterator() InputRuneIterator

// int_max returns the largest `int` of input `a` and `b`.
// Example: assert int_max(2,3) == 3
pub fn int_max(a int, b int) int

// int_min returns the smallest `int` of input `a` and `b`.
// Example: assert int_min(2,3) == 2
pub fn int_min(a int, b int) int

// isnil returns true if an object is nil (only for C objects).
pub fn isnil(v voidptr) bool

// malloc dynamically allocates a `n` bytes block of memory on the heap.
// malloc returns a `byteptr` pointing to the memory address of the allocated space.
// unlike the `calloc` family of functions - malloc will not zero the memory block.
pub fn malloc(n int) &u8

// malloc_noscan allocates n bytes that do not contain garbage-collected pointers.
pub fn malloc_noscan(n int) &u8

// malloc_uncollectable dynamically allocates a `n` bytes block of memory
// on the heap, which will NOT be garbage-collected (but its contents will).
pub fn malloc_uncollectable(n int) &u8

// map_clone_sharing_keys stores at `dest` a copy of the map at `src` whose keys
// share their heap bytes with `src` instead of being cloned. Both pointers must
// address maps of the same type. The copy's entries, index and later insertions
// are its own; deleting from or freeing it never frees a key, so the keys of
// `src` must outlive the copy.
pub fn map_clone_sharing_keys(dest voidptr, src voidptr)

// memdup dynamically allocates a `sz` bytes block of memory on the heap
// memdup then copies the contents of `src` into the allocated space and
// returns a pointer to the newly allocated space.
pub fn memdup(src voidptr, sz int) voidptr

// memdup_align dynamically allocates a memory block of `sz` bytes on the heap,
// copies the contents from `src` into the allocated space, and returns a pointer
// to the newly allocated memory. The returned pointer is aligned to the specified `align` boundary.
// VGC allocations remain scanned, including when alignment produces an interior pointer.
//   - `align` must be a power of two and at least 1
//   - `sz` must be non-negative
//   - The memory regions should not overlap
pub fn memdup_align(src voidptr, sz int, align int) voidptr

// memdup_noscan copies `sz` bytes into newly allocated pointer-free storage.
pub fn memdup_noscan(src voidptr, sz int) voidptr

// memdup_uncollectable dynamically allocates a `sz` bytes block of memory
// on the heap, which will NOT be garbage-collected (but its contents will).
// memdup_uncollectable then copies the contents of `src` into the allocated
// space and returns a pointer to the newly allocated space.
pub fn memdup_uncollectable(src voidptr, sz int) voidptr

// panic prints a nice error message, then exits the process with exit code of 1.
// It also shows a backtrace on most platforms.
// In a program that calls `recover()`, a panic first runs the pending `defer`
// blocks up the stack, and one of them can stop it (see `recover`).
pub fn panic(s string)

// panic with a C-API error message matching `errnum`
pub fn panic_error_number(basestr string, errnum int)

// panic with an error message generated from WinAPI's `LastError`
pub fn panic_lasterr(base string)

// panic_n prints an error message, followed by the given number, then exits the process with exit code of 1.
pub fn panic_n(s string, number1 i64)

// panic_n2 prints an error message, followed by the given numbers, then exits the process with exit code of 1.
pub fn panic_n2(s string, number1 i64, number2 i64)

// panic_option_not_set is called by V, when you use option error propagation in your main function.
// It ends the program with a panic.
pub fn panic_option_not_set(s string)

// panic_result_not_set is called by V, when you use result error propagation in your main function
// It ends the program with a panic.
pub fn panic_result_not_set(s string)

// prealloc_block_pool_idle_bytes returns the bytes of freed arena blocks that
// are kept mapped for reuse at the moment.
pub fn prealloc_block_pool_idle_bytes() i64

// prealloc_block_pool_set_limit bounds the freed arena blocks that stay mapped
// for reuse to `bytes` in total, from now on and on every thread, and returns
// what is kept beyond that to the OS. Kept blocks save the next arena its page
// faults, but they are resident memory that nothing uses meanwhile: a program
// lowers the limit before the part of its work in which its memory peaks.
// Without a call the limit is 256 MiB.
pub fn prealloc_block_pool_set_limit(bytes i64)

// prealloc_discard_pages releases physical backing for dead arena storage on
// macOS and Linux. Only complete pages inside the range are discarded; their
// addresses remain reserved and writable until the containing arena is freed.
// No surviving value may depend on the contents of this range.
pub fn prealloc_discard_pages(start voidptr, size uint)

// prealloc_keep_freed_memory makes the arena blocks freed from now on stay
// mapped as well, on every thread. Call it once the process is about to end
// and little will be allocated any more: returning the blocks of the last
// stages to the OS costs page-table work for every resident page, and the OS
// reclaims the whole address space at exit with less. Nothing is reused after
// this call, so it also implies prealloc_keep_memory_at_exit. Release threads
// that are still freeing blocks read the flag atomically; whichever value one
// of them sees, its block is either returned or kept, both of which are fine.
pub fn prealloc_keep_freed_memory()

// prealloc_keep_memory_at_exit makes the exit handler leave the arenas of the
// main thread mapped. The OS reclaims them at process exit with less work than
// unmapping each block. Only call it from programs that end with the process.
pub fn prealloc_keep_memory_at_exit()

// prealloc_scope_abandon restores the current thread arena and intentionally
// leaks the scoped blocks. It is only for APIs that transfer request state to
// user code without providing a close hook yet.
pub fn prealloc_scope_abandon(scope_ptr voidptr)

// prealloc_scope_address_range returns the lowest and one-past-highest
// addresses of the blocks owned by scope_ptr, so callers probing many pointers
// can reject most of them before the per-block search in prealloc_scope_owns.
pub fn prealloc_scope_address_range(scope_ptr voidptr) (uint, uint)

// prealloc_scope_allocated_size returns the total bytes in the allocation blocks
// owned by scope_ptr. The scope must be settled: no thread may add or remove blocks
// during the query. A nil scope returns zero; size overflow saturates at uint's max.
pub fn prealloc_scope_allocated_size(scope_ptr voidptr) uint

// prealloc_scope_begin starts a nested arena on the current thread. All V
// allocations after this call use the nested arena until `prealloc_scope_end`.
// The returned scope can be passed across threads and later freed with
// `prealloc_scope_free_after`, which is useful when a response buffer outlives
// the request handler thread.
pub fn prealloc_scope_begin() voidptr
// Prealloc scope checkpoint using the `builtins` API. Import `builtins` and call `.prealloc_scope_checkpoint`.
pub fn prealloc_scope_checkpoint(label &char)

// prealloc_scope_end frees a nested arena and restores the current thread arena
// to the state before `prealloc_scope_begin`.
pub fn prealloc_scope_end(scope_ptr voidptr)

// prealloc_scope_free_after frees a nested arena from a marker without touching
// the caller's thread-local arena pointer. Use this when another thread finishes
// sending data that was allocated in the request thread.
pub fn prealloc_scope_free_after(scope_ptr voidptr)

// prealloc_scope_leave restores the current thread arena without freeing the
// scoped blocks. Call this before another thread takes ownership of the scope.
pub fn prealloc_scope_leave(scope_ptr voidptr)

// prealloc_scope_owns reports whether ptr points into an allocation block owned
// by scope_ptr. It lets arena users promote only escaping fields instead of
// deep-cloning every object reachable from a scoped operation.
pub fn prealloc_scope_owns(scope_ptr voidptr, ptr voidptr) bool

// prealloc_scope_reenter makes a scope that was left (see
// `prealloc_scope_leave`) current again with all of its blocks rewound, so a
// caller that processes a sequence of batches can reuse memory that is already
// mapped instead of freeing the scope and faulting in a new one for every batch.
// Blocks beyond the first `keep_bytes` are freed. Everything allocated in the
// scope before is invalidated. The calling thread may differ from the one that
// left the scope; the scope then grows through the calling thread's arena
// caches. It returns false,
// leaving the scope untouched, when the scope is still current, retained by
// another owner, or already being freed; the caller then starts a new scope.
pub fn prealloc_scope_reenter(scope_ptr voidptr, keep_bytes int) bool
// Prealloc scope release using the `builtins` API. Import `builtins` and call `.prealloc_scope_release`.
pub fn prealloc_scope_release(scope_ptr voidptr)

// prealloc_scope_resume restores a nested arena suspended with
// `prealloc_scope_suspend`, attaching it after any parent blocks allocated
// while it was suspended.
pub fn prealloc_scope_resume(scope_ptr voidptr, state voidptr)

// prealloc_scope_retain_current keeps the current scoped arena alive after the
// owner calls `prealloc_scope_end`/`prealloc_scope_free_after`. It is used by
// generated `spawn` wrappers so detached threads can safely receive arguments
// allocated in a request arena.
pub fn prealloc_scope_retain_current() voidptr

// prealloc_scope_suspend temporarily makes the parent of the active nested
// arena current. The returned state must be passed to
// `prealloc_scope_resume` before the nested arena is left or freed.
pub fn prealloc_scope_suspend(scope_ptr voidptr) voidptr

// prealloc_scope_unowned_interval returns the bounds `lo` and `hi` of the widest
// address interval around ptr that holds no block of scope_ptr, or `0, 0` when
// scope_ptr owns ptr. A caller probing many nearby pointers of a settled scope
// can skip prealloc_scope_owns for every one that falls in `[lo, hi)`.
pub fn prealloc_scope_unowned_interval(scope_ptr voidptr, ptr voidptr) (uint, uint)

// prealloc_stats_snapshot returns allocation totals across every prealloc
// thread and scoped arena in the process.
pub fn prealloc_stats_snapshot() PreallocStats

// prealloc_thread_cleanup releases the current thread's arena. Generated
// wrappers call it after void-returning spawned work.
pub fn prealloc_thread_cleanup()

// print prints a message to stdout.
pub fn print(s string)

// print_backtrace shows a backtrace of the current call stack on stdout.
pub fn print_backtrace()

// print_backtrace_skipping_top_frames prints the backtrace skipping N top frames.
pub fn print_backtrace_skipping_top_frames(skipframes int) bool

// print_backtrace_skipping_top_frames prints the backtrace skipping N top frames.
pub fn print_backtrace_skipping_top_frames(xskipframes int) bool

// print_character writes the single character `ch` to the standard output.
// It returns -1 on error (when the output is closed, on a broken pipe, etc).
// Note: this function does not allocate memory, unlike `print(ch.ascii_str())`
// which does, and is thus cheaper to call, which is important, if you have
// to output many characters one by one. If you instead want to print entire
// strings at once, use `print(your_string)`.
pub fn print_character(ch u8) int

// println prints a message with a line end, to stdout.
pub fn println(s string)

// ptr_str returns a string with the address of `ptr`.
pub fn ptr_str(ptr voidptr) string

// raceacquire makes the calling thread happen after every racerelease on `addr`.
pub fn raceacquire(addr voidptr)

// raceacquireio makes a file read happen after earlier file writes in other threads, like
// Go's syscall.Read does.
pub fn raceacquireio()

// racedisable makes the race detector ignore the memory accesses and the synchronization
// of the calling thread until the matching raceenable. Calls nest.
pub fn racedisable()

// raceenable ends the region that racedisable started.
pub fn raceenable()

// raceread tells the race detector that the calling thread reads `addr`.
pub fn raceread(addr voidptr)

// racereadrange tells the race detector that the calling thread reads `len` bytes at `addr`.
pub fn racereadrange(addr voidptr, len int)

// racerelease makes what the calling thread did so far happen before a later
// raceacquire on `addr`. Releases on the same `addr` accumulate: the `__tsan_release` of
// ThreadSanitizer's C interface merges the clocks, like Go's race.ReleaseMerge. (The
// `__tsan_release` of Go's race runtime replaces them instead; it is Go's race.Release.)
pub fn racerelease(addr voidptr)

// racereleaseio makes a file write happen before later file reads in other threads, like
// Go's syscall.Write does.
pub fn racereleaseio()

// racewrite tells the race detector that the calling thread writes `addr`.
pub fn racewrite(addr voidptr)

// racewriterange tells the race detector that the calling thread writes `len` bytes at
// `addr`.
pub fn racewriterange(addr voidptr, len int)

// realloc_data resizes the memory block pointed by `old_data` to `new_size`
// bytes. `old_data` must be a pointer to an existing memory block, previously
// allocated with `malloc` or `vcalloc`, of size `old_data`.
// realloc_data returns a pointer to the new location of the block.
// Note: if you know the old data size, it is preferable to call `realloc_data`,
// instead of `v_realloc`, at least during development, because `realloc_data`
// can make debugging easier, when you compile your program with
// `-d debug_realloc`.
pub fn realloc_data(old_data &u8, old_size int, new_size int) &u8

// recover stops the panic that is unwinding the stack and returns its message.
// It only does so when it is called directly in a `defer` block that runs
// because of that panic. The function that deferred the block then returns
// normally, with the zero value of its result type, once its other deferred
// blocks ran. Called anywhere else, or when there is no panic, recover returns
// `none` and has no effect.
// Example:
// ```v
// fn safe_div(a int, b int) int {
// 	defer {
// 		if msg := recover() {
// 			eprintln('recovered: ${msg}')
// 		}
// 	}
// 	return a / b
// }
// assert safe_div(6, 2) == 3
// ```
pub fn recover() ?string

// reuse_data_as_string provides a way to treat the memory of a []u8 `buffer` as a string value.
// It does not allocate or copy the memory block for the `buffer`, but instead creates a string descriptor,
// that will point to the same memory as the input.
// The intended use of that function, is to allow calling string search methods (defined on string),
// on []u8 values too, without having to copy/allocate by calling .bytestr() (that can be too slow and unnecessary in loops).
// Note: unlike normal V strings, the return value *is not* guaranteed to have a terminating `0` byte,
// since this function does not allocate or modify the input in any way. This is not a problem usually,
// since V methods and functions do not require it, but be careful, if you want to pass that string to call a C. function,
// that expects 0 termination. If you have to do it, make a `tmp := s.clone()` beforehand, and free the cloned `tmp` string
// after you have called the C. function with it.
// The .len field of the result value, will be the same as the buffer.len.
// Note: avoid storing or returning that resulting string,
// and avoid calling the fn with a complex expression (prefer using a temporary variable as an argument).
pub fn reuse_data_as_string(buffer []u8) string

// reuse_string_as_data provides a way to treat the memory of a string `s`, as a []u8 buffer.
// It does not allocate or copy the memory block for the string `s`, but instead creates an array descriptor,
// that will point to the same memory as the input.
// The intended use of that function, is to allow calling array methods (defined on []u8),
// on string values too, without having to copy/allocate by calling .bytes() (that can be too slow and unnecessary in loops).
// Note: since there are no allocations, the buffer *will not* contain the terminating `0` byte, that V strings have usually.
// The .len field of the result value, will be the same as s.len .
// Note: avoid storing or returning that resulting byte buffer,
// and avoid calling the fn with a complex expression (prefer using a temporary variable as an argument).
pub fn reuse_string_as_data(s string) []u8

// str_intp is the main entry point for string interpolation
pub fn str_intp(data_len int, input_base &StrIntpData) string
// String intp g32 using the `builtins` API. Import `builtins` and call `.str_intp_g32`.
pub fn str_intp_g32(in_str string) string
// String intp g64 using the `builtins` API. Import `builtins` and call `.str_intp_g64`.
pub fn str_intp_g64(in_str string) string
// String intp rune using the `builtins` API. Import `builtins` and call `.str_intp_rune`.
pub fn str_intp_rune(in_str string) string
// String intp sq using the `builtins` API. Import `builtins` and call `.str_intp_sq`.
pub fn str_intp_sq(in_str string) string

// str_intp_sub replace %% with the in_str
pub fn str_intp_sub(base_str string, in_str string) string

// string_from_wide creates a V string, encoded in UTF-8, given a windows
// style string encoded in UTF-16. Note that this function first searches
// for the string terminator 0 character, and is thus slower, while more
// convenient compared to string_from_wide2/2 (you have to know the length
// in advance to use string_from_wide2/2).
// See also builtin.wchar.to_string/1, for a version that eases working with
// the platform dependent &wchar_t L"" strings.
pub fn string_from_wide(_wstr &u16) string

// string_from_wide2 creates a V string, encoded in UTF-8, given a windows
// style string, encoded in UTF-16. It is more efficient, compared to
// string_from_wide, but it requires you to know the input string length,
// and to pass it as the second argument.
// A surrogate pair is decoded to the code point that it stands for. An unpaired
// surrogate, which valid UTF-16 does not contain, is kept in its 3 byte form
// (see wtf8_from_wide), so that no input unit is lost.
// See also builtin.wchar.to_string2/2, for a version that eases working
// with the platform dependent &wchar_t L"" strings.
pub fn string_from_wide2(_wstr &u16, len int) string

// string_to_ansi_not_null_terminated returns an ANSI version of the string `_str`.
// NOTE: This is most useful for converting a vstring to an ANSI string under Windows.
// NOTE: The ANSI string return is not null-terminated, then you can use `os.write_file_array` write an ANSI file.
pub fn string_to_ansi_not_null_terminated(_str string) []u8

// tos creates a V string, given a C style pointer to a 0 terminated block.
// Note: the memory block pointed by s is *reused, not copied*!
// It will panic, when the pointer `s` is 0.
// See also `tos_clone`.
pub fn tos(s &u8, len int) string

// tos2 creates a V string, given a C style pointer to a 0 terminated block.
// Note: the memory block pointed by s is *reused, not copied*!
// It will calculate the length first, thus it is more costly than `tos`.
// It will panic, when the pointer `s` is 0.
// It is the same as `tos3`, but for &u8 pointers, avoiding callsite casts.
// See also `tos_clone`.
pub fn tos2(s &u8) string

// tos3 creates a V string, given a C style pointer to a 0 terminated block.
// Note: the memory block pointed by s is *reused, not copied*!
// It will calculate the length first, so it is more costly than tos.
// It will panic, when the pointer `s` is 0.
// It is the same as `tos2`, but for &char pointers, avoiding callsite casts.
// See also `tos_clone`.
pub fn tos3(s &char) string

// tos4 creates a V string, given a C style pointer to a 0 terminated block.
// Note: the memory block pointed by s is *reused, not copied*!
// It will calculate the length first, so it is more costly than tos.
// It returns '', when given a 0 pointer `s`, it does NOT panic.
// It is the same as `tos5`, but for &u8 pointers, avoiding callsite casts.
// See also `tos_clone`.
pub fn tos4(s &u8) string

// tos5 creates a V string, given a C style pointer to a 0 terminated block.
// Note: the memory block pointed by s is *reused, not copied*!
// It will calculate the length first, so it is more costly than tos.
// It returns '', when given a 0 pointer `s`, it does NOT panic.
// It is the same as `tos4`, but for &char pointers, avoiding callsite casts.
// See also `tos_clone`.
pub fn tos5(s &char) string

// tos_clone creates a new V string copy of the C style string, pointed by `s`.
// See also cstring_to_vstring (it is the same as it, the only difference is,
// that tos_clone expects `&u8`, while cstring_to_vstring expects &char).
// It will panic, if the pointer `s` is 0.
pub fn tos_clone(const_s &u8) string

// Inspect a value's type at compile time. Use `typeof(value).name` for its name.
pub fn typeof(value) type

// unbuffer_stdout will turn off the default buffering done for stdout.
// It will affect all consequent print and println calls, effectively making them behave like
// eprint and eprintln do. It is useful for programs, that want to produce progress bars, without
// cluttering your code with a flush_stdout() call after every print() call. It is also useful for
// programs (sensors), that produce small chunks of output, that you want to be able to process
// immediately.
// Note 1: if used, *it should be called at the start of your program*, before using
// print or println().
// Note 2: most libc implementations, have logic that use line buffering for stdout, when the output
// stream is connected to an interactive device, like a terminal, and otherwise fully buffer it,
// which is good for the output performance for programs that can produce a lot of output (like
// filters, or cat etc), but bad for latency. V uses unbuffered stdout by default on the common C
// backends, to make print and println visible immediately even when stdout is redirected.
// See https://www.gnu.org/software/libc/manual/html_node/Buffering-Concepts.html .
// See https://pubs.opengroup.org/onlinepubs/9699919799/functions/V2_chap02.html#tag_15_05 .
pub fn unbuffer_stdout()

// utf32_decode_to_buffer writes the UTF-8 encoding of the code point `code` to `buf`,
// which must have room for at least 4 bytes. It returns the number of bytes written,
// which is always between 1 and 4.
// A value that is not a Unicode scalar value (a surrogate half in 0xD800..0xDFFF,
// or anything above 0x10FFFF) is encoded as U+FFFD, the replacement character.
pub fn utf32_decode_to_buffer(code u32, mut buf &u8) int

// utf32_to_str returns the UTF-8 encoding of the code point `code` as a new string.
// A value that is not a Unicode scalar value (a surrogate half in 0xD800..0xDFFF,
// or anything above 0x10FFFF) is encoded as U+FFFD, the replacement character.
pub fn utf32_to_str(code u32) string

// utf32_to_str_no_malloc writes the UTF-8 encoding of the code point `code` to `buf`,
// followed by a 0 byte, and returns a string that uses `buf` as its storage.
// `buf` must have room for at least 5 bytes.
// See `utf32_decode_to_buffer` for what is written for an invalid `code`.
pub fn utf32_to_str_no_malloc(code u32, mut buf &u8) string

// utf8_char_len returns the length in bytes of a UTF-8 encoded codepoint that starts with the byte `b`.
pub fn utf8_char_len(b u8) int

// utf8_str_len returns the length in bytes of the string `s`.
// It is the same as `s.len`.
pub fn utf8_str_len(s string) int

// Calculate string length for formatting, i.e. number of "characters"
// This is simplified implementation. if you need specification compliant width,
// use utf8.east_asian.display_width.
pub fn utf8_str_visible_length(s string) int

// v_arena_current returns the innermost arena of the current thread, or nil.
pub fn v_arena_current() voidptr

// v_arena_free releases an inactive arena and all of its memory. It is the
// low-level hook behind `Arena.free()`; use that.
pub fn v_arena_free(handle voidptr)

// v_arena_new creates an arena whose first chunk holds `chunk_size` bytes (0
// selects 64KB). It is the low-level hook behind `arena.new()`; use that.
pub fn v_arena_new(chunk_size int) voidptr

// v_arena_owns reports whether `ptr` points into the memory of an arena.
pub fn v_arena_owns(handle voidptr, ptr voidptr) bool

// v_arena_pop restores the allocator that was current before `handle` was
// pushed. It is the low-level hook behind `Arena.pop()`; use that.
pub fn v_arena_pop(handle voidptr)

// v_arena_push makes `handle` the allocator of the current thread. It is the
// low-level hook behind `Arena.push()`; use that.
pub fn v_arena_push(handle voidptr)

// v_arena_reset releases the memory of an inactive arena for reuse. It is
// the low-level hook behind `Arena.reset()`; use that.
pub fn v_arena_reset(handle voidptr)

// v_arena_stats returns the bytes handed out by an arena since its last
// reset, and the bytes of its chunks.
pub fn v_arena_stats(handle voidptr) (int, int)

// v_getpid returns a process identifier. It is a number that is guaranteed to
// remain the same while the current process is running. It may or may not be
// equal to the value of v_gettid(). Note: it is *NOT equal on Windows*.
pub fn v_getpid() u64

// v_gettid retuns a thread identifier. It is a number that is guaranteed to not
// change, while the current thread is running. Different threads, running at
// the same time in the same process, have different thread ids. There is no
// such guarantee for threads running in different processes.
// Important: this will be the same number returned by v_getpid(), but only on
// non windows systems, when the current thread is the main one. It is best to
// *avoid relying on this equivalence*, and use v_gettid and v_getpid only for
// tracing and debugging multithreaded issues, but *NOT for logic decisions*.
pub fn v_gettid() u64

// v_realloc resizes the memory block `b` with `n` bytes.
// The `b byteptr` must be a pointer to an existing memory block
// previously allocated with `malloc` or `vcalloc`.
// Please, see also realloc_data, and use it instead if possible.
pub fn v_realloc(b &u8, n int) &u8

// vcalloc dynamically allocates a zeroed `n` bytes block of memory on the heap.
// vcalloc returns a `byteptr` pointing to the memory address of the allocated space.
// vcalloc checks for negative values given in `n`.
pub fn vcalloc(n int) &u8

// special versions of the above that allocate memory which is not scanned
// for pointers (but is collected) when the Boehm garbage collection is used
pub fn vcalloc_noscan(n int) &u8

// vcurrent_hash returns @VCURRENTHASH, which depends on the git version of
// the V repository, from which the V executable had been compiled.
pub fn vcurrent_hash() string
// Vgc init using the `builtins` API. Import `builtins` and call `.vgc_init`.
pub fn vgc_init()

// vmemcmp compares the first n bytes (each interpreted as unsigned char)
// of the memory areas s1 and s2. It returns an integer less than, equal to,
// or greater than zero, if the first n bytes of s1 is found, respectively,
// to be less than, to match, or be greater than the first n bytes of s2.
// For a nonzero return value, the sign is determined by the sign of the
// difference between the first pair of bytes (interpreted as unsigned char)
// that differ in s1 and s2.
// If n is zero, the return value is zero.
// Do NOT use vmemcmp to compare security critical data, such as cryptographic
// secrets, because the required CPU time depends on the number of equal bytes.
// You should use a function that performs comparisons in constant time for
// this.
pub fn vmemcmp(const_s1 voidptr, const_s2 voidptr, n int) int

// vmemcpy copies n bytes from memory area src to memory area dest.
// The memory areas *MUST NOT OVERLAP*.  Use vmemmove, if the memory
// areas do overlap. vmemcpy returns a pointer to `dest`.
pub fn vmemcpy(dest voidptr, const_src voidptr, n int) voidptr

// vmemmove copies n bytes from memory area `src` to memory area `dest`.
// The memory areas *MAY* overlap: copying takes place as though the bytes
// in `src` are first copied into a temporary array that does not overlap
// `src` or `dest`, and the bytes are then copied from the temporary array
// to `dest`. vmemmove returns a pointer to `dest`.
pub fn vmemmove(dest voidptr, const_src voidptr, n int) voidptr

// vmemset fills the first `n` bytes of the memory area pointed to by `s`,
// with the constant byte `c`. It returns a pointer to the memory area `s`.
pub fn vmemset(s voidptr, c int, n int) voidptr

// vstrlen returns the V length of the C string `s` (0 terminator is not counted).
// The C string is expected to be a &u8 pointer.
pub fn vstrlen(s &u8) int

// vstrlen_char returns the V length of the C string `s` (0 terminator is not counted).
// The C string is expected to be a &char pointer.
pub fn vstrlen_char(s &char) int

// wide_to_ansi create an ANSI string, given a windows style string, encoded in UTF-16.
// It use CP_ACP, which is ANSI code page identifier, as dest encoding.
// NOTE: It return a vstring(encoded in UTF-8) []u8 under Linux.
pub fn wide_to_ansi(_wstr &u16) []u8

// return an error message generated from WinAPI's `LastError`
pub fn winapi_lasterr_str() string

// IClone marks values that provide explicit clone semantics in ownership mode.
//
// This is a marker interface. Concrete types still define their own `clone()`
// methods with concrete return types.
pub interface IClone

// IError holds information about an error instance.
pub interface IError
// Represents c in `builtins`. Inspect `QuadPart` on an instance.
pub struct C {
pub:
  // Quad part of `C`.
  QuadPart u64
}
// Represents enum data in `builtins`. Inspect `attributes`, `attrs` and `name` on an instance.
pub struct EnumData {
pub:
  // Attributes of `EnumData`. Iterate over `obj.attributes` or inspect `obj.attributes.len` before indexing.
  attributes []VAttribute
  // Attrs of `EnumData`. Iterate over `obj.attrs` or inspect `obj.attrs.len` before indexing.
  attrs []string
  // Name identifying the `EnumData` entry in `builtins`.
  name string
  // Value stored in this `EnumData` entry, represented by `i64`.
  value i64
}

// Error is the empty default implementation of `IError`.
pub struct Error {
}

// FSysStat carries the fields of a successful file-stat, normalized to terms
// os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
pub struct FSysStat {
pub:

  // seconds since UNIX epoch
  atime i64
  // Ctime of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  ctime i64
  // Dev of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  dev u64
  // Gid of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  gid u32
  // Ino of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  ino u64
  // Mode of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  mode u32
  // Mtime of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  mtime i64
  // Nlink of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  nlink u64
  // Rdev of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  rdev u64
  // Size of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  size u64
  // Uid of `FSysStat`. FSysStat carries the fields of a successful file-stat, normalized to terms os.Stat uses. Errno is normalized to the Linux numbers at the bf_ boundary.
  uid u32
}

// FieldData holds information about a field. Fields reside on structs.
pub struct FieldData {
pub:

  // structured attributes for `attrs`
  attributes []VAttribute

  // the attributes of the field f
  attrs []string

  // 0 for `f int`, 1 for `f &int`, 2 for `f &&int` , TODO
  indirections u8

  // `f MyInt` where `type MyInt = int`, TODO
  is_alias bool

  // `f []string` , TODO
  is_array bool

  // `f atomic int` , TODO
  is_atomic bool

  // `f chan int` , TODO
  is_chan bool

  // f is a embedded struct
  is_embed bool

  // `f Enum` where Enum is an enum
  is_enum bool

  // `f map[string]int` , TODO
  is_map bool

  // f is in a `mut:` section
  is_mut bool

  // `f ?string` , TODO
  is_option bool

  // f is in a `pub:` section
  is_pub bool

  // `f shared Abc`
  is_shared bool

  // `f Abc` where Abc is a struct , TODO
  is_struct bool

  // the name of the field f
  name string

  // the internal TypeID of the field f,
  typ int

  // if f's type was an alias of int, this will be TypeID(int)
  unaliased_typ int
}

// FunctionData holds information about a parsed function.
pub struct FunctionData {
pub:
  // Args of `FunctionData`. Iterate over `obj.args` or inspect `obj.args.len` before indexing.
  args []FunctionParam

  // structured attributes for `attrs`
  attributes []VAttribute

  // legacy flattened attributes
  attrs []string
  // Location of `FunctionData`. FunctionData holds information about a parsed function.
  location string
  // Name identifying the `FunctionData` entry in `builtins`. FunctionData holds information about a parsed function.
  name string
  // Return type of `FunctionData`. FunctionData holds information about a parsed function.
  return_type int
  // Typ of `FunctionData`. FunctionData holds information about a parsed function.
  typ int
}

// FunctionParam holds type information for function and/or method arguments.
pub struct FunctionParam {
pub:
  // Name identifying the `FunctionParam` entry in `builtins`. FunctionParam holds type information for function and/or method arguments.
  name string
  // Typ of `FunctionParam`. FunctionParam holds type information for function and/or method arguments.
  typ int
}

// GCHeapUsage contains stats about the current heap usage of your program. The fields mean
// the same with `-gc boehm` and `-gc vgc`; they are 0 with `-gc none`.
pub struct GCHeapUsage {
pub:

  // the bytes allocated since the last collection
  bytes_since_gc uint

  // the part of heap_size in free blocks
  free_bytes uint

  // the heap memory obtained from the OS, without the part returned to it
  heap_size uint

  // the bytes allocated since the program started
  total_bytes uint

  // free heap memory that was returned to the OS
  unmapped_bytes uint
}

// InputRuneIterator is an iterator over the input runes.
pub struct InputRuneIterator {
}
// Represents line64 in `builtins`. Inspect `f_address`, `f_file_name` and `f_key` on an instance.
pub struct Line64 {
pub:
  // F address of `Line64`.
  f_address u64
  // F file name referenced by `Line64`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
  f_file_name &u8
  // F key of `Line64`.
  f_key voidptr
  // F line number of `Line64`.
  f_line_number u32
  // F size of struct of `Line64`.
  f_size_of_struct u32
}

// PreallocStats is a process-wide snapshot of instrumented arena allocations.
// Counters are populated only when the program is built with `-d prealloc_stats`.
pub struct PreallocStats {
pub:
  // Allocated for `PreallocStats` in bytes. Returned by `prealloc_stats_snapshot()`.
  allocated_bytes u64
  // Allocation count of `PreallocStats`. Returned by `prealloc_stats_snapshot()`.
  allocation_count u64
  // Flag indicating enabled for `PreallocStats`. Returned by `prealloc_stats_snapshot()`.
  enabled bool
}
// Represents runes iterator in `builtins`. Returned by `string.runes_iterator()`.
pub struct RunesIterator {
}

// SliceIndex describes one overloaded `[]` index or slice part.
pub struct SliceIndex {
pub:
  // Whether `SliceIndex` has high.
  has_high bool
  // Whether `SliceIndex` has low.
  has_low bool
  // High of `SliceIndex`. SliceIndex describes one overloaded `[]` index or slice part.
  high int
  // Whether `SliceIndex` is range.
  is_range bool
  // Low of `SliceIndex`. SliceIndex describes one overloaded `[]` index or slice part.
  low int
  // Value stored in this `SliceIndex` entry, represented by `int`. SliceIndex describes one overloaded `[]` index or slice part.
  value int
}
// Represents sorted map in `builtins`. Available operations include `delete`, `free` and `keys`.
pub struct SortedMap {
pub:
  // Number of units tracked by `SortedMap`. Use this count when iterating over the corresponding data. Used by `delete()` and `keys()`.
  len int
}

// StrIntpCgenData is a storing struct used by cgen.
pub struct StrIntpCgenData {
pub:
  // D of `StrIntpCgenData`. StrIntpCgenData is a storing struct used by cgen.
  d string
  // Format of `StrIntpCgenData`. StrIntpCgenData is a storing struct used by cgen.
  fmt string
  // String of `StrIntpCgenData`. StrIntpCgenData is a storing struct used by cgen.
  str string
}

// StrIntpData is a LOW LEVEL struct, passed to V in the C code.
pub struct StrIntpData {
pub:
  // D of `StrIntpData`. Pass to `str_intp()`.
  d StrIntpMem
  // Dyn flags of `StrIntpData`. Pass to `str_intp()`.
  dyn_flags u8
  // Dyn precision of `StrIntpData`. Pass to `str_intp()`.
  dyn_precision int
  // Dyn width of `StrIntpData`. Pass to `str_intp()`.
  dyn_width int

  // fmt     u64  // expanded version for future use, 64 bit
  fmt u32
  // String of `StrIntpData`. Pass to `str_intp()`.
  str string
}

// SymbolInfo is used by print_backtrace_skipping_top_frames_msvc.
pub struct SymbolInfo {
pub:

  // Address of symbol including base address of module
  f_address u64
  // F flags of `SymbolInfo`. SymbolInfo is used by print_backtrace_skipping_top_frames_msvc.
  f_flags u32
  // F index of `SymbolInfo`. SymbolInfo is used by print_backtrace_skipping_top_frames_msvc.
  f_index u32

  // must be manually set
  f_max_name_len u32

  // Base Address of module containing this symbol
  f_mod_base u64

  // must be calloc(f_max_name_len)
  f_name u8

  // Actual length of name
  f_name_len u32

  // register holding value or pointer to value
  f_register u32
  // F reserved of `SymbolInfo`. SymbolInfo is used by print_backtrace_skipping_top_frames_msvc.
  f_reserved [2]u64

  // scope of the symbol
  f_scope u32
  // F size of `SymbolInfo`. SymbolInfo is used by print_backtrace_skipping_top_frames_msvc.
  f_size u32

  // must be 88 to be recognised by SymFromAddr
  f_size_of_struct u32

  // pdb classification
  f_tag u32

  // Type Index of symbol
  f_type_index u32

  // Value of symbol, ValuePresent should be 1
  f_value u64
}
// Represents symbol info container in `builtins`. Inspect `f_name_rest` and `syminfo` on an instance.
pub struct SymbolInfoContainer {
pub:
  // F name rest of `SymbolInfoContainer`.
  f_name_rest [254]char
  // Syminfo stored as `SymbolInfo` on `SymbolInfoContainer`.
  syminfo SymbolInfo
}
// Options for to wide in `builtins`. Pass to `string.to_wide()`.
pub struct ToWideConfig {
pub:
  // Controls from ansi for `ToWideConfig`. Used by `to_wide()`.
  from_ansi bool
}

// VAssertMetaInfo is used during assertions. An instance of it is filled in by compile time generated code, when an assertion fails.
pub struct VAssertMetaInfo {
pub:

  // the function name in which the assertion is
  fn_name string

  // the source file path of the assertion
  fpath string

  // false for assertions like `assert cond`, true for `assert cond, 'oh no'`
  has_msg bool

  // the line number of the assertion
  line_nr int

  // the left side of the infix expressions as source
  llabel string

  // the stringified *actual value* of the left side of a failed assertion
  lvalue string

  // the value of the `message` from `assert cond, message`
  message string

  // the operation of the assertion, i.e. '==', '<', 'call', etc ...
  op string

  // the right side of the infix expressions as source
  rlabel string

  // the stringified *actual value* of the right side of a failed assertion
  rvalue string

  // the actual source line of the assertion
  src string
}
// Represents v attribute in `builtins`. Inspect `arg`, `has_arg` and `kind` on an instance.
pub struct VAttribute {
pub:
  // Arg of `VAttribute`.
  arg string
  // Whether `VAttribute` has arg.
  has_arg bool
  // Kind stored as `AttributeKind` on `VAttribute`.
  kind AttributeKind
  // Name identifying the `VAttribute` entry in `builtins`.
  name string
}
// Represents v context in `builtins`. Refer to the type as `VContext` in declarations that use this module.
pub struct VContext {
}
// Represents variant data in `builtins`. Inspect `typ` on an instance.
pub struct VariantData {
pub:
  // Typ of `VariantData`.
  typ int
}
// Options for wrap in `builtins`. Pass to `string.wrap()`.
pub struct WrapConfig {
pub:
  // Set end when constructing `WrapConfig`. Defaults to `'\n'`. Used by `wrap()`.
  end string

  // Defaults to `80` when omitted from the `WrapConfig` initializer.
  width int
}

// array is a struct, used for denoting all array types in V.
// `.data` is a void pointer to the backing heap memory block,
// which avoids using generics and thus without generating extra
// code for every type.
pub struct array {
pub:

  // capacity of the array in elements.
  cap int
  // Data of `array`. Used by `ensure_cap()` and `repeat_to_depth()`.
  data voidptr

  // size in bytes of one element in the array.
  element_size int
  // Flags of `array`. Used by `ensure_cap()` and `delete_many()`.
  flags ArrayFlags

  // length of the array in elements.
  len int

  // in bytes (should be `uint`), to avoid copying data while making slices, unless it starts changing
  offset int
}

// map is the pointer-sized internal representation of a V `map` type.
pub struct map {
pub:

  // Number of key-values currently in the hashmap
  len int
}
// Represents string in `builtins`. Pass to `SortedMap.delete()` and `compare_strings()`.
pub struct string {
pub:

  // the length of the .str field, excluding the ending 0 byte. It is always equal to strlen(.str).
  len int

  // points to a C style 0 terminated string of bytes.
  str &u8
}

// See https://learn.microsoft.com/en-us/windows/win32/winprog/windows-data-types
// See https://www.codeproject.com/KB/string/cppstringguide1.aspx
pub type C
// Represents function exit cb in `builtins`. Pass to `at_exit()`.
pub type FnExitCb

// FnGC_WarnCB is the type of the callback, that you have to define, if you want to redirect GC warnings and handle them.
// Note: GC warnings are silenced by default. Use gc_set_warn_proc/1 to set your own handler for them.
pub type FnGC_WarnCB
