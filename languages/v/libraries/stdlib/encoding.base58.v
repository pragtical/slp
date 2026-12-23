// `encoding.base58` encodes and decodes Base58 data using standard or custom alphabets.
module base58

  // alphabets is a map of common base58 alphabets:
  pub const alphabets
  // Btc alphabet constant used by `encoding.base58`. Refer to the named constant so the value follows the selected target.
  pub const btc_alphabet
  // Flickr alphabet constant used by `encoding.base58`. Refer to the named constant so the value follows the selected target.
  pub const flickr_alphabet
  // Ripple alphabet constant used by `encoding.base58`. Refer to the named constant so the value follows the selected target.
  pub const ripple_alphabet

  // str returns an Alphabet encode table byte array as a string
  pub fn (s Alphabet) str() string

  // decode decodes the base58 input string, using the Bitcoin alphabet
  pub fn decode(str string) !string

  // decode_bytes decodes the base58 encoded input array, using the Bitcoin alphabet
  pub fn decode_bytes(input []u8) ![]u8

  // decode_int decodes base58 string to an integer with Bitcoin alphabet
  pub fn decode_int(input string) !int

  // decode_int_walpha decodes base58 string to an integer with custom alphabet.
  // It returns an error, when the input contains a byte outside the alphabet, or
  // when its value does not fit in an `int`.
  pub fn decode_int_walpha(input string, alphabet Alphabet) !int

  // decode_walpha decodes the base58 encoded input string, using custom alphabet
  pub fn decode_walpha(input string, alphabet Alphabet) !string

  // decode_walpha_bytes decodes the base58 encoded input array using a custom alphabet
  pub fn decode_walpha_bytes(input []u8, alphabet Alphabet) ![]u8

  // encode encodes the input string to base58 with the Bitcoin alphabet
  pub fn encode(input string) string

  // encode_bytes encodes the input array to base58, with the Bitcoin alphabet
  pub fn encode_bytes(input []u8) []u8

  // encode_int encodes any integer type to base58 string with Bitcoin alphabet
  pub fn encode_int(input int) !string

  // encode_int_walpha any integer type to base58 string with custom alphabet
  pub fn encode_int_walpha(input int, alphabet Alphabet) !string

  // encode_walpha encodes the input string to base58 with a custom aplhabet
  pub fn encode_walpha(input string, alphabet Alphabet) string

  // encode_walpha encodes the input array to base58 with a custom aplhabet
  pub fn encode_walpha_bytes(input []u8, alphabet Alphabet) []u8

  // new_alphabet instantiates an Alphabet object based on
  // the provided 58 distinct ASCII characters. Invalid alphabets return an error.
  pub fn new_alphabet(str string) !Alphabet
