import "core:container/small_array"


// Deprecation Notice: Prefer using `[dynamic; N]T` (fixed capacity dynamic arrays).
package container_small_array

  // Returns the capacity of the small-array.
  cap :: proc(a: $A/Small_Array) -> int

  // Sets the length of the small-array to 0.
  clear :: proc(a: ^$A/Small_Array($N, $T))

  // Decreases the length of the small-array by the given amount. The elements are therefore not really removed and can be recovered by calling `resize`.
  consume :: proc(a: ^$A/Small_Array($N, $T), count: int, loc := #caller_location)

  // Get a copy of the item at the specified position. This operation assumes that the small-array is large enough.
  get :: proc(a: $A/Small_Array($N, $T), index: int) -> T

  // Get a pointer to the item at the specified position. This operation assumes that the small-array is large enough.
  get_ptr :: proc(a: ^$A/Small_Array($N, $T), index: int) -> ^T

  // Get a pointer to the item at the specified position.
  get_ptr_safe :: proc(a: ^$A/Small_Array($N, $T), index: int) -> (^T, bool)

  // Attempt to get a copy of the item at the specified position.
  get_safe :: proc(a: $A/Small_Array($N, $T), index: int) -> (T, bool)

  // Tries to insert an element at the specified position.
  inject_at :: proc(a: ^$A/Small_Array($N, $T), item: T, index: int) -> bool

  // Returns the amount of items in the small-array.
  len :: proc(a: $A/Small_Array) -> int

  // Tries to resize the small-array to the specified length.
  non_zero_resize :: proc(a: ^$A/Small_Array, length: int)

  // Removes the element at the specified index while retaining order.
  ordered_remove :: proc(a: ^$A/Small_Array($N, $T), index: int, loc := #caller_location)

  // Removes and returns the last element of the small-array. This operation assumes that the small-array is not empty.
  pop_back :: proc(a: ^$A/Small_Array($N, $T), loc := #caller_location) -> T

  // Attempts to remove and return the last element of the small array. Unlike `pop_back`, it does not assume that the array is non-empty.
  pop_back_safe :: proc(a: ^$A/Small_Array($N, $T)) -> (item: T, ok: bool)

  // Removes and returns the first element of the small-array. This operation assumes that the small-array is not empty.
  pop_front :: proc(a: ^$A/Small_Array($N, $T), loc := #caller_location) -> T

  // Attempts to remove and return the first element of the small array. Unlike `pop_front`, it does not assume that the array is non-empty.
  pop_front_safe :: proc(a: ^$A/Small_Array($N, $T)) -> (item: T, ok: bool)

  // Attempts to add the given element to the end.
  push_back :: proc(a: ^$A/Small_Array($N, $T), item: T) -> bool

  // Attempts to append all elements to the small-array returning false if there is not enough space to fit all of them.
  push_back_elems :: proc(a: ^$A/Small_Array($N, $T), items: ..T) -> bool

  // Attempts to add the given element at the beginning. This operation assumes that the small-array is not empty.
  push_front :: proc(a: ^$A/Small_Array($N, $T), item: T) -> bool

  // Tries to resize the small-array to the specified length.
  resize :: proc(a: ^$A/Small_Array($N, $T), length: int)

  // Set the element at the specified position to the given value. This operation assumes that the small-array is large enough.
  set :: proc(a: ^$A/Small_Array($N, $T), index: int, item: T)

  // Returns a slice of the data.
  slice :: proc(a: ^$A/Small_Array($N, $T)) -> []T

  // Returns how many more items the small-array could fit.
  space :: proc(a: $A/Small_Array) -> int

  // Removes the element at the specified index without retaining order.
  unordered_remove :: proc(a: ^$A/Small_Array($N, $T), index: int, loc := #caller_location)
