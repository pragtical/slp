import "core:mem"


// Various allocators and provides helpers for dealing with memory, pointers and slices.
package mem

  // Callback type for when tracking allocator runs into a bad free.
  Tracking_Allocator_Bad_Free_Callback :: proc(t: ^Tracking_Allocator, memory: rawptr, location: runtime.Source_Code_Location)

  // Align rawptr backwards.
  align_backward :: proc(ptr: rawptr, align: uintptr) -> rawptr

  // Align int backwards.
  align_backward_int :: proc(ptr, align: int) -> int

  // Align uint backwards.
  align_backward_uint :: proc(ptr, align: uint) -> uint

  // Align uintptr backwards.
  align_backward_uintptr :: proc(ptr, align: uintptr) -> uintptr

  // General-purpose align formula.
  align_formula :: proc(size, align: int) -> int

  // Align pointer forward.
  align_forward :: proc(ptr: rawptr, align: uintptr) -> rawptr

  // Obtain the slice, pointing to the contents of `any`.
  any_to_bytes :: proc(val: any) -> []byte

  // Arena allocator.
  arena_allocator :: proc(arena: ^Arena) -> Allocator

  // Free all memory back to the arena allocator.
  arena_free_all :: proc(a: ^Arena)

  // Initialize an arena.
  arena_init :: proc(a: ^Arena, data: []byte)

  // Start a temporary memory region.
  begin_arena_temp_memory :: proc(a: ^Arena) -> Arena_Temp_Memory

  // Buddy allocator.
  buddy_allocator :: proc(b: ^Buddy_Allocator) -> Allocator

  // Allocate memory from a buddy allocator.
  buddy_allocator_alloc :: proc(b: ^Buddy_Allocator, size: uint) -> (rawptr, Allocator_Error)

  // Allocate memory from a buddy allocator.
  buddy_allocator_alloc_bytes :: proc(b: ^Buddy_Allocator, size: uint) -> ([]byte, Allocator_Error)

  // Allocate non-initialized memory from a buddy allocator.
  buddy_allocator_alloc_bytes_non_zeroed :: proc(b: ^Buddy_Allocator, size: uint) -> ([]byte, Allocator_Error)

  // Allocate non-initialized memory from a buddy allocator.
  buddy_allocator_alloc_non_zeroed :: proc(b: ^Buddy_Allocator, size: uint) -> (rawptr, Allocator_Error)

  // Free memory back to the buddy allocator.
  buddy_allocator_free :: proc(b: ^Buddy_Allocator, ptr: rawptr) -> Allocator_Error

  // Free all memory back to the buddy allocator.
  buddy_allocator_free_all :: proc(b: ^Buddy_Allocator)

  // Initialize a buddy allocator.
  buddy_allocator_init :: proc(b: ^Buddy_Allocator, data: []byte, alignment: uint, loc := #caller_location)

  // Coalesce contiguous blocks in a range of blocks into one.
  buddy_block_coalescence :: proc(head, tail: ^Buddy_Block)

  // Find the best block for storing a given size in a range of blocks.
  buddy_block_find_best :: proc(head, tail: ^Buddy_Block, size: uint) -> ^Buddy_Block

  // Obtain the next buddy block.
  buddy_block_next :: proc(block: ^Buddy_Block) -> ^Buddy_Block

  // Get required block size to fit in the allocation as well as the alignment padding.
  buddy_block_size_required :: proc(b: ^Buddy_Allocator, size: uint) -> uint

  // Split the block into two, by truncating the given block to a given size.
  buddy_block_split :: proc(block: ^Buddy_Block, size: uint) -> ^Buddy_Block

  // Create a dynamic array from slice.
  buffer_from_slice :: proc(backing: $T/[]$E) -> [dynamic]E

  // Calculate the padding for header preceding aligned data.
  calc_padding_with_header :: proc(ptr: uintptr, align: uintptr, header_size: int) -> int

  // Check if the memory range defined by a slice is zero-filled.
  check_zero :: proc(data: []byte) -> bool

  // Check if the memory range defined defined by a pointer is zero-filled.
  check_zero_ptr :: proc(ptr: rawptr, len: int) -> bool

  // Compare two memory ranges defined by slices.
  compare :: proc(a, b: []byte) -> int

  // Compare two memory ranges defined by byte pointers.
  compare_byte_ptrs :: proc(a, b: ^byte, n: int) -> int

  // Compare two memory ranges defined by pointers.
  compare_ptrs :: proc(a, b: rawptr, n: int) -> int
  // Compat allocator for `mem`. Usage: `mem.compat_allocator(rra)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/allocators.odin#L2657)
  compat_allocator :: proc(rra: ^Compat_Allocator) -> Allocator
  // Compat allocator init for `mem`. Updates `rra.parent`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/allocators.odin#L2652)
  compat_allocator_init :: proc(rra: ^Compat_Allocator, allocator := context.allocator)

  // Create a context with a given allocator.
  context_from_allocator :: proc(a: Allocator) -> type_of(context)

  // Copy bytes from one memory range to another.
  copy :: proc(dst, src: rawptr, len: int) -> rawptr

  // Copy bytes between two non-overlapping memory ranges.
  copy_non_overlapping :: proc(dst, src: rawptr, len: int) -> rawptr

  // Allocate memory from a dynamic arena.
  dynamic_arena_alloc :: proc(a: ^Dynamic_Arena, size: int, alignment: int = DEFAULT_ALIGNMENT, loc := #caller_location) -> (rawptr, Allocator_Error)

  // Allocate memory from a dynamic arena.
  dynamic_arena_alloc_bytes :: proc(a: ^Dynamic_Arena, size: int, alignment: int = DEFAULT_ALIGNMENT, loc := #caller_location) -> ([]byte, Allocator_Error)

  // Allocate non-initialized memory from a dynamic arena.
  dynamic_arena_alloc_bytes_non_zeroed :: proc(a: ^Dynamic_Arena, size: int, alignment: int = DEFAULT_ALIGNMENT, loc := #caller_location) -> ([]byte, Allocator_Error)

  // Allocate non-initialized memory from a dynamic arena.
  dynamic_arena_alloc_non_zeroed :: proc(a: ^Dynamic_Arena, size: int, alignment: int = DEFAULT_ALIGNMENT, loc := #caller_location) -> (rawptr, Allocator_Error)

  // Dynamic arena allocator.
  dynamic_arena_allocator :: proc(a: ^Dynamic_Arena) -> Allocator

  // Destroy a dynamic arena.
  dynamic_arena_destroy :: proc(a: ^Dynamic_Arena)

  // Free all memory back to the dynamic arena allocator.
  dynamic_arena_free_all :: proc(a: ^Dynamic_Arena, loc := #caller_location)

  // Reset a dynamic arena allocator.
  dynamic_arena_reset :: proc(a: ^Dynamic_Arena, loc := #caller_location)

  // End a temporary memory region.
  end_arena_temp_memory :: proc(tmp: Arena_Temp_Memory)

  // Free all allocations.
  free_all :: proc(allocator := context.allocator, loc := #caller_location) -> Allocator_Error

  // Check if a pointer is aligned.
  is_aligned :: proc(x: rawptr, align: int) -> bool

  // Create a value of the any type.
  make_any :: proc(data: rawptr, id: typeid) -> any

  // Mutex allocator.
  mutex_allocator :: proc(m: ^Mutex_Allocator) -> Allocator

  // Initialize the mutex allocator.
  mutex_allocator_init :: proc(m: ^Mutex_Allocator, backing_allocator: Allocator)

  // Nil allocator.
  nil_allocator :: proc() -> Allocator

  // Panic allocator.
  panic_allocator :: proc() -> Allocator

  // Create a byte slice from pointer and length.
  ptr_to_bytes :: proc(ptr: ^$T, len := 1) -> []byte

  // Query allocator features.
  query_features :: proc(allocator: Allocator, loc := #caller_location) -> (set: Allocator_Mode_Set)

  // Copy the value from a pointer into a value.
  reinterpret_copy :: proc($T: typeid, ptr: rawptr) -> (value: T)

  // Rollback stack allocator.
  rollback_stack_allocator :: proc(stack: ^Rollback_Stack) -> Allocator

  // Destroy a rollback stack.
  rollback_stack_destroy :: proc(stack: ^Rollback_Stack)

  // Initialize the rollback stack allocator using a fixed backing buffer.
  rollback_stack_init_buffered :: proc(stack: ^Rollback_Stack, buffer: []byte, location := #caller_location)

  // Scratch allocator.
  scratch_allocator :: proc(allocator: ^Scratch) -> Allocator

  // Free all data associated with a scratch allocator.
  scratch_destroy :: proc(s: ^Scratch)

  // Free memory back to the scratch allocator.
  scratch_free :: proc(s: ^Scratch, ptr: rawptr, loc := #caller_location) -> Allocator_Error

  // Free all memory back to the scratch allocator.
  scratch_free_all :: proc(s: ^Scratch, loc := #caller_location)

  // Initialize a scratch allocator.
  scratch_init :: proc(s: ^Scratch, size: int, backup_allocator := context.allocator) -> Allocator_Error

  // Set each byte of a memory range to a specific value.
  set :: proc(data: rawptr, value: byte, len: int) -> rawptr

  // Check whether two objects are equal on binary level.
  simple_equal :: proc(a, b: $T) -> bool where intrinsics.type_is_simple_compare(T)

  // Transmute slice to a different type.
  slice_data_cast :: proc($T: typeid/[]$A, slice: $S/[]$B) -> T

  // Construct a slice from pointer and length.
  slice_ptr :: proc(ptr: ^$T, len: int) -> []T

  // Obtain a byte slice from any slice.
  slice_to_bytes :: proc(slice: $E/[]$T) -> []byte

  // Obtain data and length of a slice.
  slice_to_components :: proc(slice: $E/[]$T) -> (data: ^T, len: int)

  // Small stack allocator.
  small_stack_allocator :: proc(stack: ^Small_Stack) -> Allocator

  // Free all memory back to the small stack allocator.
  small_stack_free_all :: proc(s: ^Small_Stack)

  // Initialize a small stack allocator.
  small_stack_init :: proc(s: ^Small_Stack, data: []byte)

  // Stack allocator.
  stack_allocator :: proc(stack: ^Stack) -> Allocator

  // Free all memory back to the stack allocator.
  stack_free_all :: proc(s: ^Stack, loc := #caller_location)

  // Initialize a stack allocator.
  stack_init :: proc(s: ^Stack, data: []byte)

  // Tracking allocator.
  tracking_allocator :: proc(data: ^Tracking_Allocator) -> Allocator

  // Alternative behavior for a bad free: Store in `bad_free_array`. If you use this, then you must make sure to check Tracking_Allocator.bad_free_array at some point.
  tracking_allocator_bad_free_callback_add_to_array :: proc(t: ^Tracking_Allocator, memory: rawptr, location: runtime.Source_Code_Location)

  // Default behavior for a bad free: Crash with error message that says where the bad free happened.
  tracking_allocator_bad_free_callback_panic :: proc(t: ^Tracking_Allocator, memory: rawptr, location: runtime.Source_Code_Location)

  // Clear the tracking allocator.
  tracking_allocator_clear :: proc(t: ^Tracking_Allocator)

  // Destroy the tracking allocator.
  tracking_allocator_destroy :: proc(t: ^Tracking_Allocator)

  // Initialize the tracking allocator.
  tracking_allocator_init :: proc(t: ^Tracking_Allocator, backing_allocator: Allocator, internals_allocator := context.allocator)

  // Reset the tracking allocator.
  tracking_allocator_reset :: proc(t: ^Tracking_Allocator)

  // Set each byte of a memory range to zero.
  zero :: proc(data: rawptr, len: int) -> rawptr

  // Set each byte of a memory range to zero.
  zero_explicit :: proc(data: rawptr, len: int) -> rawptr

  // Zero-fill the memory of an object.
  zero_item :: proc(item: $P/^$T) -> P

  // Zero-fill the memory of the slice.
  zero_slice :: proc(data: $T/[]$E) -> T
