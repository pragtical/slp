import "core:container/xar"

// Use `import "core:container/xar"` for xar support. The module provides `array_cap`, `array_clear`, `array_destroy` and `array_get`.
package container_xar

  // Returns the number of allocated elements
  array_cap :: proc(x: $X/Array($T, $SHIFT)) -> int

  // Resets the array's length to zero without freeing memory. Allocated chunks are retained for reuse.
  array_clear :: proc(x: ^$X/Array($T, $SHIFT))

  // Frees all allocated chunks and resets the exponential array.
  array_destroy :: proc(x: ^$X/Array($T, $SHIFT))

  // Get a copy of the element at the specified index.
  array_get :: proc(x: ^$X/Array($T, $SHIFT), #any_int index: int, loc := #caller_location) -> (val: T)

  // Get a pointer to the element at the specified index.
  array_get_ptr :: proc(x: ^$X/Array($T, $SHIFT), #any_int index: int, loc := #caller_location) -> (val: ^T)

  // No bounds checking
  array_get_ptr_unsafe :: proc(x: ^$X/Array($T, $SHIFT), #any_int index: int) -> (val: ^T)

  // Initializes an exponential array with the given allocator.
  array_init :: proc(x: ^$X/Array($T, $SHIFT), allocator := context.allocator)

  // Advance the iterator and returns a pointer to the next element.
  array_iterate_by_ptr :: proc(it: ^Array_Iterator($T, $SHIFT)) -> (val: ^T, idx: int, ok: bool)

  // Advance the iterator and returns the next element.
  array_iterate_by_val :: proc(it: ^Array_Iterator($T, $SHIFT)) -> (val: T, idx: int, ok: bool)

  // Create an iterator for traversing the exponential array.
  array_iterator :: proc(xar: ^$X/Array($T, $SHIFT)) -> Array_Iterator(T, SHIFT)

  // Returns the length of the exponential-array
  array_len :: proc(x: $X/Array($T, $SHIFT)) -> int
  // Array linear search for `container.xar`. When `val == elem`, returns `i, true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/xar.odin#L406)
  array_linear_search :: proc(x: ^$X/Array($T, $SHIFT), elem: T) -> (index: int, found: bool) where intrinsics.type_is_comparable(T)

  // `pop` will remove and return the end value of an exponential array `x` and reduces the length of the array by 1.
  array_pop :: proc(x: ^$X/Array($T, $SHIFT), loc := #caller_location) -> (val: T)

  // `pop_safe` trys to remove and return the end value of dynamic array `x` and reduces the length of the array by 1. If the operation is not possible, it will return false.
  array_pop_safe :: proc(x: ^$X/Array($T, $SHIFT)) -> (val: T, ok: bool)

  // Append an element to the end of the exponential array. Allocates a new chunk if necessary. Existing elements aren't moved, and their pointers remain stable.
  array_push_back_elem :: proc(x: ^$X/Array($T, $SHIFT), value: T, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Append an element and return a stable pointer to it. This is useful when you need to initialize a complex struct in-place or retain a reference to the newly added element.
  array_push_back_elem_and_get_ptr :: proc(x: ^$X/Array($T, $SHIFT), value: T, loc := #caller_location) -> (ptr: ^T, err: runtime.Allocator_Error)

  // Append multiple elements to the end of the exponential array.
  array_push_back_elems :: proc(x: ^$X/Array($T, $SHIFT), values: ..T, loc := #caller_location) -> (n: int, err: runtime.Allocator_Error)

  // Set the element at the specified index to the given value.
  array_set :: proc(x: ^$X/Array($T, $SHIFT), #any_int index: int, value: T, loc := #caller_location)

  // `unordered_remove` removed the element at the specified `index`. It does so by replacing the current end value with the old value, and reducing the length of the exponential array by 1.
  array_unordered_remove :: proc(x: ^$X/Array($T, $SHIFT), #any_int index: int, loc := #caller_location)
  // Returns `array_cap(x.array)`.
  freelist_cap :: proc(x: $X/Freelist_Array($T, $SHIFT)) -> int
  // Freelist clear for `container.xar`. Updates `x.freelist`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L23)
  freelist_clear :: proc(x: ^$X/Freelist_Array($T, $SHIFT))
  // Freelist destroy for `container.xar`. Updates `x.freelist`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L18)
  freelist_destroy :: proc(x: ^$X/Freelist_Array($T, $SHIFT))
  // Returns `array_get(&x.array, index, loc)`.
  freelist_get :: proc(x: ^$X/Freelist_Array($T, $SHIFT), #any_int index: int, loc := #caller_location) -> T
  // Returns `array_get_ptr(&x.array, index, loc)`.
  freelist_get_ptr :: proc(x: ^$X/Freelist_Array($T, $SHIFT), #any_int index: int, loc := #caller_location) -> ^T
  // Freelist init for `container.xar`. Updates `x.freelist`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L13)
  freelist_init :: proc(x: ^$X/Freelist_Array($T, $SHIFT), allocator := context.allocator)
  // Freelist is freed for `container.xar`. When `current == ptr`, returns `true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L108)
  freelist_is_freed :: proc(x: ^$X/Freelist_Array($T, $SHIFT), #any_int index: int) -> bool
  // Freelist iterate by pointer for `container.xar`. Updates `it.idx`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L145)
  freelist_iterate_by_ptr :: proc(it: ^Freelist_Iterator($T, $SHIFT)) -> (val: ^T, idx: int, ok: bool)
  // Freelist iterate by value for `container.xar`. Updates `it.idx`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L130)
  freelist_iterate_by_val :: proc(it: ^Freelist_Iterator($T, $SHIFT)) -> (val: T, idx: int, ok: bool)
  // Freelist iterator for `container.xar`. Usage: `container_xar.freelist_iterator(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L125)
  freelist_iterator :: proc(x: ^$X/Freelist_Array($T, $SHIFT)) -> Freelist_Iterator(T, SHIFT)
  // Returns `x.array.len`.
  freelist_len :: proc(x: $X/Freelist_Array($T, $SHIFT)) -> int
  // Freelist linear search for `container.xar`. Usage: `container_xar.freelist_linear_search(x, ptr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L64)
  freelist_linear_search :: proc(x: ^$X/Freelist_Array($T, $SHIFT), ptr: ^T) -> (index: int, found: bool)
  // Freelist pop for `container.xar`. Updates `x.freelist`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L49)
  freelist_pop :: proc(x: ^$X/Freelist_Array($T, $SHIFT), #any_int index: int, loc := #caller_location) -> T
  // Freelist push for `container.xar`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L44)
  freelist_push :: proc(x: ^$X/Freelist_Array($T, $SHIFT), value: T, loc := #caller_location) -> (ptr: ^T, err: runtime.Allocator_Error)
  // Freelist push with index for `container.xar`. Requires `found`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L29)
  freelist_push_with_index :: proc(x: ^$X/Freelist_Array($T, $SHIFT), value: T, loc := #caller_location) -> (ptr: ^T, index: int, err: runtime.Allocator_Error)
  // Freelist release for `container.xar`. Updates `x.freelist`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L57)
  freelist_release :: proc(x: ^$X/Freelist_Array($T, $SHIFT), #any_int index: int, loc := #caller_location)
  // Freelist set for `container.xar`. Delegates to `array_set(&x.array, index, value, loc)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/xar/freelist.odin#L93)
  freelist_set :: proc(x: ^$X/Freelist_Array($T, $SHIFT), #any_int index: int, value: T, loc := #caller_location)
