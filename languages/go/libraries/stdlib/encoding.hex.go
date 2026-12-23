// Package hex implements hexadecimal encoding and decoding.
package hex // import "encoding/hex"

// EncodedLen returns the length of an encoding of n source bytes. Specifically, it returns n * 2.
func EncodedLen(n int) int

// Encode encodes src into [EncodedLen](len(src)) bytes of dst. As a convenience, it returns the number of bytes written to dst, but this value is always [EncodedLen](len(src)). Encode implements hexadecimal encoding.
func Encode(dst, src []byte) int

// AppendEncode appends the hexadecimally encoded src to dst and returns the extended buffer.
func AppendEncode(dst, src []byte) []byte

// ErrLength reports an attempt to decode an odd-length input using [Decode] or [DecodeString]. The stream-based Decoder returns [io.ErrUnexpectedEOF] instead of ErrLength.
var ErrLength

// InvalidByteError values describe errors resulting from an invalid byte in a hex string.
type InvalidByteError struct{}

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v InvalidByteError) Error() string

// DecodedLen returns the length of a decoding of x source bytes. Specifically, it returns x / 2.
func DecodedLen(x int) int

// Decode decodes src into [DecodedLen](len(src)) bytes, returning the actual number of bytes written to dst.
func Decode(dst, src []byte) (int, error)

// AppendDecode appends the hexadecimally decoded src to dst and returns the extended buffer. If the input is malformed, it returns the partially decoded src and an error.
func AppendDecode(dst, src []byte) ([]byte, error)

// EncodeToString returns the hexadecimal encoding of src.
func EncodeToString(src []byte) string

// DecodeString returns the bytes represented by the hexadecimal string s.
func DecodeString(s string) ([]byte, error)

// Dump returns a string that contains a hex dump of the given data. The format of the hex dump matches the output of `hexdump -C` on the command line.
func Dump(data []byte) string

// NewEncoder returns an [io.Writer] that writes lowercase hexadecimal characters to w.
func NewEncoder(w io.Writer) io.Writer

// NewDecoder returns an [io.Reader] that decodes hexadecimal characters from r. NewDecoder expects that r contain only an even number of hexadecimal characters.
func NewDecoder(r io.Reader) io.Reader

// Dumper returns a [io.WriteCloser] that writes a hex dump of all written data to w. The format of the dump matches the output of `hexdump -C` on the command line.
func Dumper(w io.Writer) io.WriteCloser
