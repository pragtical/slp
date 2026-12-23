import "core:container/priority_queue"


// A priority queue data structure.
package container_priority_queue
  // Cap for `container.priority_queue`. Delegates to `builtin.cap(pq.queue)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L59)
  cap :: proc(pq: $Q/Priority_Queue($T)) -> int
  // Clear for `container.priority_queue`. Delegates to `builtin.clear(&pq.queue)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L53)
  clear :: proc(pq: ^$Q/Priority_Queue($T))
  // Default swap proc for `container.priority_queue`. Usage: `container_priority_queue.default_swap_proc(T)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L19)
  default_swap_proc :: proc($T: typeid) -> proc(q: []T, i, j: int)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(pq: ^$Q/Priority_Queue($T))

  // NOTE(bill): When an element at index 'i' has changed its value, this will fix the the heap ordering. This is using a basic "heapsort" with shift up and a shift down parts.
  fix :: proc(pq: ^$Q/Priority_Queue($T), i: int)
  // Init for `container.priority_queue`. Updates `pq.less` and `pq.swap`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L25)
  init :: proc(pq: ^$Q/Priority_Queue($T), less: proc(a, b: T) -> bool, swap: proc(q: []T, i, j: int), capacity := DEFAULT_CAPACITY, allocator := context.allocator) -> (err: runtime.Allocator_Error)
  // Init from dynamic array for `container.priority_queue`. Updates `pq.less`, `pq.queue` and `pq.swap`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L35)
  init_from_dynamic_array :: proc(pq: ^$Q/Priority_Queue($T), queue: [dynamic]T, less: proc(a, b: T) -> bool, swap: proc(q: []T, i, j: int))
  // Example assertion from `container.priority_queue`. `pq.len(q) == 0`.
  len :: proc(pq: $Q/Priority_Queue($T)) -> int
  // Peek for `container.priority_queue`. When `builtin.len(pq.queue) > 0`, returns `pq.queue[0]`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L155)
  peek :: proc(pq: $Q/Priority_Queue($T), loc := #caller_location) -> (res: T)
  // Peek safe for `container.priority_queue`. When `builtin.len(pq.queue) > 0`, returns `pq.queue[0], true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L148)
  peek_safe :: proc(pq: $Q/Priority_Queue($T), loc := #caller_location) -> (res: T, ok: bool)
  // Pop for `container.priority_queue`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L118)
  pop :: proc(pq: ^$Q/Priority_Queue($T), loc := #caller_location) -> (value: T)
  // Pop safe for `container.priority_queue`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L127)
  pop_safe :: proc(pq: ^$Q/Priority_Queue($T), loc := #caller_location) -> (value: T, ok: bool)
  // Push for `container.priority_queue`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/priority_queue/priority_queue.odin#L112)
  push :: proc(pq: ^$Q/Priority_Queue($T), value: T) -> (err: runtime.Allocator_Error)
  // Remove the matching entry from the collection. References into the affected storage can become invalid. Check `ok` before reading the other returned values.
  remove :: proc(pq: ^$Q/Priority_Queue($T), i: int) -> (value: T, ok: bool)
  // Ensure space for the requested number of entries without changing the logical size.
  reserve :: proc(pq: ^$Q/Priority_Queue($T), capacity: int) -> (err: runtime.Allocator_Error)
