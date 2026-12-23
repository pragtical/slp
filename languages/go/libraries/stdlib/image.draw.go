// Package draw provides image composition functions.
package draw // import "image/draw"

// Image is an image.Image with a Set method to change a single pixel.
type Image struct{}

  // Set for `Image`. See [the package reference](https://pkg.go.dev/image/draw#Image.Set).
  func (v Image) Set(x, y int, c color.Color)

// RGBA64Image extends both the [Image] and [image.RGBA64Image] interfaces with a SetRGBA64 method to change a single pixel. SetRGBA64 is equivalent to calling Set, but it can avoid allocations from converting concrete color types to the [color.Color] interface type.
type RGBA64Image struct{}

  // Set for `RGBA64Image`. See [the package reference](https://pkg.go.dev/image/draw#RGBA64Image.Set).
  func (v RGBA64Image) Set(x, y int, c color.Color)

  // Set rgba64 for `RGBA64Image`. See [the package reference](https://pkg.go.dev/image/draw#RGBA64Image.SetRGBA64).
  func (v RGBA64Image) SetRGBA64(x, y int, c color.RGBA64)

// Quantizer produces a palette for an image.
type Quantizer struct{}

  // Quantize appends up to cap(p) - len(p) colors to p and returns the updated palette suitable for converting m to a paletted image.
  func (v Quantizer) Quantize(p color.Palette, m image.Image) color.Palette

// Op is a Porter-Duff compositing operator.
type Op struct{}

  // Draw implements the [Drawer] interface by calling the Draw function with this [Op].
  func (v Op) Draw(dst Image, r image.Rectangle, src image.Image, sp image.Point)

// Over specifies ``(src in mask) over dst''.
const Over Op

// Src specifies ``src in mask''.
const Src Op

// Drawer contains the [Draw] method.
type Drawer struct{}

  // Draw aligns r.Min in dst with sp in src and then replaces the rectangle r in dst with the result of drawing src on dst.
  func (v Drawer) Draw(dst Image, r image.Rectangle, src image.Image, sp image.Point)

// FloydSteinberg is a [Drawer] that is the [Src] [Op] with Floyd-Steinberg error diffusion.
var FloydSteinberg Drawer

// Draw calls [DrawMask] with a nil mask.
func Draw(dst Image, r image.Rectangle, src image.Image, sp image.Point, op Op)

// DrawMask aligns r.Min in dst with sp in src and mp in mask and then replaces the rectangle r in dst with the result of a Porter-Duff composition. A nil mask is treated as opaque.
func DrawMask(dst Image, r image.Rectangle, src image.Image, sp image.Point, mask image.Image, mp image.Point, op Op)
