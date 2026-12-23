// Package gif implements a GIF image decoder and encoder.
package gif // import "image/gif"

// Disposal Methods.
const DisposalNone

// Disposal Methods.
const DisposalBackground

// Disposal Methods.
const DisposalPrevious

// Decode reads a GIF image from r and returns the first embedded image as an [image.Image].
func Decode(r io.Reader) (image.Image, error)

// GIF represents the possibly multiple images stored in a GIF file.
type GIF struct{}

  // The successive images.
  Image []*image.Paletted

  // The successive delay times, one per frame, in 100ths of a second.
  Delay []int

  // LoopCount controls the number of times an animation will be restarted during display. A LoopCount of 0 means to loop forever. A LoopCount of -1 means to show each frame only once. Otherwise, the animation is looped LoopCount+1 times.
  LoopCount int

  // Disposal is the successive disposal methods, one per frame. For backwards compatibility, a nil Disposal is valid to pass to EncodeAll, and implies that each frame's disposal method is 0 (no disposal specified).
  Disposal []byte

  // Config is the global color table (palette), width and height. A nil or empty-color.Palette Config.ColorModel means that each frame has its own color table and there is no global color table. Each frame's bounds must be within the rectangle defined by the two points (0, 0) and (Config.Width, Config.Height).
  Config image.Config

  // BackgroundIndex is the background index in the global color table, for use with the DisposalBackground disposal method.
  BackgroundIndex byte

// DecodeAll reads a GIF image from r and returns the sequential frames and timing information.
func DecodeAll(r io.Reader) (*GIF, error)

// DecodeConfig returns the global color model and dimensions of a GIF image without decoding the entire image.
func DecodeConfig(r io.Reader) (image.Config, error)

// Options are the encoding parameters.
type Options struct{}

  // NumColors is the maximum number of colors used in the image. It ranges from 1 to 256.
  NumColors int

  // Quantizer is used to produce a palette with size NumColors. palette.Plan9 is used in place of a nil Quantizer.
  Quantizer draw.Quantizer

  // Drawer is used to convert the source image to the desired palette. draw.FloydSteinberg is used in place of a nil Drawer.
  Drawer draw.Drawer

// EncodeAll writes the images in g to w in GIF format with the given loop count and delay between frames.
func EncodeAll(w io.Writer, g *GIF) error

// Encode writes the Image m to w in GIF format.
func Encode(w io.Writer, m image.Image, o *Options) error
