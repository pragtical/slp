import "core:encoding/entity"

// Use `import "core:encoding/entity"` for entity support. The module provides `advance`, `decode_xml`, `decode_xml_in_place` and `decode_xml_sb`.
package encoding_unicode_entity
  // Advance for `encoding.entity`. When `t == nil`, returns `.Tokenizer_Is_Nil`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/entity/entity.odin#L128)
  advance :: proc(t: ^Tokenizer) -> (err: Error)

  // Decode a string that may include SGML/XML/HTML entities. The caller has to free the result.
  decode_xml :: proc(input: string, options := XML_Decode_Options{}, allocator := context.allocator) -> (decoded: string, err: Error)
  // Decode the encoding.entity input. Inspect `err` before consuming the other returned values.
  decode_xml_in_place :: proc(buf: []u8, options := XML_Decode_Options{}) -> (decoded: string, err: Error, err_offset: int)

  // Decode a string that may include SGML/XML/HTML entities into an existing `builder`. The returned `decoded` string is a reference into the builder's buffer, and therefore does not need to be freed individually.
  decode_xml_sb :: proc(builder: ^strings.Builder, input: string, options := XML_Decode_Options{}, allocator := context.allocator) -> (decoded: string, err: Error)

  // escape_html escapes special characters like '&' to become '&amp;'. It escapes only 5 different characters: & ' < > and "
  escape_html :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool)

  // Input: entity_name - a string, like "copy" that describes a user-encoded Unicode entity as used in XML.
  named_xml_entity_to_rune :: proc(name: string) -> (decoded: [2]rune, rune_count: int, ok: bool)

  // Unlike `net.percent_decode`, `%%` is `.Invalid_Entity_Encoding` instead of `%`, allocation failures are returned, and `s` itself is returned, without allocating, when it holds no `%`.
  percent_decode :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool, err: Percent_Error)

  // Unlike `net.percent_encode`, this encodes bytes rather than runes, so invalid UTF-8 survives a round trip instead of turning into `%EF%BF%BD`, and it returns `s` itself, without allocating, when nothing needs escaping.
  percent_encode :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool, err: runtime.Allocator_Error)

  // Returns an unescaped string of an encoded XML/HTML entity.
  unescape_entity :: proc(s: string) -> (b: [8]byte, w: int, j: int)
  // Unescape HTML for `encoding.entity`. When `amp_idx < 0`, returns `s, false, nil`. Requires `len(buf) == cap(buf)`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/entity/entity.odin#L262)
  unescape_html :: proc(s: string, allocator := context.allocator, loc := #caller_location) -> (output: string, was_allocation: bool, err: runtime.Allocator_Error)
  // XML decode entity for `encoding.entity`. When `val > MAX_RUNE_CODEPOINT`, returns ``. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/entity/entity.odin#L153)
  xml_decode_entity :: proc(entity: string) -> (decoded: [2]rune, rune_count: int, ok: bool)
