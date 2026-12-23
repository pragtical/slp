import "core:unicode/utf8"

// Use `import "core:unicode/utf8"` for UTF8 support. The module provides `decode_grapheme_iterate`, `decode_grapheme_iterator_make`, `decode_last_rune_in_bytes` and `decode_rune_in_bytes`.
package utf8
  // Decode grapheme iterate for `unicode.utf8`. Usage: `utf8.decode_grapheme_iterate(it)`.
  decode_grapheme_iterate :: proc(it: ^Grapheme_Iterator) -> (text: string, grapheme: Grapheme, ok: bool)
  // Decode grapheme iterator make for `unicode.utf8`. Updates `it.str`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/grapheme.odin#L131)
  decode_grapheme_iterator_make :: proc(str: string) -> (it: Grapheme_Iterator)
  // Decode last rune in bytes for `unicode.utf8`. When `end == 0`, returns `RUNE_ERROR, 0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L227)
  decode_last_rune_in_bytes :: proc(s: []u8) -> (rune, int)

  // Decode the next UTF-8 encoded rune found at the beginning of the specified buffer.
  decode_rune_in_bytes :: proc(s: []u8) -> (rune, int)
  // Encode rune for `unicode.utf8`. Usage: `utf8.encode_rune(c)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L69)
  encode_rune :: proc(c: rune) -> ([4]u8, int)

  // full_rune_in_bytes reports if the bytes in b begin with a full utf-8 encoding of a rune or not An invalid encoding is considered a full rune since it will convert as an error rune of width 1 (RUNE_ERROR)
  full_rune_in_bytes :: proc(b: []byte) -> bool

  // full_rune_in_string reports if the bytes in s begin with a full utf-8 encoding of a rune or not An invalid encoding is considered a full rune since it will convert as an error rune of width 1 (RUNE_ERROR)
  full_rune_in_string :: proc(s: string) -> bool

  // Count the individual graphemes in a UTF-8 string.
  grapheme_count :: proc(str: string) -> (graphemes, runes, width: int)
  // Rune at for `unicode.utf8`. Usage: `utf8.rune_at(s, byte_index)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L293)
  rune_at :: proc(s: string, byte_index: int) -> rune
  // Rune at position for `unicode.utf8`. When `pos < 0`, returns `RUNE_ERROR`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L260)
  rune_at_pos :: proc(s: string, pos: int) -> rune
  // Rune count in bytes for `unicode.utf8`. Usage: `utf8.rune_count_in_bytes(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L377)
  rune_count_in_bytes :: proc(s: []u8) -> int

  // Returns the byte position of rune at position pos in s with an optional start byte position. Returns -1 if it runs out of the string.
  rune_offset :: proc(s: string, pos: int, start: int = 0) -> int
  // Rune size for `unicode.utf8`. Usage: `utf8.rune_size(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L417)
  rune_size :: proc(r: rune) -> int
  // Rune string at position for `unicode.utf8`. When `pos < 0`, returns `""`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L276)
  rune_string_at_pos :: proc(s: string, pos: int) -> string
  // Convert runes to string. The allocator determines the lifetime of the returned storage.
  runes_to_string :: proc(runes: []rune, allocator := context.allocator) -> (s: string, err: runtime.Allocator_Error)
  // Convert string to runes. The allocator determines the lifetime of the returned storage.
  string_to_runes :: proc(s: string, allocator := context.allocator) -> (runes: []rune, err: runtime.Allocator_Error)
  // Valid rune for `unicode.utf8`. When `r < 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L317)
  valid_rune :: proc(r: rune) -> bool
  // Valid string for `unicode.utf8`. When `x == 0xf1`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/unicode/utf8/utf8.odin#L329)
  valid_string :: proc(s: string) -> bool
