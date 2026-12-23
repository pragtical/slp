// `image` provides basic in-memory 2D image types and geometry helpers, translated from Go's `image` package into V-style APIs.
module image
  // Black constant used by `image`. Refer to the named constant so the value follows the selected target.
  pub const black

  // err_format indicates that decoding encountered an unknown format.
  pub const err_format
  // Opaque constant used by `image`. Refer to the named constant so the value follows the selected target.
  pub const opaque
  // Transparent constant used by `image`. Refer to the named constant so the value follows the selected target.
  pub const transparent
  // White constant used by `image`. Refer to the named constant so the value follows the selected target.
  pub const white

  // YCbCrSubsampleRatio is the chroma subsample ratio used by a YCbCr image.
  pub enum YCbCrSubsampleRatio

  // alpha_at returns the pixel at x, y as Alpha.
  pub fn (s Alpha) alpha_at(x int, y int) color.Alpha

  // at returns the pixel at x, y as a color.
  pub fn (s Alpha) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s Alpha) bounds() Rectangle

  // color_model returns the Alpha color model.
  pub fn (s Alpha) color_model() color.Model

  // opaque reports whether every pixel is fully opaque.
  pub fn (s Alpha) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s Alpha) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s Alpha) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s Alpha) set(x int, y int, c color.Color)

  // set_alpha stores c at x, y.
  pub fn (s Alpha) set_alpha(x int, y int, c color.Alpha)

  // set_rgba64 stores c at x, y.
  pub fn (s Alpha) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s Alpha) sub_image(r Rectangle) Alpha

  // alpha16_at returns the pixel at x, y as Alpha16.
  pub fn (s Alpha16) alpha16_at(x int, y int) color.Alpha16

  // at returns the pixel at x, y as a color.
  pub fn (s Alpha16) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s Alpha16) bounds() Rectangle

  // color_model returns the Alpha16 color model.
  pub fn (s Alpha16) color_model() color.Model

  // opaque reports whether every pixel is fully opaque.
  pub fn (s Alpha16) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s Alpha16) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s Alpha16) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s Alpha16) set(x int, y int, c color.Color)

  // set_alpha16 stores c at x, y.
  pub fn (s Alpha16) set_alpha16(x int, y int, c color.Alpha16)

  // set_rgba64 stores c at x, y.
  pub fn (s Alpha16) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s Alpha16) sub_image(r Rectangle) Alpha16

  // peek returns the next n bytes without consuming them.
  pub fn (s BufferedPeekReader) peek(n int) ![]u8

  // read implements io.Reader for BufferedPeekReader.
  pub fn (s BufferedPeekReader) read(mut buf []u8) !int

  // at returns the pixel at x, y as a color.
  pub fn (s CMYK) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s CMYK) bounds() Rectangle

  // cmyk_at returns the pixel at x, y as CMYK.
  pub fn (s CMYK) cmyk_at(x int, y int) color.CMYK

  // color_model returns the CMYK color model.
  pub fn (s CMYK) color_model() color.Model

  // opaque reports whether every pixel is fully opaque.
  pub fn (s CMYK) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s CMYK) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s CMYK) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s CMYK) set(x int, y int, c color.Color)

  // set_cmyk stores c at x, y.
  pub fn (s CMYK) set_cmyk(x int, y int, c color.CMYK)

  // set_rgba64 stores c at x, y.
  pub fn (s CMYK) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s CMYK) sub_image(r Rectangle) CMYK

  // at returns the pixel at x, y as a color.
  pub fn (s Gray) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s Gray) bounds() Rectangle

  // color_model returns the Gray color model.
  pub fn (s Gray) color_model() color.Model

  // gray_at returns the pixel at x, y as Gray.
  pub fn (s Gray) gray_at(x int, y int) color.Gray

  // opaque reports whether every pixel is fully opaque.
  pub fn (s Gray) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s Gray) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s Gray) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s Gray) set(x int, y int, c color.Color)

  // set_gray stores c at x, y.
  pub fn (s Gray) set_gray(x int, y int, c color.Gray)

  // set_rgba64 stores c at x, y.
  pub fn (s Gray) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s Gray) sub_image(r Rectangle) Gray

  // at returns the pixel at x, y as a color.
  pub fn (s Gray16) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s Gray16) bounds() Rectangle

  // color_model returns the Gray16 color model.
  pub fn (s Gray16) color_model() color.Model

  // gray16_at returns the pixel at x, y as Gray16.
  pub fn (s Gray16) gray16_at(x int, y int) color.Gray16

  // opaque reports whether every pixel is fully opaque.
  pub fn (s Gray16) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s Gray16) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s Gray16) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s Gray16) set(x int, y int, c color.Color)

  // set_gray16 stores c at x, y.
  pub fn (s Gray16) set_gray16(x int, y int, c color.Gray16)

  // set_rgba64 stores c at x, y.
  pub fn (s Gray16) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s Gray16) sub_image(r Rectangle) Gray16

  // at returns the pixel at x, y as a color.
  pub fn (s NRGBA) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s NRGBA) bounds() Rectangle

  // color_model returns the NRGBA color model.
  pub fn (s NRGBA) color_model() color.Model

  // nrgba_at returns the pixel at x, y as NRGBA.
  pub fn (s NRGBA) nrgba_at(x int, y int) color.NRGBA

  // opaque reports whether every pixel is fully opaque.
  pub fn (s NRGBA) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s NRGBA) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s NRGBA) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s NRGBA) set(x int, y int, c color.Color)

  // set_nrgba stores c at x, y.
  pub fn (s NRGBA) set_nrgba(x int, y int, c color.NRGBA)

  // set_rgba64 stores c at x, y after converting to non-premultiplied RGBA.
  pub fn (s NRGBA) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s NRGBA) sub_image(r Rectangle) NRGBA

  // at returns the pixel at x, y as a color.
  pub fn (s NRGBA64) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s NRGBA64) bounds() Rectangle

  // color_model returns the NRGBA64 color model.
  pub fn (s NRGBA64) color_model() color.Model

  // nrgba64_at returns the pixel at x, y as NRGBA64.
  pub fn (s NRGBA64) nrgba64_at(x int, y int) color.NRGBA64

  // opaque reports whether every pixel is fully opaque.
  pub fn (s NRGBA64) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s NRGBA64) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s NRGBA64) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s NRGBA64) set(x int, y int, c color.Color)

  // set_nrgba64 stores c at x, y.
  pub fn (s NRGBA64) set_nrgba64(x int, y int, c color.NRGBA64)

  // set_rgba64 stores c at x, y after converting to non-premultiplied RGBA.
  pub fn (s NRGBA64) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s NRGBA64) sub_image(r Rectangle) NRGBA64

  // a_offset returns the first alpha index for x, y.
  pub fn (s NYCbCrA) a_offset(x int, y int) int

  // at returns the pixel at x, y as a color.
  pub fn (s NYCbCrA) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s NYCbCrA) bounds() Rectangle

  // color_model returns the NYCbCrA color model.
  pub fn (s NYCbCrA) color_model() color.Model

  // nycbcra_at returns the pixel at x, y as NYCbCrA.
  pub fn (s NYCbCrA) nycbcra_at(x int, y int) color.NYCbCrA

  // opaque reports whether every pixel is fully opaque.
  pub fn (s NYCbCrA) opaque() bool

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s NYCbCrA) rgba64_at(x int, y int) color.RGBA64

  // sub_image returns the portion of p visible through r, sharing its pixel storage.
  pub fn (s NYCbCrA) sub_image(r Rectangle) NYCbCrA

  // at returns the color at x, y.
  pub fn (s Paletted) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s Paletted) bounds() Rectangle

  // color_index_at returns the palette index at x, y.
  pub fn (s Paletted) color_index_at(x int, y int) u8

  // color_model returns the image palette.
  pub fn (s Paletted) color_model() color.Model

  // opaque reports whether every referenced palette color is fully opaque.
  pub fn (s Paletted) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s Paletted) pix_offset(x int, y int) int

  // rgba64_at returns the color at x, y as RGBA64.
  pub fn (s Paletted) rgba64_at(x int, y int) color.RGBA64

  // set stores c's nearest palette index at x, y.
  pub fn (s Paletted) set(x int, y int, c color.Color)

  // set_color_index stores index at x, y.
  pub fn (s Paletted) set_color_index(x int, y int, index u8)

  // set_rgba64 stores c's nearest palette index at x, y.
  pub fn (s Paletted) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s Paletted) sub_image(r Rectangle) Paletted

  // add returns the vector p + q.
  pub fn (s Point) add(q Point) Point

  // div returns the vector p / k.
  pub fn (s Point) div(k int) Point

  // eq reports whether p and q are equal.
  pub fn (s Point) eq(q Point) bool

  // in_rect reports whether p is inside r.
  pub fn (s Point) in_rect(r Rectangle) bool

  // mod returns the point q in r where p - q is a multiple of r's size.
  pub fn (s Point) mod(r Rectangle) Point

  // mul returns the vector p * k.
  pub fn (s Point) mul(k int) Point

  // str returns a string representation like `(3,4)`.
  pub fn (s Point) str() string

  // sub returns the vector p - q.
  pub fn (s Point) sub(q Point) Point

  // at returns the pixel at x, y as a color.
  pub fn (s RGBA) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s RGBA) bounds() Rectangle

  // color_model returns the RGBA color model.
  pub fn (s RGBA) color_model() color.Model

  // opaque reports whether every pixel is fully opaque.
  pub fn (s RGBA) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s RGBA) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s RGBA) rgba64_at(x int, y int) color.RGBA64

  // rgba_at returns the pixel at x, y as RGBA.
  pub fn (s RGBA) rgba_at(x int, y int) color.RGBA

  // set stores c at x, y.
  pub fn (s RGBA) set(x int, y int, c color.Color)

  // set_rgba stores c at x, y.
  pub fn (s RGBA) set_rgba(x int, y int, c color.RGBA)

  // set_rgba64 stores c at x, y.
  pub fn (s RGBA) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s RGBA) sub_image(r Rectangle) RGBA

  // at returns the pixel at x, y as a color.
  pub fn (s RGBA64) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s RGBA64) bounds() Rectangle

  // color_model returns the RGBA64 color model.
  pub fn (s RGBA64) color_model() color.Model

  // opaque reports whether every pixel is fully opaque.
  pub fn (s RGBA64) opaque() bool

  // pix_offset returns the first pix index for x, y.
  pub fn (s RGBA64) pix_offset(x int, y int) int

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s RGBA64) rgba64_at(x int, y int) color.RGBA64

  // set stores c at x, y.
  pub fn (s RGBA64) set(x int, y int, c color.Color)

  // set_rgba64 stores c at x, y.
  pub fn (s RGBA64) set_rgba64(x int, y int, c color.RGBA64)

  // sub_image returns the portion of p visible through r.
  pub fn (s RGBA64) sub_image(r Rectangle) RGBA64

  // add returns r translated by p.
  pub fn (s Rectangle) add(p Point) Rectangle

  // at returns opaque white for points inside r and transparent otherwise.
  pub fn (s Rectangle) at(x int, y int) color.Color

  // bounds returns r.
  pub fn (s Rectangle) bounds() Rectangle

  // canon returns r with min and max swapped if needed.
  pub fn (s Rectangle) canon() Rectangle

  // color_model returns the color model for rectangles.
  pub fn (s Rectangle) color_model() color.Model

  // dx returns r's width.
  pub fn (s Rectangle) dx() int

  // dy returns r's height.
  pub fn (s Rectangle) dy() int

  // empty reports whether r contains no points.
  pub fn (s Rectangle) empty() bool

  // eq reports whether r and s contain the same set of points.
  pub fn (s Rectangle) eq(s Rectangle) bool

  // inset returns r inset by n. A negative n expands the rectangle.
  pub fn (s Rectangle) inset(n int) Rectangle

  // inside reports whether every point in r is inside s.
  pub fn (s Rectangle) inside(s Rectangle) bool

  // intersect returns the largest rectangle contained by r and s.
  pub fn (s Rectangle) intersect(s Rectangle) Rectangle

  // overlaps reports whether r and s have a non-empty intersection.
  pub fn (s Rectangle) overlaps(s Rectangle) bool

  // rgba64_at returns opaque white for points inside r and transparent otherwise.
  pub fn (s Rectangle) rgba64_at(x int, y int) color.RGBA64

  // size returns r's width and height as a Point.
  pub fn (s Rectangle) size() Point

  // str returns a string representation like `(3,4)-(6,5)`.
  pub fn (s Rectangle) str() string

  // sub returns r translated by -p.
  pub fn (s Rectangle) sub(p Point) Rectangle

  // union returns the smallest rectangle containing r and s.
  pub fn (s Rectangle) union(s Rectangle) Rectangle

  // at returns the uniform image color.
  pub fn (s Uniform) at(x int, y int) color.Color

  // bounds returns a large rectangle for the infinite uniform image.
  pub fn (s Uniform) bounds() Rectangle

  // color_model returns a model that converts every color to u.c.
  pub fn (s Uniform) color_model() color.Model

  // convert converts any color to the uniform color.
  pub fn (s Uniform) convert(c color.Color) color.Color

  // opaque reports whether the uniform image is fully opaque.
  pub fn (s Uniform) opaque() bool

  // rgba returns the uniform color as alpha-premultiplied 16-bit channels.
  pub fn (s Uniform) rgba() (u32, u32, u32, u32)

  // rgba64_at returns the uniform image color as RGBA64.
  pub fn (s Uniform) rgba64_at(x int, y int) color.RGBA64

  // at returns the pixel at x, y as a color.
  pub fn (s YCbCr) at(x int, y int) color.Color

  // bounds returns the image bounds.
  pub fn (s YCbCr) bounds() Rectangle

  // c_offset returns the first Cb or Cr index for x, y.
  pub fn (s YCbCr) c_offset(x int, y int) int

  // color_model returns the YCbCr color model.
  pub fn (s YCbCr) color_model() color.Model

  // opaque reports whether every pixel is fully opaque.
  pub fn (s YCbCr) opaque() bool

  // rgba64_at returns the pixel at x, y as RGBA64.
  pub fn (s YCbCr) rgba64_at(x int, y int) color.RGBA64

  // sub_image returns the portion of p visible through r, sharing its pixel storage.
  pub fn (s YCbCr) sub_image(r Rectangle) YCbCr

  // y_offset returns the first Y index for x, y.
  pub fn (s YCbCr) y_offset(x int, y int) int

  // ycbcr_at returns the pixel at x, y as YCbCr.
  pub fn (s YCbCr) ycbcr_at(x int, y int) color.YCbCr

  // str returns the Go-compatible name of the subsample ratio.
  pub fn (s YCbCrSubsampleRatio) str() string

  // decode decodes an image from a registered format.
  pub fn decode(reader io.Reader) !(Image, string)

  // decode_config decodes the color model and dimensions of a registered format.
  pub fn decode_config(reader io.Reader) !(Config, string)

  // new_alpha returns a new Alpha image with bounds r.
  pub fn new_alpha(r Rectangle) Alpha

  // new_alpha16 returns a new Alpha16 image with bounds r.
  pub fn new_alpha16(r Rectangle) Alpha16

  // new_cmyk returns a new CMYK image with bounds r.
  pub fn new_cmyk(r Rectangle) CMYK

  // new_gray returns a new Gray image with bounds r.
  pub fn new_gray(r Rectangle) Gray

  // new_gray16 returns a new Gray16 image with bounds r.
  pub fn new_gray16(r Rectangle) Gray16

  // new_nrgba returns a new NRGBA image with bounds r.
  pub fn new_nrgba(r Rectangle) NRGBA

  // new_nrgba64 returns a new NRGBA64 image with bounds r.
  pub fn new_nrgba64(r Rectangle) NRGBA64

  // new_nycbcra returns a new NYCbCrA image with bounds r and subsample_ratio.
  pub fn new_nycbcra(r Rectangle, subsample_ratio YCbCrSubsampleRatio) NYCbCrA

  // new_paletted returns a new Paletted image with bounds r and palette p.
  pub fn new_paletted(r Rectangle, p color.Palette) Paletted

  // new_rgba returns a new RGBA image with bounds r.
  pub fn new_rgba(r Rectangle) RGBA

  // new_rgba64 returns a new RGBA64 image with bounds r.
  pub fn new_rgba64(r Rectangle) RGBA64

  // new_uniform returns a new Uniform image of c.
  pub fn new_uniform(c color.Color) Uniform

  // new_ycbcr returns a new YCbCr image with bounds r and subsample_ratio.
  pub fn new_ycbcr(r Rectangle, subsample_ratio YCbCrSubsampleRatio) YCbCr

  // pt returns a Point from x and y.
  pub fn pt(x int, y int) Point

  // rect returns a well-formed rectangle with the given coordinates.
  pub fn rect(x0 int, y0 int, x1 int, y1 int) Rectangle

  // register_format registers an image format for use by decode and decode_config.
  pub fn register_format(name string, magic string, decode DecodeFn, decode_config DecodeConfigFn)

  // Image is a finite rectangular grid of color values.
  pub interface Image

  // PalettedImage is an image whose pixels are palette indices.
  pub interface PalettedImage

  // PeekReader is an io.Reader that can also peek ahead without consuming bytes.
  pub interface PeekReader

  // RGBA64Image is an image that can return pixels as RGBA64 directly.
  pub interface RGBA64Image

  // Alpha is an in-memory image of alpha samples.
  pub struct Alpha {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `alpha_at()` and `set()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `alpha_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // Alpha16 is an in-memory image of big-endian 16-bit alpha samples.
  pub struct Alpha16 {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `alpha16_at()` and `set_rgba64()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `alpha16_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // CMYK is an in-memory image with C, M, Y, K byte order.
  pub struct CMYK {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `cmyk_at()` and `set_cmyk()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `cmyk_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // Config holds an image's color model and dimensions.
  pub struct Config {
  pub:
    // Set color model when constructing `Config`. Returned by `image.decode_config()`.
    color_model color.Model
    // Set height when constructing `Config`. Example initializer: `height: 1`.
    height int
    // Set width when constructing `Config`. Example initializer: `width: 1`.
    width int
  }

  // Gray is an in-memory image of 8-bit grayscale samples.
  pub struct Gray {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `gray_at()` and `set()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `gray_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // Gray16 is an in-memory image of big-endian 16-bit grayscale samples.
  pub struct Gray16 {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `gray16_at()` and `set_rgba64()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `gray16_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // NRGBA is an in-memory image with non-alpha-premultiplied R, G, B, A bytes.
  pub struct NRGBA {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `nrgba_at()` and `set_nrgba()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `nrgba_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // NRGBA64 is an in-memory image with non-premultiplied big-endian 16-bit channels.
  pub struct NRGBA64 {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `nrgba64_at()` and `set_nrgba64()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `nrgba64_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // NYCbCrA is an in-memory image of non-alpha-premultiplied Y'CbCr with alpha.
  pub struct NYCbCrA {
  pub:
    // A of `NYCbCrA`. Used by `nycbcra_at()` and `sub_image()`.
    a []u8
    // A stride of `NYCbCrA`. Used by `a_offset()` and `sub_image()`.
    a_stride int
    // Ycbcr of `NYCbCrA`. Used by `bounds()` and `nycbcra_at()`.
    ycbcr YCbCr
  }

  // Paletted is an in-memory image of palette indices.
  pub struct Paletted {
  pub:
    // Palette of `Paletted`. Used by `color_model()` and `at()`.
    palette color.Palette
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `at()` and `set()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // Point is an x, y coordinate pair. Axes increase right and down.
  pub struct Point {
  pub:
    // X of `Point`. Used by `str()` and `add()`.
    x int
    // Y of `Point`. Used by `str()` and `add()`.
    y int
  }

  // RGBA is an in-memory image with pixels in R, G, B, A byte order.
  pub struct RGBA {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `rgba64_at()` and `rgba_at()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `rgba64_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // RGBA64 is an in-memory image with big-endian 16-bit RGBA channels.
  pub struct RGBA64 {
  pub:
    // Pixel storage in the image’s native channel layout. Use the image bounds and row stride when locating a pixel. Used by `rgba64_at()` and `set_rgba64()`.
    pix []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `rgba64_at()`.
    rect Rectangle
    // Byte distance between the start of two adjacent image rows. A subimage can have a larger stride than its visible width. Used by `pix_offset()` and `sub_image()`.
    stride int
  }

  // Rectangle contains points where min.x <= x < max.x and min.y <= y < max.y.
  pub struct Rectangle {
  pub:
    // Maximum of `Rectangle`. Used by `in_rect()` and `str()`.
    max Point
    // Minimum of `Rectangle`. Used by `in_rect()` and `mod()`.
    min Point
  }

  // Uniform is an infinite image of a single color.
  pub struct Uniform {
  pub:
    // C of `Uniform`. Used by `rgba()` and `color_model()`.
    c color.Color
  }

  // YCbCr is an in-memory image of Y'CbCr colors.
  pub struct YCbCr {
  pub:
    // C stride of `YCbCr`. Used by `c_offset()` and `sub_image()`.
    c_stride int
    // Cb of `YCbCr`. Used by `ycbcr_at()` and `sub_image()`.
    cb []u8
    // Cr of `YCbCr`. Used by `ycbcr_at()` and `sub_image()`.
    cr []u8
    // Rectangle covered by the stored pixels. Its minimum coordinates need not be zero for a subimage. Used by `bounds()` and `ycbcr_at()`.
    rect Rectangle
    // Subsample ratio of `YCbCr`. Example initializer: `subsample_ratio: p.ycbcr.subsample_ratio`. Used by `c_offset()` and `sub_image()`.
    subsample_ratio YCbCrSubsampleRatio
    // Y of `YCbCr`. Used by `ycbcr_at()` and `sub_image()`.
    y []u8
    // Y stride of `YCbCr`. Used by `y_offset()` and `sub_image()`.
    y_stride int
  }

  // DecodeConfigFn decodes an image configuration from a registered format.
  pub type DecodeConfigFn

  // DecodeFn decodes an image from a registered format.
  pub type DecodeFn
