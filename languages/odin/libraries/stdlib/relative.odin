import "core:relative"

// Use `import "core:relative"` for relative support. The module provides `pointer_get`, `pointer_set`, `pointer_set_safe` and `slice_get`.
package relative_types
  // Pointer get for `relative`. When `p.offset == 0`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/relative/relative.odin#L24)
  pointer_get :: proc(p: ^$P/Pointer($T, $B)) -> T
  // Pointer set for `relative`. Updates `p.offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/relative/relative.odin#L32)
  pointer_set :: proc(p: ^$P/Pointer($T, $B), ptr: T)
  // Pointer set safe for `relative`. Updates `p.offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/relative/relative.odin#L83)
  pointer_set_safe :: proc(p: ^$P/Pointer($T, $B), ptr: T) -> Set_Safe_Error
  // Slice get for `relative`. Usage: `relative_types.slice_get(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/relative/relative.odin#L41)
  slice_get :: proc(p: ^$S/Slice($T/[]$E, $B)) -> (slice: T)
  // Slice set for `relative`. Updates `p.len` and `p.offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/relative/relative.odin#L53)
  slice_set :: proc(p: ^$S/Slice($T, $B), slice: T)
  // Slice set safe for `relative`. Updates `p.len` and `p.offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/relative/relative.odin#L116)
  slice_set_safe :: proc(p: ^$S/Slice($T, $B), slice: T) -> Set_Safe_Error
