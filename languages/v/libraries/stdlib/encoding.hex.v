// `encoding.hex` converts between byte arrays and hexadecimal strings.
module hex

  // decode converts a hex string into an array of bytes.
  // The expected input format is 2 ASCII characters for each output byte.
  // If the provided string length is not a multiple of 2, the first digit is
  // decoded as if an implicit `0` preceded it. An optional `0x` or `0X` prefix
  // is accepted.
  pub fn decode(s string) ![]u8

  // encode converts an array of bytes into a string of ASCII hex bytes. The
  // hex portion has two characters per input byte.
  // If `EncodeParams.uppercase` is set, the output hex characters are emitted in
  // uppercase.
  // If `EncodeParams.with_prefix` is non-empty, the output string is prefixed
  // with the provided string, including when the input is empty.
  pub fn encode(bytes []u8, params EncodeParams) string

  // EncodeParams configures optional output formatting for encode.
  //
  // If `uppercase` is set, `encode` emits `A-F` instead of `a-f`.
  // If `with_prefix` is non-empty, `encode` prepends that exact string.
  pub struct EncodeParams {
  pub:
    // Controls uppercase for `EncodeParams`. Pass to `hex.encode()`.
    uppercase bool
    // Set with prefix when constructing `EncodeParams`. Used by `encode()`.
    with_prefix string
  }
