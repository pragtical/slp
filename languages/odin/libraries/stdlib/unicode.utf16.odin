import "core:unicode/utf16"

// Use `import "core:unicode/utf16"` for UTF16 support. The module provides `decode`, `decode_rune_in_string`, `decode_surrogate_pair` and `decode_to_utf8`.
package utf16
  // Decode for `unicode.utf16`. Usage: `utf16.decode(d, s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L88)
  decode :: proc(d: []rune, s: []u16) -> (n: int)
  // Decode rune in string for `unicode.utf16`. Usage: `utf16.decode_rune_in_string(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L111)
  decode_rune_in_string :: proc(s: string16) -> (r: rune, width: int)
  // Decode surrogate pair for `unicode.utf16`. When `_surr1 <= r1 && r1 < _surr2 && _surr2 <= r2 && r2 < _surr3`, returns `(r1-_surr1)<<10 | (r2 - _surr2) + _surr_self`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L20)
  decode_surrogate_pair :: proc(r1, r2: rune) -> rune
  // Convert decode to UTF8.
  decode_to_utf8 :: proc(d: []byte, s: []u16) -> (n: int)
  // Encode for `unicode.utf16`. Usage: `utf16.encode(d, s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L37)
  encode :: proc(d: []u16, s: []rune) -> int
  // Encode string for `unicode.utf16`. Usage: `utf16.encode_string(d, s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L63)
  encode_string :: proc(d: []u16, s: string) -> int
  // Encode surrogate pair for `unicode.utf16`. When `r < _surr_self || r > MAX_RUNE`, returns `REPLACEMENT_CHAR, REPLACEMENT_CHAR`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L28)
  encode_surrogate_pair :: proc(c: rune) -> (r1, r2: rune)
  // Test whether the input is surrogate under the rules of `unicode.utf16`. Returns `_surr1 <= r && r < _surr3`.
  is_surrogate :: proc(r: rune) -> bool
  // Rune count in slice for `unicode.utf16`. Usage: `utf16.rune_count_in_slice(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L161)
  rune_count_in_slice :: proc(s: []u16) -> (n: int)
  // Rune count in string for `unicode.utf16`. Usage: `utf16.rune_count_in_string(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf16/utf16.odin#L148)
  rune_count_in_string :: proc(s: string16) -> (n: int)
  // Convert string to runes. The allocator determines the lifetime of the returned storage.
  string_to_runes :: proc(s: string16, allocator := context.allocator) -> (runes: []rune, err: runtime.Allocator_Error)
