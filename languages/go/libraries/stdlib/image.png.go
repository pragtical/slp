// Package png implements a PNG image decoder and encoder.
package png // import "image/png"

// A FormatError reports that the input is not a valid PNG.
type FormatError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v FormatError) Error() string

// An UnsupportedError reports that the input uses a valid but unimplemented PNG feature.
type UnsupportedError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnsupportedError) Error() string

// Decode reads a PNG image from r and returns it as an [image.Image]. The type of Image returned depends on the PNG contents.
func Decode(r io.Reader) (image.Image, error)

// DecodeConfig returns the color model and dimensions of a PNG image without decoding the entire image.
func DecodeConfig(r io.Reader) (image.Config, error)

// Encoder configures encoding PNG images.
type Encoder struct{}

  // Compression level recorded by `Encoder`. Access this field on the png package’s `Encoder` value.
  CompressionLevel CompressionLevel

  // BufferPool optionally specifies a buffer pool to get temporary EncoderBuffers when encoding an image.
  BufferPool EncoderBufferPool

  // Encode writes the Image m to w in PNG format.
  func (v Encoder) Encode(w io.Writer, m image.Image) error

// EncoderBufferPool is an interface for getting and returning temporary instances of the [EncoderBuffer] struct. This can be used to reuse buffers when encoding multiple images.
type EncoderBufferPool struct{}

  // Get for `EncoderBufferPool`. Returns `*EncoderBuffer`.
  func (v EncoderBufferPool) Get() *EncoderBuffer

  // Put for `EncoderBufferPool`. See [the package reference](https://pkg.go.dev/image/png#EncoderBufferPool.Put).
  func (v EncoderBufferPool) Put(*EncoderBuffer)

// EncoderBuffer holds the buffers used for encoding PNG images.
type EncoderBuffer struct{}

// CompressionLevel indicates the compression level.
type CompressionLevel struct{}

// Value `0` of type `CompressionLevel`. Compare against `png.DefaultCompression`.
const DefaultCompression CompressionLevel

// Value `-1` of type `CompressionLevel`. Compare against `png.NoCompression`.
const NoCompression CompressionLevel

// Value `-2` of type `CompressionLevel`. Compare against `png.BestSpeed`.
const BestSpeed CompressionLevel

// Value `-3` of type `CompressionLevel`. Compare against `png.BestCompression`.
const BestCompression CompressionLevel

// Encode writes the Image m to w in PNG format. Any Image may be encoded, but images that are not [image.NRGBA] might be encoded lossily.
func Encode(w io.Writer, m image.Image) error
