import "core:mem/tlsf"

// Use `import "core:mem/tlsf"` for tlsf support. The module provides `allocator`, `destroy`, `estimate_pool_from_size_alignment` and `estimate_pool_from_typeid`.
package mem_tlsf
  // Allocator for `mem.tlsf`. Usage: `mem_tlsf.allocator(t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/tlsf/tlsf.odin#L50)
  allocator :: proc(t: ^Allocator) -> runtime.Allocator
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(control: ^Allocator)

  // Tries to estimate a pool size sufficient for `count` allocations, each of `size` and with `alignment`.
  estimate_pool_from_size_alignment :: proc(count: int, size: int, alignment: int) -> (pool_size: int)

  // Tries to estimate a pool size sufficient for `count` allocations of `type`.
  estimate_pool_from_typeid :: proc(count: int, type: typeid) -> (pool_size: int)

  // Exported solely to facilitate testing
  ffs :: proc(word: u32) -> (bit: i32)

  // Exported solely to facilitate testing
  fls :: proc(word: u32) -> (bit: i32)

  // Exported solely to facilitate testing
  fls_uint :: proc(size: uint) -> (bit: i32)
  // Free with size for `mem.tlsf`. Requires `control != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/tlsf/tlsf_internal.odin#L271)
  free_with_size :: proc(control: ^Allocator, ptr: rawptr, size: uint)
  // Init from allocator for `mem.tlsf`. When `pool_bytes < BLOCK_SIZE_MIN`, returns `.Backing_Buffer_Too_Small`. Requires `control != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/tlsf/tlsf.odin#L95)
  init_from_allocator :: proc(control: ^Allocator, backing: runtime.Allocator, initial_pool_size: int, new_pool_size := 0) -> Error
  // Init from buffer for `mem.tlsf`. When `uintptr(raw_data(buf)) % ALIGN_SIZE != 0`, returns `.Invalid_Alignment`. Requires `control != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/mem/tlsf/tlsf.odin#L73)
  init_from_buffer :: proc(control: ^Allocator, buf: []byte) -> Error
