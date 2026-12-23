import "core:container/pool"

// Use `import "core:container/pool"` for pool support. The module provides `cap`, `destroy`, `get` and `init`.
package container_pool
  // Cap for `container.pool`. Delegates to `sync.atomic_load(&p.num_ready) + sync.atomic_load(&p.num_outstanding)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/pool/pool.odin#L109)
  cap :: proc(p: ^Pool($T)) -> int
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(p: ^Pool($T))
  // Get for `container.pool`. Updates `p.free_list`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/pool/pool.odin#L68)
  get :: proc(p: ^Pool($T)) -> (elem: ^T, err: runtime.Allocator_Error)
  // Init for `container.pool`. Updates `p.link_off`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/pool/pool.odin#L43)
  init :: proc(p: ^Pool($T), $link_field: string, block_size: uint = DEFAULT_BLOCK_SIZE) -> (err: runtime.Allocator_Error)
  // Number of outstanding for `container.pool`. Delegates to `sync.atomic_load(&p.num_outstanding)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/pool/pool.odin#L101)
  num_outstanding :: proc(p: ^Pool($T)) -> int
  // Number of ready for `container.pool`. Delegates to `sync.atomic_load(&p.num_ready)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/pool/pool.odin#L105)
  num_ready :: proc(p: ^Pool($T)) -> int
  // Put for `container.pool`. Updates `p.free_list`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/pool/pool.odin#L88)
  put :: proc(p: ^Pool($T), elem: ^T)
