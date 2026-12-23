import "core:container/handle_map"


// Handle-based map using either fixed-length arrays, or exponential arrays from "core:container/xar".
package container_handle_map
  // Dynamic add for `container.handle_map`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L33)
  dynamic_add :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type), item: T, loc := #caller_location) -> (handle: Handle_Type, err: runtime.Allocator_Error)
  // Dynamic cap for `container.handle_map`. Usage: `container_handle_map.dynamic_cap(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L98)
  dynamic_cap :: proc(m: $D/Dynamic_Handle_Map($T, $Handle_Type)) -> uint
  // Dynamic clear for `container.handle_map`. Usage: `container_handle_map.dynamic_clear(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L103)
  dynamic_clear :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type))
  // Dynamic destroy for `container.handle_map`. Usage: `container_handle_map.dynamic_destroy(m)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L27)
  dynamic_destroy :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type))
  // Dynamic get for `container.handle_map`. Usage: `container_handle_map.dynamic_get(m, h)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L61)
  dynamic_get :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type), h: Handle_Type) -> (^T, bool)
  // Dynamic init for `container.handle_map`. Usage: `container_handle_map.dynamic_init(m, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L22)
  dynamic_init :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type), allocator: runtime.Allocator)
  // Dynamic is valid for `container.handle_map`. Usage: `container_handle_map.dynamic_is_valid(m, h)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L86)
  dynamic_is_valid :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type), h: Handle_Type) -> bool

  // Iterate over a handle map. It will skip over unused item slots (e.g. handle.idx == 0). Usage: it := hm.dynamic_iterator_make(&the_dynamic_handle_map) for item, handle in hm.iterate(&it) { ... }
  dynamic_iterate :: proc(it: ^$DHI/Dynamic_Handle_Map_Iterator($D/Dynamic_Handle_Map($T, $Handle_Type))) -> (val: ^T, h: Handle_Type, ok: bool)

  // Makes an iterator from a handle map.
  dynamic_iterator_make :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type)) -> Dynamic_Handle_Map_Iterator(D)

  // Returns the number of possibly valid items in the handle map.
  dynamic_len :: proc(m: $D/Dynamic_Handle_Map($T, $Handle_Type)) -> uint
  // Dynamic remove for `container.handle_map`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/handle_map/dynamic_handle_map.odin#L71)
  dynamic_remove :: proc(m: ^$D/Dynamic_Handle_Map($T, $Handle_Type), h: Handle_Type, loc := #caller_location) -> (found: bool, err: runtime.Allocator_Error)

  // `add` a value of type `T` to the handle map. This will return a pointer to the item and an optional boolean to check for validity.
  static_add :: proc(m: ^$H/Static_Handle_Map($N, $T, $Handle_Type), item: T) -> (handle: Handle_Type, ok: bool)

  // Returns the capacity of the items in a handle map. This is equivalent to `N-1` as the zero value is reserved for the zero-value sentinel.
  static_cap :: proc(m: $H/Static_Handle_Map($N, $T, $Handle_Type)) -> uint

  // `clear` the handle map by zeroing all of the memory. Internally this does not do `m^ = {}` but rather uses `intrinsics.mem_zero` explicitly improve performance.
  static_clear :: proc(m: ^$H/Static_Handle_Map($N, $T, $Handle_Type))

  // `get` a stable pointer of type `^T` by resolving the handle `h`. If the handle is not valid, then `nil, false` is returned.
  static_get :: proc(m: ^$H/Static_Handle_Map($N, $T, $Handle_Type), h: Handle_Type) -> (^T, bool)

  // Returns true when the handle `h` is valid relating to the handle map.
  static_is_valid :: proc(m: $H/Static_Handle_Map($N, $T, $Handle_Type), h: Handle_Type) -> bool

  // Iterate over a handle map. It will skip over unused item slots (e.g. handle.idx == 0). Usage: it := hm.iterator_make(&the_handle_map) for item, handle in hm.iterate(&it) { ... }
  static_iterate :: proc(it: ^$HI/Static_Handle_Map_Iterator($H/Static_Handle_Map($N, $T, $Handle_Type))) -> (val: ^T, h: Handle_Type, ok: bool)

  // Makes an iterator from a handle map.
  static_iterator_make :: proc(m: ^$H/Static_Handle_Map($N, $T, $Handle_Type)) -> Static_Handle_Map_Iterator(H)

  // Returns the number of possibly valid items in the handle map.
  static_len :: proc(m: $H/Static_Handle_Map($N, $T, $Handle_Type)) -> uint

  // `remove` an item from the handle map from the handle `h`.
  static_remove :: proc(m: ^$H/Static_Handle_Map($N, $T, $Handle_Type), h: Handle_Type) -> bool
