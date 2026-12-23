// Package color implements a basic color library.
package color // import "image/color"

// Color can convert itself to alpha-premultiplied 16-bits per channel RGBA. The conversion may be lossy.
type Color struct{}

  // RGBA returns the alpha-premultiplied red, green, blue and alpha values for the color. Each value ranges within [0, 0xffff], but is represented by a uint32 so that multiplying by a blend factor up to 0xffff will not overflow.
  func (v Color) RGBA() (r, g, b, a uint32)

// RGBA represents a traditional 32-bit alpha-premultiplied color, having 8 bits for each of red, green, blue and alpha.
type RGBA struct{}

  // Red component of `RGBA`. The maximum channel value is 255.
  R uint8

  // Green component of `RGBA`. The maximum channel value is 255.
  G uint8

  // Blue component of `RGBA`. The maximum channel value is 255.
  B uint8

  // Alpha component of `RGBA`. The maximum channel value is 255.
  A uint8

  // RGBA for `RGBA`. Returns `(r, g, b, a uint32)`.
  func (v RGBA) RGBA() (r, g, b, a uint32)

// RGBA64 represents a 64-bit alpha-premultiplied color, having 16 bits for each of red, green, blue and alpha.
type RGBA64 struct{}

  // Red component of `RGBA64`. The maximum channel value is 65535.
  R uint16

  // Green component of `RGBA64`. The maximum channel value is 65535.
  G uint16

  // Blue component of `RGBA64`. The maximum channel value is 65535.
  B uint16

  // Alpha component of `RGBA64`. The maximum channel value is 65535.
  A uint16

  // Returns `uint32(c.R), uint32(c.G), uint32(c.B), uint32(c.A)`.
  func (v RGBA64) RGBA() (r, g, b, a uint32)

// NRGBA represents a non-alpha-premultiplied 32-bit color.
type NRGBA struct{}

  // Red component of `NRGBA`. The maximum channel value is 255.
  R uint8

  // Green component of `NRGBA`. The maximum channel value is 255.
  G uint8

  // Blue component of `NRGBA`. The maximum channel value is 255.
  B uint8

  // Alpha component of `NRGBA`. The maximum channel value is 255.
  A uint8

  // RGBA for `NRGBA`. Returns `(r, g, b, a uint32)`.
  func (v NRGBA) RGBA() (r, g, b, a uint32)

// NRGBA64 represents a non-alpha-premultiplied 64-bit color, having 16 bits for each of red, green, blue and alpha.
type NRGBA64 struct{}

  // Red component of `NRGBA64`. The maximum channel value is 65535.
  R uint16

  // Green component of `NRGBA64`. The maximum channel value is 65535.
  G uint16

  // Blue component of `NRGBA64`. The maximum channel value is 65535.
  B uint16

  // Alpha component of `NRGBA64`. The maximum channel value is 65535.
  A uint16

  // RGBA for `NRGBA64`. Returns `(r, g, b, a uint32)`.
  func (v NRGBA64) RGBA() (r, g, b, a uint32)

// Alpha represents an 8-bit alpha color.
type Alpha struct{}

  // Alpha component of `Alpha`. The maximum channel value is 255.
  A uint8

  // RGBA for `Alpha`. Returns `(r, g, b, a uint32)`.
  func (v Alpha) RGBA() (r, g, b, a uint32)

// Alpha16 represents a 16-bit alpha color.
type Alpha16 struct{}

  // Alpha component of `Alpha16`. The maximum channel value is 65535.
  A uint16

  // RGBA for `Alpha16`. Returns `(r, g, b, a uint32)`.
  func (v Alpha16) RGBA() (r, g, b, a uint32)

// Gray represents an 8-bit grayscale color.
type Gray struct{}

  // Luminance component of `Gray`. The maximum channel value is 255.
  Y uint8

  // RGBA for `Gray`. Returns `(r, g, b, a uint32)`.
  func (v Gray) RGBA() (r, g, b, a uint32)

// Gray16 represents a 16-bit grayscale color.
type Gray16 struct{}

  // Luminance component of `Gray16`. The maximum channel value is 65535.
  Y uint16

  // RGBA for `Gray16`. Returns `(r, g, b, a uint32)`.
  func (v Gray16) RGBA() (r, g, b, a uint32)

// Model can convert any [Color] to one from its own color model. The conversion may be lossy.
type Model struct{}

  // Convert for `Model`. Returns `Color`.
  func (v Model) Convert(c Color) Color

// ModelFunc returns a [Model] that invokes f to implement the conversion.
func ModelFunc(f func(Color) Color) Model

// Models for the standard color types.
var RGBAModel Model

// Models for the standard color types.
var RGBA64Model Model

// Models for the standard color types.
var NRGBAModel Model

// Models for the standard color types.
var NRGBA64Model Model

// Models for the standard color types.
var AlphaModel Model

// Models for the standard color types.
var Alpha16Model Model

// Models for the standard color types.
var GrayModel Model

// Models for the standard color types.
var Gray16Model Model

// Palette is a palette of colors.
type Palette struct{}

  // Convert returns the palette color closest to c in Euclidean R,G,B space.
  func (v Palette) Convert(c Color) Color

  // Index returns the index of the palette color closest to c in Euclidean R,G,B,A space.
  func (v Palette) Index(c Color) int

// Standard colors.
var Black

// Standard colors.
var White

// Standard colors.
var Transparent

// Standard colors.
var Opaque

// RGBToYCbCr converts an RGB triple to a Y'CbCr triple.
func RGBToYCbCr(r, g, b uint8) (uint8, uint8, uint8)

// YCbCrToRGB converts a Y'CbCr triple to an RGB triple.
func YCbCrToRGB(y, cb, cr uint8) (uint8, uint8, uint8)

// YCbCr represents a fully opaque 24-bit Y'CbCr color, having 8 bits each for one luma and two chroma components.
type YCbCr struct{}

  // Luminance component of `YCbCr`. The maximum channel value is 255.
  Y uint8

  // Cb recorded by `YCbCr`. Access this field on the color package’s `YCbCr` value.
  Cb uint8

  // Cr recorded by `YCbCr`. Access this field on the color package’s `YCbCr` value.
  Cr uint8

  // RGBA for `YCbCr`. Returns `(uint32, uint32, uint32, uint32)`.
  func (v YCbCr) RGBA() (uint32, uint32, uint32, uint32)

// YCbCrModel is the [Model] for Y'CbCr colors.
var YCbCrModel Model

// NYCbCrA represents a non-alpha-premultiplied Y'CbCr-with-alpha color, having 8 bits each for one luma, two chroma and one alpha component.
type NYCbCrA struct{}

  // Embedded field `YCbCr`. Access it with `v.YCbCr` to select this component explicitly.
  YCbCr YCbCr

  // Alpha component of `NYCbCrA`. The maximum channel value is 255.
  A uint8

  // RGBA for `NYCbCrA`. Returns `(uint32, uint32, uint32, uint32)`.
  func (v NYCbCrA) RGBA() (uint32, uint32, uint32, uint32)

// NYCbCrAModel is the [Model] for non-alpha-premultiplied Y'CbCr-with-alpha colors.
var NYCbCrAModel Model

// RGBToCMYK converts an RGB triple to a CMYK quadruple.
func RGBToCMYK(r, g, b uint8) (uint8, uint8, uint8, uint8)

// CMYKToRGB converts a [CMYK] quadruple to an RGB triple.
func CMYKToRGB(c, m, y, k uint8) (uint8, uint8, uint8)

// CMYK represents a fully opaque CMYK color, having 8 bits for each of cyan, magenta, yellow and black.
type CMYK struct{}

  // Cyan component of `CMYK`. The maximum channel value is 255.
  C uint8

  // Magenta component of `CMYK`. The maximum channel value is 255.
  M uint8

  // Luminance component of `CMYK`. The maximum channel value is 255.
  Y uint8

  // Black component of `CMYK`. The maximum channel value is 255.
  K uint8

  // RGBA for `CMYK`. Returns `(uint32, uint32, uint32, uint32)`.
  func (v CMYK) RGBA() (uint32, uint32, uint32, uint32)

// CMYKModel is the [Model] for CMYK colors.
var CMYKModel Model
