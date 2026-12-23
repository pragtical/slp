// Package base64 implements base64 encoding as specified by RFC 4648.
package base64 // import "encoding/base64"

// An Encoding is a radix 64 encoding/decoding scheme, defined by a 64-character alphabet. The most common encoding is the "base64" encoding defined in RFC 4648 and used in MIME (RFC 2045) and PEM (RFC 1421). RFC 4648 also defines an alternate encoding, which is the standard encoding with - and _ substituted for + and /.
type Encoding struct{}

  // WithPadding creates a new encoding identical to enc except with a specified padding character, or [NoPadding] to disable padding. The padding character must not be '\r' or '\n', must not be contained in the encoding's alphabet, must not be negative, and must be a rune equal or below '\xff'. Padding characters above '\x7f' are encoded as their exact byte value rather than using the UTF-8 representation of the codepoint.
  func (v Encoding) WithPadding(padding rune) *Encoding

  // Strict creates a new encoding identical to enc except with strict decoding enabled. In this mode, the decoder requires that trailing padding bits are zero, as described in RFC 4648 section 3.5.
  func (v Encoding) Strict() *Encoding

  // Encode encodes src using the encoding enc, writing [Encoding.EncodedLen](len(src)) bytes to dst.
  func (v Encoding) Encode(dst, src []byte)

  // AppendEncode appends the base64 encoded src to dst and returns the extended buffer.
  func (v Encoding) AppendEncode(dst, src []byte) []byte

  // EncodeToString returns the base64 encoding of src.
  func (v Encoding) EncodeToString(src []byte) string

  // EncodedLen returns the length in bytes of the base64 encoding of an input buffer of length n.
  func (v Encoding) EncodedLen(n int) int

  // AppendDecode appends the base64 decoded src to dst and returns the extended buffer. If the input is malformed, it returns the partially decoded src and an error. New line characters (\r and \n) are ignored.
  func (v Encoding) AppendDecode(dst, src []byte) ([]byte, error)

  // DecodeString returns the bytes represented by the base64 string s. If the input is malformed, it returns the partially decoded data and [CorruptInputError]. New line characters (\r and \n) are ignored.
  func (v Encoding) DecodeString(s string) ([]byte, error)

  // Decode decodes src using the encoding enc. It writes at most [Encoding.DecodedLen](len(src)) bytes to dst and returns the number of bytes written. The caller must ensure that dst is large enough to hold all the decoded data. If src contains invalid base64 data, it will return the number of bytes successfully written and [CorruptInputError]. New line characters (\r and \n) are ignored.
  func (v Encoding) Decode(dst, src []byte) (n int, err error)

  // DecodedLen returns the maximum length in bytes of the decoded data corresponding to n bytes of base64-encoded data.
  func (v Encoding) DecodedLen(n int) int

// Standard padding character
const StdPadding rune

// No padding
const NoPadding rune

// NewEncoding returns a new padded Encoding defined by the given alphabet, which must be a 64-byte string that contains unique byte values and does not contain the padding character or CR / LF ('\r', '\n'). The alphabet is treated as a sequence of byte values without any special treatment for multi-byte UTF-8. The resulting Encoding uses the default padding character ('='), which may be changed or disabled via [Encoding.WithPadding].
func NewEncoding(encoder string) *Encoding

// StdEncoding is the standard base64 encoding, as defined in RFC 4648.
var StdEncoding

// URLEncoding is the alternate base64 encoding defined in RFC 4648. It is typically used in URLs and file names.
var URLEncoding

// RawStdEncoding is the standard raw, unpadded base64 encoding, as defined in RFC 4648 section 3.2. This is the same as [StdEncoding] but omits padding characters.
var RawStdEncoding

// RawURLEncoding is the unpadded alternate base64 encoding defined in RFC 4648. It is typically used in URLs and file names. This is the same as [URLEncoding] but omits padding characters.
var RawURLEncoding

// NewEncoder returns a new base64 stream encoder. Data written to the returned writer will be encoded using enc and then written to w. Base64 encodings operate in 4-byte blocks; when finished writing, the caller must Close the returned encoder to flush any partially written blocks.
func NewEncoder(enc *Encoding, w io.Writer) io.WriteCloser

// Byte offset of invalid encoded input. The decoder may already have produced a valid
// prefix.
type CorruptInputError struct{}

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v CorruptInputError) Error() string

// NewDecoder constructs a new base64 stream decoder.
func NewDecoder(enc *Encoding, r io.Reader) io.Reader
