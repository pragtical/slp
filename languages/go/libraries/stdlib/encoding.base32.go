// Package base32 implements base32 encoding as specified by RFC 4648.
package base32 // import "encoding/base32"

// An Encoding is a radix 32 encoding/decoding scheme, defined by a 32-character alphabet. The most common is the "base32" encoding introduced for SASL GSSAPI and standardized in RFC 4648. The alternate "base32hex" encoding is used in DNSSEC.
type Encoding struct{}

  // WithPadding creates a new encoding identical to enc except with a specified padding character, or NoPadding to disable padding. The padding character must not be '\r' or '\n', must not be contained in the encoding's alphabet, must not be negative, and must be a rune equal or below '\xff'. Padding characters above '\x7f' are encoded as their exact byte value rather than using the UTF-8 representation of the codepoint.
  func (v Encoding) WithPadding(padding rune) *Encoding

  // Encode encodes src using the encoding enc, writing [Encoding.EncodedLen](len(src)) bytes to dst.
  func (v Encoding) Encode(dst, src []byte)

  // AppendEncode appends the base32 encoded src to dst and returns the extended buffer.
  func (v Encoding) AppendEncode(dst, src []byte) []byte

  // EncodeToString returns the base32 encoding of src.
  func (v Encoding) EncodeToString(src []byte) string

  // EncodedLen returns the length in bytes of the base32 encoding of an input buffer of length n.
  func (v Encoding) EncodedLen(n int) int

  // Decode decodes src using the encoding enc. It writes at most [Encoding.DecodedLen](len(src)) bytes to dst and returns the number of bytes written. The caller must ensure that dst is large enough to hold all the decoded data. If src contains invalid base32 data, it will return the number of bytes successfully written and [CorruptInputError]. Newline characters (\r and \n) are ignored.
  func (v Encoding) Decode(dst, src []byte) (n int, err error)

  // AppendDecode appends the base32 decoded src to dst and returns the extended buffer. If the input is malformed, it returns the partially decoded src and an error. New line characters (\r and \n) are ignored.
  func (v Encoding) AppendDecode(dst, src []byte) ([]byte, error)

  // DecodeString returns the bytes represented by the base32 string s. If the input is malformed, it returns the partially decoded data and [CorruptInputError]. New line characters (\r and \n) are ignored.
  func (v Encoding) DecodeString(s string) ([]byte, error)

  // DecodedLen returns the maximum length in bytes of the decoded data corresponding to n bytes of base32-encoded data.
  func (v Encoding) DecodedLen(n int) int

// Standard padding character
const StdPadding rune

// No padding
const NoPadding rune

// NewEncoding returns a new padded Encoding defined by the given alphabet, which must be a 32-byte string that contains unique byte values and does not contain the padding character or CR / LF ('\r', '\n'). The alphabet is treated as a sequence of byte values without any special treatment for multi-byte UTF-8. The resulting Encoding uses the default padding character ('='), which may be changed or disabled via [Encoding.WithPadding].
func NewEncoding(encoder string) *Encoding

// StdEncoding is the standard base32 encoding, as defined in RFC 4648.
var StdEncoding

// HexEncoding is the “Extended Hex Alphabet” defined in RFC 4648. It is typically used in DNS.
var HexEncoding

// NewEncoder returns a new base32 stream encoder. Data written to the returned writer will be encoded using enc and then written to w. Base32 encodings operate in 5-byte blocks; when finished writing, the caller must Close the returned encoder to flush any partially written blocks.
func NewEncoder(enc *Encoding, w io.Writer) io.WriteCloser

// Reports corrupt input error in `encoding/base32`. Inspect it with `errors.As` to recover typed failure details.
type CorruptInputError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v CorruptInputError) Error() string

// NewDecoder constructs a new base32 stream decoder.
func NewDecoder(enc *Encoding, r io.Reader) io.Reader
