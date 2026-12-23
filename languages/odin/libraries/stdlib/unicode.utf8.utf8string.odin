import "core:unicode/utf8/utf8string"

// Use `import "core:unicode/utf8/utf8string"` for utf8string support. The module provides `at`, `init`, `is_ascii` and `len`.
package utf8string
  // At for `unicode.utf8.utf8string`. When `i < s.non_ascii`, returns `rune(s.contents[i])`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8string/string.odin#L55)
  at :: proc(s: ^String, i: int, loc := #caller_location) -> (r: rune)
  // Init for `unicode.utf8.utf8string`. Updates `s.byte_pos`, `s.contents` and `s.non_ascii`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8string/string.odin#L22)
  init :: proc(s: ^String, contents: string) -> ^String
  // Test whether the input is ASCII under the rules of `unicode.utf8.utf8string`. Returns `s.width == 0`.
  is_ascii :: proc(s: ^String) -> bool
  // Return the current element count. Allocated capacity can be larger than the logical length.
  len :: proc(s: ^String) -> int
  // Slice for `unicode.utf8.utf8string`. When `j < s.non_ascii`, returns `s.contents[i:j]`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8string/string.odin#L127)
  slice :: proc(s: ^String, i, j: int, loc := #caller_location) -> string
  // Convert the input to string. Returns `s.contents`.
  to_string :: proc(s: ^String) -> string
