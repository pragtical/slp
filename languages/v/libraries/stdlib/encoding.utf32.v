// `utf32` encodes and decodes UTF-32 (one u32 per code point).
module utf32

  // decode converts UTF-32 code units to a string. Invalid code points are
  // replaced with U+FFFD.
  pub fn decode(units []u32) string

  // decode_be decodes big-endian UTF-32 bytes into a string.
  // The byte length must be a multiple of four. Invalid code points are
  // replaced with U+FFFD, and a leading U+FEFF is preserved.
  pub fn decode_be(bytes []u8) !string

  // decode_le decodes little-endian UTF-32 bytes into a string.
  // The byte length must be a multiple of four. Invalid code points are
  // replaced with U+FFFD, and a leading U+FEFF is preserved.
  pub fn decode_le(bytes []u8) !string

  // encode returns the UTF-32 code units of `s` (one u32 per code point).
  // Malformed UTF-8 is replaced with U+FFFD as in string.runes().
  pub fn encode(s string) []u32

  // encode_be returns the big-endian byte representation of `s`.
  pub fn encode_be(s string) []u8

  // encode_le returns the little-endian byte representation of `s`.
  pub fn encode_le(s string) []u8
