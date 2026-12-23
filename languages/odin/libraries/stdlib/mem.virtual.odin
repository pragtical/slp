import "core:mem/virtual"


// A platform agnostic way to reserve/commit/decommit virtual memory.
package mem_virtual
  // Alloc from memory block for `mem.virtual`. When `block == nil`, returns `nil, .Out_Of_Memory`. Requires `pmblock.committed <= pmblock.reserved`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual.odin#L126)
  alloc_from_memory_block :: proc(block: ^Memory_Block, min_size, alignment: uint, default_commit_size: uint = 0) -> (data: []byte, err: Allocator_Error)

  // Create an `Allocator` from the provided `Arena`
  arena_allocator :: proc(arena: ^Arena) -> mem.Allocator

  // Asserts that all uses of `Arena_Temp` has been used by an `Arena`
  arena_check_temp :: proc(arena: ^Arena, loc := #caller_location)

  // Frees all of the memory allocated by the arena and zeros all of the values of an arena. A buffer based arena does not `delete` the provided `[]byte` bufffer.
  arena_destroy :: proc(arena: ^Arena, loc := #caller_location)

  // Deallocates all but the first memory block of the arena and resets the allocator's usage to 0.
  arena_free_all :: proc(arena: ^Arena, loc := #caller_location)

  // Ability to bootstrap allocate a struct with an arena within the struct itself using the growing variant strategy.
  arena_growing_bootstrap_new_by_name :: proc($T: typeid, $field_name: string, minimum_block_size: uint = DEFAULT_ARENA_GROWING_MINIMUM_BLOCK_SIZE) -> (ptr: ^T, err: Allocator_Error)

  // Ability to bootstrap allocate a struct with an arena within the struct itself using the growing variant strategy.
  arena_growing_bootstrap_new_by_offset :: proc($T: typeid, offset_to_arena: uintptr, minimum_block_size: uint = DEFAULT_ARENA_GROWING_MINIMUM_BLOCK_SIZE) -> (ptr: ^T, err: Allocator_Error)

  // Frees the last memory block of a Growing Arena
  arena_growing_free_last_memory_block :: proc(arena: ^Arena, loc := #caller_location)

  // Initialization of an `Arena` to be a `.Buffer` variant. A buffer arena contains single `Memory_Block` created from a user provided []byte.
  arena_init_buffer :: proc(arena: ^Arena, buffer: []byte) -> (err: Allocator_Error)

  // Initialization of an `Arena` to be a `.Growing` variant. A growing arena is a linked list of `Memory_Block`s allocated with virtual memory.
  arena_init_growing :: proc(arena: ^Arena, reserved: uint = DEFAULT_ARENA_GROWING_MINIMUM_BLOCK_SIZE) -> (err: Allocator_Error)

  // Initialization of an `Arena` to be a `.Static` variant. A static arena contains a single `Memory_Block` allocated with virtual memory.
  arena_init_static :: proc(arena: ^Arena, reserved: uint = DEFAULT_ARENA_STATIC_RESERVE_SIZE, commit_size: uint = DEFAULT_ARENA_STATIC_COMMIT_SIZE) -> (err: Allocator_Error)

  // Ability to bootstrap allocate a struct with an arena within the struct itself using the static variant strategy.
  arena_static_bootstrap_new_by_name :: proc($T: typeid, $field_name: string, reserved: uint) -> (ptr: ^T, err: Allocator_Error)

  // Ability to bootstrap allocate a struct with an arena within the struct itself using the static variant strategy.
  arena_static_bootstrap_new_by_offset :: proc($T: typeid, offset_to_arena: uintptr, reserved: uint) -> (ptr: ^T, err: Allocator_Error)

  // Resets the memory of a Static or Buffer arena to a specific `position` (offset) and zeroes the previously used memory.
  arena_static_reset_to :: proc(arena: ^Arena, pos: uint, loc := #caller_location) -> bool

  // Begins the section of temporary arena memory.
  arena_temp_begin :: proc(arena: ^Arena, loc := #caller_location) -> (temp: Arena_Temp)

  // Ends the section of temporary arena memory by resetting the memory to the stored position.
  arena_temp_end :: proc(temp: Arena_Temp, loc := #caller_location)

  // Ignore the use of a `arena_temp_begin` entirely by __not__ resetting to the stored position.
  arena_temp_ignore :: proc(temp: Arena_Temp, loc := #caller_location)

  // The number of bytes used across all of the arena's memory blocks, including alignment padding.
  arena_total_used :: proc(arena: ^Arena) -> uint

  // Decommits the current block's memory past `keep` bytes, or past what it has used if that is more, and returns how much was decommitted. Nothing is decommitted while an `Arena_Temp` is active, nor from a Buffer arena, whose memory is not its own. Memory past what is used is zeroed, so committing it again later gives the same zeroes back.
  arena_trim :: proc(arena: ^Arena, keep: uint) -> (decommitted: uint)
  // Commit for `mem.virtual`. Usage: `mem_virtual.commit(data, size)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual.odin#L17)
  commit :: proc(data: rawptr, size: uint) -> Allocator_Error
  // Decommit for `mem.virtual`. Usage: `mem_virtual.decommit(data, size)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual.odin#L30)
  decommit :: proc(data: rawptr, size: uint)

  // `make_aligned` allocates and initializes a slice. Like `new`, the second argument is a type, not a value. Unlike `new`, `make`'s return value is the same as the type of its argument, not a pointer to it.
  make_aligned :: proc(arena: ^Arena, $T: typeid/[]$E, #any_int len: int, alignment: uint, loc := #caller_location) -> (T, Allocator_Error)

  // `make_multi_pointer` allocates and initializes a dynamic array. Like `new`, the second argument is a type, not a value. Unlike `new`, `make`'s return value is the same as the type of its argument, not a pointer to it.
  make_multi_pointer :: proc(arena: ^Arena, $T: typeid/[^]$E, #any_int len: int, loc := #caller_location) -> (T, Allocator_Error)

  // `make_slice` allocates and initializes a slice. Like `new`, the second argument is a type, not a value. Unlike `new`, `make`'s return value is the same as the type of its argument, not a pointer to it.
  make_slice :: proc(arena: ^Arena, $T: typeid/[]$E, #any_int len: int, loc := #caller_location) -> (T, Allocator_Error)
  // Map file from file for `mem.virtual`. When `os_err != nil`, returns `nil, .Stat_Failure`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/file.odin#L28)
  map_file_from_file :: proc(f: ^os.File, flags: Map_File_Flags) -> (data: []byte, error: Map_File_Error)
  // Map file from path for `mem.virtual`. When `err != nil`, returns `nil, .Open_Failure`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/file.odin#L12)
  map_file_from_path :: proc(filename: string, flags: Map_File_Flags) -> (data: []byte, error: Map_File_Error)
  // Memory block alloc for `mem.virtual`. Requires `mem.is_power_of_two(uintptr(page_size))`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual.odin#L74)
  memory_block_alloc :: proc(committed, reserved: uint, alignment: uint = 0, flags: Memory_Block_Flags = {}) -> (block: ^Memory_Block, err: Allocator_Error)
  // Memory block dealloc for `mem.virtual`. Usage: `mem_virtual.memory_block_dealloc(block_to_free)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual.odin#L189)
  memory_block_dealloc :: proc(block_to_free: ^Memory_Block)

  // The `new` procedure allocates memory for a type `T` from a `virtual.Arena`. The second argument is a type, not a value, and the value return is a pointer to a newly allocated value of that type using the specified allocator.
  new :: proc(arena: ^Arena, $T: typeid, loc := #caller_location) -> (ptr: ^T, err: Allocator_Error)

  // The `new_aligned` procedure allocates memory for a type `T` from a `virtual.Arena` with a specified `alignment`. The second argument is a type, not a value, and the value return is a pointer to a newly allocated value of that type using the specified allocator.
  new_aligned :: proc(arena: ^Arena, $T: typeid, alignment: uint, loc := #caller_location) -> (ptr: ^T, err: Allocator_Error)

  // The `new_clone` procedure allocates memory for a type `T` from a `virtual.Arena`. The second argument is a value that is to be copied to the allocated data. The value returned is a pointer to a newly allocated value of that type using the specified allocator.
  new_clone :: proc(arena: ^Arena, data: $T, loc := #caller_location) -> (ptr: ^T, err: Allocator_Error)
  // Platform memory alloc for `mem.virtual`. Updates `block.committed` and `block.reserved`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual_platform.odin#L11)
  platform_memory_alloc :: proc(to_commit, to_reserve: uint) -> (block: ^Platform_Memory_Block, err: Allocator_Error)
  // Platform memory commit for `mem.virtual`. When `to_commit < block.committed`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual_platform.odin#L40)
  platform_memory_commit :: proc(block: ^Platform_Memory_Block, to_commit: uint) -> (err: Allocator_Error)
  // Platform memory free for `mem.virtual`. Usage: `mem_virtual.platform_memory_free(block)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual_platform.odin#L33)
  platform_memory_free :: proc(block: ^Platform_Memory_Block)
  // Returns `_protect(data, size, flags)`.
  protect :: proc(data: rawptr, size: uint, flags: Protect_Flags) -> bool
  // Drop a held reference or allocation. Do not access the released storage through stale references.
  release :: proc(data: rawptr, size: uint)
  // Ensure space for the requested number of entries without changing the logical size.
  reserve :: proc(size: uint, address_hint := uintptr(0)) -> (data: []byte, err: Allocator_Error)
  // Reserve and commit for `mem.virtual`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/virtual.odin#L23)
  reserve_and_commit :: proc(size: uint) -> (data: []byte, err: Allocator_Error)
  // Unmap file for `mem.virtual`. Usage: `mem_virtual.unmap_file(data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/virtual/file.odin#L43)
  unmap_file :: proc(data: []byte)
