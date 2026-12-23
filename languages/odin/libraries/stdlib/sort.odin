import "core:sort"

// Use `import "core:sort"` for sort support. The module provides `bubble_sort`, `bubble_sort_proc`, `compare_bools` and `compare_f32s`.
package sort

  // Sorts a slice of ordered elements in place using bubble sort, in ascending order.
  bubble_sort :: proc(array: $A/[]$T)

  // Sorts a slice in place using bubble sort, ordered by the given comparator.
  bubble_sort_proc :: proc(array: $A/[]$T, f: proc(T, T) -> int)

  // Compares two booleans for ordering, where `false` is considered less than `true`.
  compare_bools :: proc(a, b: bool) -> int

  // Compares two `f32` values for ordering.
  compare_f32s :: proc(a, b: f32) -> int

  // Compares two `f64` values for ordering.
  compare_f64s :: proc(a, b: f64) -> int

  // Compares two `i16` values for ordering.
  compare_i16s :: proc(a, b: i16) -> int

  // Compares two `i32` values for ordering.
  compare_i32s :: proc(a, b: i32) -> int

  // Compares two `i64` values for ordering.
  compare_i64s :: proc(a, b: i64) -> int

  // Compares two `i8` values for ordering.
  compare_i8s :: proc(a, b: i8) -> int

  // Compares two `int` values for ordering.
  compare_ints :: proc(a, b: int) -> int

  // Compares two strings lexicographically (byte-wise) for ordering.
  compare_strings :: proc(a, b: string) -> int

  // Compares two `u16` values for ordering.
  compare_u16s :: proc(a, b: u16) -> int

  // Compares two `u32` values for ordering.
  compare_u32s :: proc(a, b: u32) -> int

  // Compares two `u64` values for ordering.
  compare_u64s :: proc(a, b: u64) -> int

  // Compares two `u8` values for ordering.
  compare_u8s :: proc(a, b: u8) -> int

  // Compares two `uint` values for ordering.
  compare_uints :: proc(a, b: uint) -> int

  // Sorts a slice of ordered elements in place using heap sort, in ascending order.
  heap_sort :: proc(array: $A/[]$T)

  // Sorts a slice in place using heap sort, ordered by the given comparator.
  heap_sort_proc :: proc(array: $A/[]$T, f: proc(T, T) -> int)

  // Reports whether the elements of an `Interface` are in ascending order.
  is_sorted :: proc(it: Interface) -> bool

  // Sorts a slice of ordered elements in place, in ascending order. It is the same sort as `slice.sort`.
  quick_sort :: proc(array: $A/[]$T)

  // Sorts a slice in place, ordered by the given comparator. It is the same sort as `slice.sort_by`.
  quick_sort_proc :: proc(array: $A/[]$T, f: proc(T, T) -> int)

  // Wraps an `Interface` so that the ordering is reversed, making the sorting procedures sort the elements in descending order.
  reverse_interface :: proc(it: ^Interface) -> Interface

  // Sorts the elements of an `Interface` in descending order, in place, keeping equal elements in their original order.
  reverse_sort :: proc(it: Interface)

  // Rotates the elements of an `Interface` in the range `[a, b)` so that the element at index `m` becomes the first element of the range.
  rotate :: proc(it: Interface, a, m, b: int)

  // Creates an `Interface` over the given slice of ordered elements, for use with the sorting procedures.
  slice_interface :: proc(s: ^$T/[]$E) -> Interface where ORD(E)

  // Sorts the elements of an `Interface` in place, keeping equal elements in their original order.
  sort :: proc(it: Interface)

  // Swaps `n` elements beginning at index `a` with the `n` elements beginning at index `b`.
  swap_range :: proc(it: Interface, a, b, n: int)
