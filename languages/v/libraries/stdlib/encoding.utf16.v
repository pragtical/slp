// `utf16` encodes and decodes UTF-16 code units, including surrogate pairs.
module utf16

  // append_rune appends the UTF-16 code units for `r` to `units`.
  // Invalid code points and surrogate values are appended as U+FFFD.
  pub fn append_rune(mut units []u16, r rune)

  // decode converts UTF-16 code units to a string.
  // Unpaired surrogates and truncated surrogate pairs are replaced with U+FFFD.
  pub fn decode(units []u16) string

  // decode_be decodes big-endian UTF-16 bytes into a string.
  // An odd number of bytes is an error; invalid surrogate sequences are
  // replaced with U+FFFD.
  pub fn decode_be(bytes []u8) !string

  // decode_le decodes little-endian UTF-16 bytes into a string.
  // An odd number of bytes is an error; invalid surrogate sequences are
  // replaced with U+FFFD.
  pub fn decode_le(bytes []u8) !string

  // decode_rune decodes the first code point in `units`.
  // It returns the decoded rune and the number of code units consumed.
  // An unpaired surrogate or a truncated surrogate pair decodes to U+FFFD and
  // consumes one unit.
  pub fn decode_rune(units []u16) (rune, int)

  // decode_strict converts UTF-16 code units to a string, returning an error
  // when an unpaired surrogate or a truncated surrogate pair is present.
  pub fn decode_strict(units []u16) !string

  // encode returns the UTF-16 code units of `s`.
  pub fn encode(s string) []u16

  // encode_be returns the big-endian byte representation of `s`.
  pub fn encode_be(s string) []u8

  // encode_le returns the little-endian byte representation of `s`.
  pub fn encode_le(s string) []u8

  // encode_rune returns the UTF-16 code units for `r`.
  // Invalid code points and surrogate values are encoded as U+FFFD.
  pub fn encode_rune(r rune) []u16

  // is_surrogate reports whether `r` is a UTF-16 surrogate code point
  // (U+D800..U+DFFF). Surrogates are not valid Unicode scalar values, but they
  // do appear as individual code units inside UTF-16 data.
  pub fn is_surrogate(r rune) bool

  // is_valid_rune reports whether `r` is a Unicode scalar value, i.e. a code
  // point that can be encoded as UTF-16 without loss.
  pub fn is_valid_rune(r rune) bool

  // rune_len returns the number of UTF-16 code units needed to represent `r`.
  // Valid code points in the BMP need one unit, code points above U+FFFF need
  // two. Invalid code points are represented by a single replacement character.
  pub fn rune_len(r rune) int
