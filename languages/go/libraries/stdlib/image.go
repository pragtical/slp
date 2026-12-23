// Package image implements a basic 2-D image library.
package image // import "image"

// ErrFormat indicates that decoding encountered an unknown format.
var ErrFormat

// RegisterFormat registers an image format for use by [Decode]. Name is the name of the format, like "jpeg" or "png". Magic is the magic prefix that identifies the format's encoding. The magic string can contain "?" wildcards that each match any one byte. [Decode] is the function that decodes the encoded image. [DecodeConfig] is the function that decodes just its configuration.
func RegisterFormat(name, magic string, decode func(io.Reader) (Image, error), decodeConfig func(io.Reader) (Config, error))

// Decode decodes an image that has been encoded in a registered format. The string returned is the format name used during format registration. Format registration is typically done by an init function in the codec- specific package.
func Decode(r io.Reader) (Image, string, error)

// DecodeConfig decodes the color model and dimensions of an image that has been encoded in a registered format. The string returned is the format name used during format registration. Format registration is typically done by an init function in the codec-specific package.
func DecodeConfig(r io.Reader) (Config, string, error)

// A Point is an X, Y coordinate pair. The axes increase right and down.
type Point struct{}

  // Horizontal coordinate, increasing to the right.
  X int

  // Vertical coordinate, increasing downward.
  Y int

  // String returns a string representation of p like "(3,4)".
  func (v Point) String() string

  // Add returns the vector p+q.
  func (v Point) Add(q Point) Point

  // Sub returns the vector p-q.
  func (v Point) Sub(q Point) Point

  // Mul returns the vector p*k.
  func (v Point) Mul(k int) Point

  // Div returns the vector p/k.
  func (v Point) Div(k int) Point

  // In reports whether p is in r.
  func (v Point) In(r Rectangle) bool

  // Mod returns the point q in r such that p.X-q.X is a multiple of r's width and p.Y-q.Y is a multiple of r's height.
  func (v Point) Mod(r Rectangle) Point

  // Eq reports whether p and q are equal.
  func (v Point) Eq(q Point) bool

// ZP is the zero [Point].
var ZP Point

// Pt is shorthand for [Point]{X, Y}.
func Pt(X, Y int) Point

// A Rectangle contains the points with Min.X <= X < Max.X, Min.Y <= Y < Max.Y. It is well-formed if Min.X <= Max.X and likewise for Y. Points are always well-formed. A rectangle's methods always return well-formed outputs for well-formed inputs.
type Rectangle struct{}

  // Inclusive upper-left corner of the rectangle.
  Min Point

  // Exclusive lower-right corner. Subtract `Min` to obtain the size.
  Max Point

  // String returns a string representation of r like "(3,4)-(6,5)".
  func (v Rectangle) String() string

  // Dx returns r's width.
  func (v Rectangle) Dx() int

  // Dy returns r's height.
  func (v Rectangle) Dy() int

  // Size returns r's width and height.
  func (v Rectangle) Size() Point

  // Add returns the rectangle r translated by p.
  func (v Rectangle) Add(p Point) Rectangle

  // Sub returns the rectangle r translated by -p.
  func (v Rectangle) Sub(p Point) Rectangle

  // Inset returns the rectangle r inset by n, which may be negative. If either of r's dimensions is less than 2*n then an empty rectangle near the center of r will be returned.
  func (v Rectangle) Inset(n int) Rectangle

  // Intersect returns the largest rectangle contained by both r and s. If the two rectangles do not overlap then the zero rectangle will be returned.
  func (v Rectangle) Intersect(s Rectangle) Rectangle

  // Union returns the smallest rectangle that contains both r and s.
  func (v Rectangle) Union(s Rectangle) Rectangle

  // Empty reports whether the rectangle contains no points.
  func (v Rectangle) Empty() bool

  // Eq reports whether r and s contain the same set of points. All empty rectangles are considered equal.
  func (v Rectangle) Eq(s Rectangle) bool

  // Overlaps reports whether r and s have a non-empty intersection.
  func (v Rectangle) Overlaps(s Rectangle) bool

  // In reports whether every point in r is in s.
  func (v Rectangle) In(s Rectangle) bool

  // Canon returns the canonical version of r. The returned rectangle has minimum and maximum coordinates swapped if necessary so that it is well-formed.
  func (v Rectangle) Canon() Rectangle

  // At implements the [Image] interface.
  func (v Rectangle) At(x, y int) color.Color

  // RGBA64At implements the [RGBA64Image] interface.
  func (v Rectangle) RGBA64At(x, y int) color.RGBA64

  // Bounds implements the [Image] interface.
  func (v Rectangle) Bounds() Rectangle

  // ColorModel implements the [Image] interface.
  func (v Rectangle) ColorModel() color.Model

// ZR is the zero [Rectangle].
var ZR Rectangle

// Rect is shorthand for [Rectangle]{Pt(x0, y0), [Pt](x1, y1)}. The returned rectangle has minimum and maximum coordinates swapped if necessary so that it is well-formed.
func Rect(x0, y0, x1, y1 int) Rectangle

// Config holds an image's color model and dimensions.
type Config struct{}

  // Return the color model used when representing pixels in this image.
  ColorModel color.Model

  // Width recorded by `Config`. Access this field on the image package’s `Config` value.
  Width int

  // Height recorded by `Config`. Access this field on the image package’s `Config` value.
  Height int

// Image is a finite rectangular grid of [color.Color] values taken from a color model.
type Image struct{}

  // ColorModel returns the Image's color model.
  func (v Image) ColorModel() color.Model

  // Bounds returns the domain for which At can return non-zero color. The bounds do not necessarily contain the point (0, 0).
  func (v Image) Bounds() Rectangle

  // At returns the color of the pixel at (x, y). At(Bounds().Min.X, Bounds().Min.Y) returns the upper-left pixel of the grid. At(Bounds().Max.X-1, Bounds().Max.Y-1) returns the lower-right one.
  func (v Image) At(x, y int) color.Color

// RGBA64Image is an [Image] whose pixels can be converted directly to a color.RGBA64.
type RGBA64Image struct{}

  // RGBA64At returns the RGBA64 color of the pixel at (x, y). It is equivalent to calling At(x, y).RGBA() and converting the resulting 32-bit return values to a color.RGBA64, but it can avoid allocations from converting concrete color types to the color.Color interface type.
  func (v RGBA64Image) RGBA64At(x, y int) color.RGBA64

// PalettedImage is an image whose colors may come from a limited palette. If m is a PalettedImage and m.ColorModel() returns a [color.Palette] p, then m.At(x, y) should be equivalent to p[m.ColorIndexAt(x, y)]. If m's color model is not a color.Palette, then ColorIndexAt's behavior is undefined.
type PalettedImage struct{}

  // ColorIndexAt returns the palette index of the pixel at (x, y).
  func (v PalettedImage) ColorIndexAt(x, y int) uint8

// RGBA is an in-memory image whose At method returns [color.RGBA] values.
type RGBA struct{}

  // Pix holds the image's pixels, in R, G, B, A order. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*4].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v RGBA) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v RGBA) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v RGBA) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v RGBA) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.RGBA` without going through the `color.Color` interface.
  func (v RGBA) RGBAAt(x, y int) color.RGBA

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v RGBA) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v RGBA) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v RGBA) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.RGBA` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v RGBA) SetRGBA(x, y int, c color.RGBA)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v RGBA) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v RGBA) Opaque() bool

// NewRGBA returns a new [RGBA] image with the given bounds.
func NewRGBA(r Rectangle) *RGBA

// RGBA64 is an in-memory image whose At method returns [color.RGBA64] values.
type RGBA64 struct{}

  // Pix holds the image's pixels, in R, G, B, A order and big-endian format. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*8].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v RGBA64) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v RGBA64) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v RGBA64) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v RGBA64) RGBA64At(x, y int) color.RGBA64

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v RGBA64) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v RGBA64) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v RGBA64) SetRGBA64(x, y int, c color.RGBA64)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v RGBA64) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v RGBA64) Opaque() bool

// NewRGBA64 returns a new [RGBA64] image with the given bounds.
func NewRGBA64(r Rectangle) *RGBA64

// NRGBA is an in-memory image whose At method returns [color.NRGBA] values.
type NRGBA struct{}

  // Pix holds the image's pixels, in R, G, B, A order. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*4].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v NRGBA) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v NRGBA) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v NRGBA) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v NRGBA) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.NRGBA` without going through the `color.Color` interface.
  func (v NRGBA) NRGBAAt(x, y int) color.NRGBA

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v NRGBA) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v NRGBA) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v NRGBA) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.NRGBA` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v NRGBA) SetNRGBA(x, y int, c color.NRGBA)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v NRGBA) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v NRGBA) Opaque() bool

// NewNRGBA returns a new [NRGBA] image with the given bounds.
func NewNRGBA(r Rectangle) *NRGBA

// NRGBA64 is an in-memory image whose At method returns [color.NRGBA64] values.
type NRGBA64 struct{}

  // Pix holds the image's pixels, in R, G, B, A order and big-endian format. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*8].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v NRGBA64) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v NRGBA64) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v NRGBA64) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v NRGBA64) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.NRGBA64` without going through the `color.Color` interface.
  func (v NRGBA64) NRGBA64At(x, y int) color.NRGBA64

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v NRGBA64) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v NRGBA64) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v NRGBA64) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.NRGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v NRGBA64) SetNRGBA64(x, y int, c color.NRGBA64)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v NRGBA64) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v NRGBA64) Opaque() bool

// NewNRGBA64 returns a new [NRGBA64] image with the given bounds.
func NewNRGBA64(r Rectangle) *NRGBA64

// Alpha is an in-memory image whose At method returns [color.Alpha] values.
type Alpha struct{}

  // Pix holds the image's pixels, as alpha values. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*1].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v Alpha) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v Alpha) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v Alpha) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v Alpha) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.Alpha` without going through the `color.Color` interface.
  func (v Alpha) AlphaAt(x, y int) color.Alpha

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v Alpha) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v Alpha) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Alpha) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.Alpha` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Alpha) SetAlpha(x, y int, c color.Alpha)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v Alpha) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v Alpha) Opaque() bool

// NewAlpha returns a new [Alpha] image with the given bounds.
func NewAlpha(r Rectangle) *Alpha

// Alpha16 is an in-memory image whose At method returns [color.Alpha16] values.
type Alpha16 struct{}

  // Pix holds the image's pixels, as alpha values in big-endian format. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*2].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v Alpha16) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v Alpha16) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v Alpha16) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v Alpha16) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.Alpha16` without going through the `color.Color` interface.
  func (v Alpha16) Alpha16At(x, y int) color.Alpha16

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v Alpha16) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v Alpha16) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Alpha16) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.Alpha16` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Alpha16) SetAlpha16(x, y int, c color.Alpha16)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v Alpha16) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v Alpha16) Opaque() bool

// NewAlpha16 returns a new [Alpha16] image with the given bounds.
func NewAlpha16(r Rectangle) *Alpha16

// Gray is an in-memory image whose At method returns [color.Gray] values.
type Gray struct{}

  // Pix holds the image's pixels, as gray values. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*1].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v Gray) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v Gray) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v Gray) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v Gray) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.Gray` without going through the `color.Color` interface.
  func (v Gray) GrayAt(x, y int) color.Gray

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v Gray) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v Gray) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Gray) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.Gray` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Gray) SetGray(x, y int, c color.Gray)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v Gray) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v Gray) Opaque() bool

// NewGray returns a new [Gray] image with the given bounds.
func NewGray(r Rectangle) *Gray

// Gray16 is an in-memory image whose At method returns [color.Gray16] values.
type Gray16 struct{}

  // Pix holds the image's pixels, as gray values in big-endian format. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*2].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v Gray16) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v Gray16) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v Gray16) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v Gray16) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.Gray16` without going through the `color.Color` interface.
  func (v Gray16) Gray16At(x, y int) color.Gray16

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v Gray16) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v Gray16) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Gray16) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.Gray16` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Gray16) SetGray16(x, y int, c color.Gray16)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v Gray16) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v Gray16) Opaque() bool

// NewGray16 returns a new [Gray16] image with the given bounds.
func NewGray16(r Rectangle) *Gray16

// CMYK is an in-memory image whose At method returns [color.CMYK] values.
type CMYK struct{}

  // Pix holds the image's pixels, in C, M, Y, K order. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*4].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v CMYK) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v CMYK) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v CMYK) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v CMYK) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.CMYK` without going through the `color.Color` interface.
  func (v CMYK) CMYKAt(x, y int) color.CMYK

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v CMYK) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v CMYK) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v CMYK) SetRGBA64(x, y int, c color.RGBA64)

  // Write the `color.CMYK` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v CMYK) SetCMYK(x, y int, c color.CMYK)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v CMYK) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v CMYK) Opaque() bool

// NewCMYK returns a new CMYK image with the given bounds.
func NewCMYK(r Rectangle) *CMYK

// Paletted is an in-memory image of uint8 indices into a given palette.
type Paletted struct{}

  // Pix holds the image's pixels, as palette indices. The pixel at (x, y) starts at Pix[(y-Rect.Min.Y)*Stride + (x-Rect.Min.X)*1].
  Pix []uint8

  // Stride is the Pix stride (in bytes) between vertically adjacent pixels.
  Stride int

  // Rect is the image's bounds.
  Rect Rectangle

  // Palette is the image's palette.
  Palette color.Palette

  // Return the color model used when representing pixels in this image.
  func (v Paletted) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v Paletted) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v Paletted) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v Paletted) RGBA64At(x, y int) color.RGBA64

  // PixOffset returns the index of the first element of Pix that corresponds to the pixel at (x, y).
  func (v Paletted) PixOffset(x, y int) int

  // Set the pixel at `(x, y)`, converting the supplied color to the image’s color model.
  func (v Paletted) Set(x, y int, c color.Color)

  // Write the `color.RGBA64` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Paletted) SetRGBA64(x, y int, c color.RGBA64)

  // Read the pixel at `(x, y)` directly as `color.ColorIndex` without going through the `color.Color` interface.
  func (v Paletted) ColorIndexAt(x, y int) uint8

  // Write the `color.ColorIndex` pixel at `(x, y)`. Coordinates outside the bounds are ignored.
  func (v Paletted) SetColorIndex(x, y int, index uint8)

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v Paletted) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v Paletted) Opaque() bool

// NewPaletted returns a new [Paletted] image with the given width, height and palette.
func NewPaletted(r Rectangle, p color.Palette) *Paletted

// Black is an opaque black uniform image.
var Black

// White is an opaque white uniform image.
var White

// Transparent is a fully transparent uniform image.
var Transparent

// Opaque is a fully opaque uniform image.
var Opaque

// Uniform is an infinite-sized [Image] of uniform color. It implements the [color.Color], [color.Model], and [Image] interfaces.
type Uniform struct{}

  // C recorded by `Uniform`. Access this field on the image package’s `Uniform` value.
  C color.Color

  // Returns `c.C.RGBA()`.
  func (v Uniform) RGBA() (r, g, b, a uint32)

  // Return the color model used when representing pixels in this image.
  func (v Uniform) ColorModel() color.Model

  // Returns `c.C`.
  func (v Uniform) Convert(color.Color) color.Color

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v Uniform) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v Uniform) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v Uniform) RGBA64At(x, y int) color.RGBA64

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v Uniform) Opaque() bool

// NewUniform returns a new [Uniform] image of the given color.
func NewUniform(c color.Color) *Uniform

// YCbCrSubsampleRatio is the chroma subsample ratio used in a YCbCr image.
type YCbCrSubsampleRatio struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v YCbCrSubsampleRatio) String() string

// Value `0` of type `YCbCrSubsampleRatio`. Compare against `image.YCbCrSubsampleRatio444`.
const YCbCrSubsampleRatio444 YCbCrSubsampleRatio

// Value `1` of type `YCbCrSubsampleRatio`. Compare against `image.YCbCrSubsampleRatio422`.
const YCbCrSubsampleRatio422 YCbCrSubsampleRatio

// Value `2` of type `YCbCrSubsampleRatio`. Compare against `image.YCbCrSubsampleRatio420`.
const YCbCrSubsampleRatio420 YCbCrSubsampleRatio

// Value `3` of type `YCbCrSubsampleRatio`. Compare against `image.YCbCrSubsampleRatio440`.
const YCbCrSubsampleRatio440 YCbCrSubsampleRatio

// Value `4` of type `YCbCrSubsampleRatio`. Compare against `image.YCbCrSubsampleRatio411`.
const YCbCrSubsampleRatio411 YCbCrSubsampleRatio

// Value `5` of type `YCbCrSubsampleRatio`. Compare against `image.YCbCrSubsampleRatio410`.
const YCbCrSubsampleRatio410 YCbCrSubsampleRatio

// YCbCr is an in-memory image of Y'CbCr colors. There is one Y sample per pixel, but each Cb and Cr sample can span one or more pixels. YStride is the Y slice index delta between vertically adjacent pixels. CStride is the Cb and Cr slice index delta between vertically adjacent pixels that map to separate chroma samples. It is not an absolute requirement, but YStride and len(Y) are typically multiples of 8, and:
type YCbCr struct{}

  // Y recorded by `YCbCr`. The slice preserves the order of the entries.
  Y []uint8

  // Cb recorded by `YCbCr`. The slice preserves the order of the entries.
  Cb []uint8

  // Cr recorded by `YCbCr`. The slice preserves the order of the entries.
  Cr []uint8

  // Y stride recorded by `YCbCr`. Access this field on the image package’s `YCbCr` value.
  YStride int

  // C stride recorded by `YCbCr`. Access this field on the image package’s `YCbCr` value.
  CStride int

  // Subsample ratio recorded by `YCbCr`. Access this field on the image package’s `YCbCr` value.
  SubsampleRatio YCbCrSubsampleRatio

  // Rect recorded by `YCbCr`. Access this field on the image package’s `YCbCr` value.
  Rect Rectangle

  // Return the color model used when representing pixels in this image.
  func (v YCbCr) ColorModel() color.Model

  // Return the image rectangle. Iterate from `Min` up to but excluding `Max` on each axis.
  func (v YCbCr) Bounds() Rectangle

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v YCbCr) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v YCbCr) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.YCbCr` without going through the `color.Color` interface.
  func (v YCbCr) YCbCrAt(x, y int) color.YCbCr

  // YOffset returns the index of the first element of Y that corresponds to the pixel at (x, y).
  func (v YCbCr) YOffset(x, y int) int

  // COffset returns the index of the first element of Cb or Cr that corresponds to the pixel at (x, y).
  func (v YCbCr) COffset(x, y int) int

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v YCbCr) SubImage(r Rectangle) Image

  // Report whether every pixel has a fully opaque alpha channel.
  func (v YCbCr) Opaque() bool

// NewYCbCr returns a new YCbCr image with the given bounds and subsample ratio.
func NewYCbCr(r Rectangle, subsampleRatio YCbCrSubsampleRatio) *YCbCr

// NYCbCrA is an in-memory image of non-alpha-premultiplied Y'CbCr-with-alpha colors. A and AStride are analogous to the Y and YStride fields of the embedded YCbCr.
type NYCbCrA struct{}

  // Embedded field `YCbCr`. Access it with `v.YCbCr` to select this component explicitly.
  YCbCr YCbCr

  // A recorded by `NYCbCrA`. The slice preserves the order of the entries.
  A []uint8

  // A stride recorded by `NYCbCrA`. Access this field on the image package’s `NYCbCrA` value.
  AStride int

  // Return the color model used when representing pixels in this image.
  func (v NYCbCrA) ColorModel() color.Model

  // Return the color of the pixel at `(x, y)`. Use `Bounds` to determine the valid coordinates.
  func (v NYCbCrA) At(x, y int) color.Color

  // Read the pixel at `(x, y)` directly as `color.RGBA64` without going through the `color.Color` interface.
  func (v NYCbCrA) RGBA64At(x, y int) color.RGBA64

  // Read the pixel at `(x, y)` directly as `color.NYCbCrA` without going through the `color.Color` interface.
  func (v NYCbCrA) NYCbCrAAt(x, y int) color.NYCbCrA

  // AOffset returns the index of the first element of A that corresponds to the pixel at (x, y).
  func (v NYCbCrA) AOffset(x, y int) int

  // SubImage returns an image representing the portion of the image p visible through r. The returned value shares pixels with the original image.
  func (v NYCbCrA) SubImage(r Rectangle) Image

  // Opaque scans the entire image and reports whether it is fully opaque.
  func (v NYCbCrA) Opaque() bool

// NewNYCbCrA returns a new [NYCbCrA] image with the given bounds and subsample ratio.
func NewNYCbCrA(r Rectangle, subsampleRatio YCbCrSubsampleRatio) *NYCbCrA
