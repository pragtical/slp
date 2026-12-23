// Package ascii85 implements the ascii85 data encoding as used in the btoa tool and Adobe's PostScript and PDF document formats.
package ascii85 // import "encoding/ascii85"

// Encode encodes src into at most [MaxEncodedLen](len(src)) bytes of dst, returning the actual number of bytes written.
func Encode(dst, src []byte) int

// MaxEncodedLen returns the maximum length of an encoding of n source bytes.
func MaxEncodedLen(n int) int

// NewEncoder returns a new ascii85 stream encoder. Data written to the returned writer will be encoded and then written to w. Ascii85 encodings operate in 32-bit blocks; when finished writing, the caller must Close the returned encoder to flush any trailing partial block.
func NewEncoder(w io.Writer) io.WriteCloser

// Reports corrupt input error in `encoding/ascii85`. Inspect it with `errors.As` to recover typed failure details.
type CorruptInputError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v CorruptInputError) Error() string

// Decode decodes src into dst, returning both the number of bytes written to dst and the number consumed from src. If src contains invalid ascii85 data, Decode will return the number of bytes successfully written and a [CorruptInputError]. Decode ignores space and control characters in src. Often, ascii85-encoded data is wrapped in <~ and ~> symbols. Decode expects these to have been stripped by the caller.
func Decode(dst, src []byte, flush bool) (ndst, nsrc int, err error)

// NewDecoder constructs a new ascii85 stream decoder.
func NewDecoder(r io.Reader) io.Reader
