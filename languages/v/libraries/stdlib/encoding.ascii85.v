// `ascii85` encodes and decodes binary data using ASCII85 (Base85), as used by Go's `encoding/ascii85` and Python's `base64.a85encode`.
module ascii85

  // decode returns the bytes represented by the ASCII85 string `s`.
  // ASCII whitespace is ignored. 'z' expands to four zero bytes.
  // Invalid characters, misplaced 'z', one-character trailing groups, and
  // groups that overflow 32 bits are errors. Adobe delimiters are not accepted.
  pub fn decode(s string) ![]u8

  // encode returns the ASCII85 encoding of `data`. The output contains no
  // delimiters and no whitespace.
  pub fn encode(data []u8) string
