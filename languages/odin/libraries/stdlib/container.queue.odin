import "core:container/queue"

// Use `import "core:container/queue"` for queue support. The module provides `back`, `back_ptr`, `cap` and `clear`.
package container_queue

  // Get the element at the back of the queue.
  back :: proc(q: ^$Q/Queue($T), loc := #caller_location) -> T

  // Get a pointer to the element at the back of the queue.
  back_ptr :: proc(q: ^$Q/Queue($T), loc := #caller_location) -> ^T

  // Return the capacity of the queue.
  cap :: proc(q: $Q/Queue($T)) -> int

  // Reset the queue's length and offset to zero, letting it write new elements over old memory, in effect clearing the accessible contents.
  clear :: proc(q: ^$Q/Queue($T))

  // Consume `n` elements from the back of the queue.
  consume_back :: proc(q: ^$Q/Queue($T), n: int, loc := #caller_location)

  // Consume `n` elements from the front of the queue.
  consume_front :: proc(q: ^$Q/Queue($T), n: int, loc := #caller_location)

  // Delete memory that has been dynamically allocated from a `Queue` that was setup with `init`.
  destroy :: proc(q: ^$Q/Queue($T))

  // Get the element at the front of the queue.
  front :: proc(q: ^$Q/Queue($T), loc := #caller_location) -> T

  // Get a pointer to the element at the front of the queue.
  front_ptr :: proc(q: ^$Q/Queue($T), loc := #caller_location) -> ^T

  // Get the element at index `i`.
  get :: proc(q: ^$Q/Queue($T), #any_int i: int, loc := #caller_location) -> T

  // Get a pointer to the element at index `i`.
  get_ptr :: proc(q: ^$Q/Queue($T), #any_int i: int, loc := #caller_location) -> ^T

  // Initialize a `Queue` with a starting `capacity` and an `allocator`.
  init :: proc(q: ^$Q/Queue($T), capacity := DEFAULT_CAPACITY, allocator := context.allocator, loc := #caller_location) -> runtime.Allocator_Error

  // Initialize a `Queue` from a fixed `backing` slice into which modifications are made directly.
  init_from_slice :: proc(q: ^$Q/Queue($T), backing: []T) -> bool

  // Initialize a `Queue` from a fixed `backing` slice into which modifications are made directly.
  init_with_contents :: proc(q: ^$Q/Queue($T), backing: []T) -> bool

  // Return the length of the queue.
  len :: proc(q: $Q/Queue($T)) -> int

  // Pop an element from the back of the queue.
  pop_back :: proc(q: ^$Q/Queue($T), loc := #caller_location) -> (elem: T)

  // Pop an element from the back of the queue if one exists and return true. Otherwise, return a nil element and false.
  pop_back_safe :: proc(q: ^$Q/Queue($T)) -> (elem: T, ok: bool)

  // Pop an element from the front of the queue
  pop_front :: proc(q: ^$Q/Queue($T), loc := #caller_location) -> (elem: T)

  // Pop an element from the front of the queue if one exists and return true. Otherwise, return a nil element and false.
  pop_front_safe :: proc(q: ^$Q/Queue($T)) -> (elem: T, ok: bool)

  // Push an element to the back of the queue.
  push_back :: proc(q: ^$Q/Queue($T), elem: T, loc := #caller_location) -> (ok: bool, err: runtime.Allocator_Error)

  // Push many elements at once to the back of the queue.
  push_back_elems :: proc(q: ^$Q/Queue($T), elems: ..T, loc := #caller_location) -> (ok: bool, err: runtime.Allocator_Error)

  // Push an element to the front of the queue.
  push_front :: proc(q: ^$Q/Queue($T), elem: T, loc := #caller_location) -> (ok: bool, err: runtime.Allocator_Error)

  // Reserve enough space in the queue for at least the specified capacity.
  reserve :: proc(q: ^$Q/Queue($T), capacity: int, loc := #caller_location) -> runtime.Allocator_Error

  // Set the element at index `i` to `val`.
  set :: proc(q: ^$Q/Queue($T), #any_int i: int, val: T, loc := #caller_location)

  // Shrink a queue's dynamically allocated array.
  shrink :: proc(q: ^$Q/Queue($T), temp_allocator := context.temp_allocator, loc := #caller_location)

  // Return the remaining space in the queue.
  space :: proc(q: $Q/Queue($T)) -> int
