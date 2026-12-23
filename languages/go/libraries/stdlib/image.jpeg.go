// Package jpeg implements a JPEG image decoder and encoder.
package jpeg // import "image/jpeg"

// A FormatError reports that the input is not a valid JPEG.
type FormatError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v FormatError) Error() string

// An UnsupportedError reports that the input uses a valid but unimplemented JPEG feature.
type UnsupportedError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnsupportedError) Error() string

// Deprecated: Reader is not used by the [image/jpeg] package and should not be used by others. It is kept for compatibility.
type Reader struct{}

// Decode reads a JPEG image from r and returns it as an [image.Image].
func Decode(r io.Reader) (image.Image, error)

// DecodeConfig returns the color model and dimensions of a JPEG image without decoding the entire image.
func DecodeConfig(r io.Reader) (image.Config, error)

// DefaultQuality is the default quality encoding parameter.
const DefaultQuality

// Options are the encoding parameters. Quality ranges from 1 to 100 inclusive, higher is better.
type Options struct{}

  // Quality recorded by `Options`. Access this field on the jpeg package’s `Options` value.
  Quality int

// Encode writes the Image m to w in JPEG 4:2:0 baseline format with the given options. Default parameters are used if a nil *[Options] is passed.
func Encode(w io.Writer, m image.Image, o *Options) error
