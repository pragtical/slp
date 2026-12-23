// `crypto.pem` encodes and decodes PEM blocks containing headers and a base64 body.
module pem

  // Headers as described in RFC 1421 Section 9
  pub enum Header

  // encode encodes the given block into a
  // string using the EncodeConfig. It returns an error if `block_type` is undefined
  // or if a key or a value in `headers` contains the invalid character ':'
  //
  // default EncodeConfig values wrap lines at 64 bytes and use '\n' for newlines
  pub fn (s Block) encode(config EncodeConfig) !string

  // free the resources taken by the Block `block`
  pub fn (s Block) free()

  // header_by_key returns the selected key using the Header enum
  //
  // same as `block.headers[key.str()]`
  pub fn (s Block) header_by_key(key Header) []string

  // str returns the string representation of the header
  pub fn (s Header) str() string

  // Block.new returns a new `Block` with the specified block_type
  pub fn Block.new(block_type string) Block

  // decode reads `data` and returns the first parsed PEM Block along with the rest of
  // the string. `none` is returned when a header is expected, but not present
  // or when a start of '-----BEGIN' or end of '-----END' can't be found,
  // or when the '-----END' line names another type than the '-----BEGIN' line,
  // or when the body is not valid, padded base64.
  //
  // use decode_only if you do not need the unparsed rest of the string.
  pub fn decode(data string) ?(Block, string)

  // decode_only reads `data` and returns the first parsed PEM Block. `none` is returned
  //  when a header is expected, but not present or when a start of '-----BEGIN' or end of '-----END'
  // can't be found, or when the '-----END' line names another type than the '-----BEGIN' line,
  // or when the body is not valid, padded base64.
  //
  // use decode if you still need the unparsed rest of the string.
  pub fn decode_only(data string) ?Block
  // Represents block in `crypto.pem`. Returned by `pem.decode()` and `pem.decode_only()`.
  pub struct Block {
  pub:

    // from preamble
    block_type string

    // decoded contents
    data []u8

    // optional headers
    headers map[string][]string
  }
  // Options for encode in `crypto.pem`. Pass to `pem.Block.encode()`.
  pub struct EncodeConfig {
  pub:

    // line ending (alternatively '\r\n')
    line_ending string

    // inner text wrap around
    line_length int
  }
