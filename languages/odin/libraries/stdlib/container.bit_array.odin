import "core:container/bit_array"


// A dynamically-sized array of bits.
package container_dynamic_bit_array

  // Sets all values in the `Bit_Array` to zero.
  clear :: proc(ba: ^Bit_Array)

  // A helper function to create a `Bit_Array` with optional bias, in case your smallest index is non-zero (including negative).
  create :: proc(max_index: int, min_index: int = 0, allocator := context.allocator, loc := #caller_location) -> (res: ^Bit_Array, ok: bool)

  // A helper function to create a `Bit_Array` from an enum `E`.
  create_from_enum :: proc($T: typeid, allocator := context.allocator) -> (res: ^Bit_Array, ok: bool) where intrinsics.type_is_enum(T)

  // Deallocates the `Bit_Array` and its backing storage
  destroy :: proc(ba: ^Bit_Array)

  // Gets the state of a bit in the `Bit_Array`.
  get :: proc(ba: ^Bit_Array, #any_int index: int) -> (res: bool, ok: bool)

  // A helper function to initialize a `Bit_Array` with optional bias, in case your smallest index is non-zero (including negative).
  init :: proc(res: ^Bit_Array, max_index: int, min_index: int = 0, allocator := context.allocator) -> (ok: bool)

  // Returns the next bit, including its set-state. ok=false once exhausted.
  iterate_by_all :: proc(it: ^Bit_Array_Iterator) -> (set: bool, index: int, ok: bool)

  // Returns the next *set* bit, for example if `0b1010`, then the iterator will return index={1, 3} over two calls.
  iterate_by_set :: proc(it: ^Bit_Array_Iterator) -> (index: int, ok: bool)

  // Returns the next *unset* bit, for example if `0b1010`, then the iterator will return index={0, 2} over two calls.
  iterate_by_unset :: proc(it: ^Bit_Array_Iterator) -> (index: int, ok: bool)

  // Gets the length of set and unset valid bits in the `Bit_Array`.
  len :: proc(ba: ^Bit_Array) -> (length: int)

  // Wraps a `Bit_Array` into an `Bit_Array_Iterator`.
  make_iterator :: proc(ba: ^Bit_Array) -> (it: Bit_Array_Iterator)

  // Sets the state of a bit in the `Bit_Array`.
  set :: proc(ba: ^Bit_Array, #any_int index: int, set_to: bool = true, allocator := context.allocator) -> (ok: bool)

  // Shrinks the `Bit_Array`'s backing storage to the smallest possible size.
  shrink :: proc(ba: ^Bit_Array)

  // Sets the state of a bit in the `Bit_Array`.
  unsafe_set :: proc(ba: ^Bit_Array, bit: int)

  // Unsets the state of a bit in the `Bit_Array`.
  unsafe_unset :: proc(b: ^Bit_Array, bit: int)
