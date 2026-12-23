// `encoding.base32` encodes and decodes Base32 data using the standard or hexadecimal alphabet. Decoders reject bytes outside their alphabet.
module base32
  // Hex alphabet in `encoding.base32`, defined as `'0123456789ABCDEFGHIJKLMNOPQRSTUV'.bytes()`.
  pub const hex_alphabet

  // No padding
  pub const no_padding
  // Std alphabet in `encoding.base32`, defined as `'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567'.bytes()`.
  pub const std_alphabet

  // Standard padding character
  pub const std_padding

  // decode decodes `src` using the encoding `enc`. It returns the decoded bytes
  // written or a `corrupt_input_error_msg` error.
  // New line characters (\r and \n) are ignored.
  // Without padding, final groups of 1, 3 or 6 symbols are invalid.
  pub fn (s Encoding) decode(src []u8) ![]u8

  // decode_string decodes a V string `src` using Base32 with the encoding `enc`
  // and returns the decoded bytes or a `corrupt_input_error_msg` error.
  pub fn (s Encoding) decode_string(src string) ![]u8

  // decode_string_to_string decodes a V string `src` using Base32 with the
  // encoding `enc` and returns the decoded V string or a `corrupt_input_error_msg` error.
  pub fn (s Encoding) decode_string_to_string(src string) !string

  // encode_string_to_string encodes a V string `src` using Base32 with
  // the encoding `enc` and returns the encoded bytes as a V string.
  pub fn (s Encoding) encode_string_to_string(src string) string

  // encode_to_string encodes the Base32 encoding of `src` with
  // the encoding `enc` and returns the encoded bytes as a V string.
  pub fn (s Encoding) encode_to_string(src []u8) string

  // decode decodes a byte array `src` using Base32
  // and returns the decoded bytes or a `corrupt_input_error_msg` error.
  pub fn decode(src []u8) ![]u8

  // decode_string_to_string decodes a V string `src` using Base32
  // and returns the decoded string or a `corrupt_input_error_msg` error.
  pub fn decode_string_to_string(src string) !string

  // decode_to_string decodes a byte array `src` using Base32
  // and returns the decoded string or a `corrupt_input_error_msg` error.
  pub fn decode_to_string(src []u8) !string

  // encode encodes a byte array `src` using Base32 and returns the
  // encoded bytes.
  pub fn encode(src []u8) []u8

  // encode_string_to_string encodes the V string `src` using Base32
  // and returns the encoded bytes as a V string.
  pub fn encode_string_to_string(src string) string

  // encode_to_string encodes a byte array `src` using Base32 and
  // returns the encoded bytes as a V string.
  pub fn encode_to_string(src []u8) string

  // new_encoding returns a Base32 `Encoding` with standard
  // `alphabet`s and standard padding.
  pub fn new_encoding(alphabet []u8) Encoding

  // new_encoding_with_padding returns a Base32 `Encoding` with specified
  // encoding `alphabet`s and a specified `padding_char`.
  // Panics unless the alphabet has exactly 32 distinct bytes without CR or LF.
  // The `padding_char` must not be '\r' or '\n', must not
  // be contained in the `Encoding`'s alphabet and must be a rune equal or
  // below '\xff'.
  pub fn new_encoding_with_padding(alphabet []u8, padding_char u8) Encoding

  // new_std_encoding creates a standard Base32 `Encoding` as defined in
  // RFC 4648.
  pub fn new_std_encoding() Encoding

  // new_std_encoding creates a standard Base32 `Encoding` identical to
  // `new_std_encoding` but with a specified character `padding`,
  // or `no_padding` to disable padding.
  // The `padding` character must not be '\r' or '\n', must not
  // be contained in the `Encoding`'s alphabet and must be a rune equal or
  // below '\xff'.
  pub fn new_std_encoding_with_padding(padding u8) Encoding
