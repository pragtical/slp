import "core:container/lru"

// Use `import "core:container/lru"` for lru support. The module provides `clear`, `destroy`, `exists` and `get`.
package container_lru

  // clear the contents of a Cache
  clear :: proc(c: ^$C/Cache($Key, $Value), call_on_remove: bool)

  // destroy deinitializes a Cachem
  destroy :: proc(c: ^$C/Cache($Key, $Value), call_on_remove: bool)

  // exists checks for the existence of a value from a given key without updating the recent usage.
  exists :: proc(c: ^$C/Cache($Key, $Value), key: Key) -> bool

  // get a value from the cache from a given key. This operation updates the usage of the item.
  get :: proc(c: ^$C/Cache($Key, $Value), key: Key) -> (value: Value, ok: bool)

  // get_ptr gets the pointer to a value the cache from a given key. This operation updates the usage of the item.
  get_ptr :: proc(c: ^$C/Cache($Key, $Value), key: Key) -> (value: ^Value, ok: bool)

  // init initializes a Cache
  init :: proc(c: ^$C/Cache($Key, $Value), capacity: int, entries_allocator := context.allocator, node_allocator := context.allocator)

  // peek gets the value from the cache from a given key without updating the recent usage.
  peek :: proc(c: ^$C/Cache($Key, $Value), key: Key) -> (value: Value, ok: bool)

  // remove removes an item from the cache.
  remove :: proc(c: ^$C/Cache($Key, $Value), key: Key) -> bool

  // set the given key value pair. This operation updates the recent usage of the item.
  set :: proc(c: ^$C/Cache($Key, $Value), key: Key, value: Value) -> runtime.Allocator_Error
