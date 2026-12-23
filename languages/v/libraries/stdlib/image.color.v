// Use `import image.color` for color support. The module provides `ModelKind`, `cmyk_to_rgb`, `constant_model` and `rgb_to_cmyk`.
module color
  // Alpha16 model in `image.color`, defined as `Model(ModelKind.alpha16)`.
  pub const alpha16_model
  // Alpha model in `image.color`, defined as `Model(ModelKind.alpha)`.
  pub const alpha_model
  // Black constant used by `image.color`. Refer to the named constant so the value follows the selected target.
  pub const black
  // Cmyk model in `image.color`, defined as `Model(ModelKind.cmyk)`.
  pub const cmyk_model
  // Gray16 model in `image.color`, defined as `Model(ModelKind.gray16)`.
  pub const gray16_model
  // Gray model in `image.color`, defined as `Model(ModelKind.gray)`.
  pub const gray_model
  // Nrgba64 model in `image.color`, defined as `Model(ModelKind.nrgba64)`.
  pub const nrgba64_model
  // Nrgba model in `image.color`, defined as `Model(ModelKind.nrgba)`.
  pub const nrgba_model
  // Nycbcra model in `image.color`, defined as `Model(ModelKind.nycbcra)`.
  pub const nycbcra_model
  // Opaque constant used by `image.color`. Refer to the named constant so the value follows the selected target.
  pub const opaque
  // Rgba64 model in `image.color`, defined as `Model(ModelKind.rgba64)`.
  pub const rgba64_model
  // RGBA model in `image.color`, defined as `Model(ModelKind.rgba)`.
  pub const rgba_model
  // Transparent constant used by `image.color`. Refer to the named constant so the value follows the selected target.
  pub const transparent
  // White constant used by `image.color`. Refer to the named constant so the value follows the selected target.
  pub const white
  // Ycbcr model in `image.color`, defined as `Model(ModelKind.ycbcr)`.
  pub const ycbcr_model

  // ModelKind identifies one of the standard color conversion models.
  pub enum ModelKind

  // rgba returns the alpha channel copied into each alpha-premultiplied channel.
  pub fn (s Alpha) rgba() (u32, u32, u32, u32)

  // rgba returns the alpha channel copied into each alpha-premultiplied channel.
  pub fn (s Alpha16) rgba() (u32, u32, u32, u32)

  // rgba converts c to alpha-premultiplied 16-bit RGBA channels.
  pub fn (s CMYK) rgba() (u32, u32, u32, u32)

  // rgba returns the alpha-premultiplied red, green, blue, and alpha channels as
  // 16-bit values stored in u32s.
  pub fn (s Color) rgba() (u32, u32, u32, u32)

  // convert converts c into the receiver's constant color.
  pub fn (s ConstantModel) convert(c Color) Color

  // rgba returns the grayscale channel as opaque red, green, and blue channels.
  pub fn (s Gray) rgba() (u32, u32, u32, u32)

  // rgba returns the grayscale channel as opaque red, green, and blue channels.
  pub fn (s Gray16) rgba() (u32, u32, u32, u32)

  // convert converts c into the receiver's color model.
  pub fn (s Model) convert(c Color) !Color

  // convert converts c into the receiver's standard color model.
  pub fn (s ModelKind) convert(c Color) Color

  // rgba returns the alpha-premultiplied red, green, blue, and alpha channels as
  // 16-bit values stored in u32s.
  pub fn (s NRGBA) rgba() (u32, u32, u32, u32)

  // rgba returns the alpha-premultiplied red, green, blue, and alpha channels as
  // 16-bit values stored in u32s.
  pub fn (s NRGBA64) rgba() (u32, u32, u32, u32)

  // rgba converts c to alpha-premultiplied 16-bit RGBA channels.
  pub fn (s NYCbCrA) rgba() (u32, u32, u32, u32)

  // convert returns the palette color closest to c.
  pub fn (s Palette) convert(c Color) !Color

  // index returns the index of the palette color closest to c in RGBA space.
  pub fn (s Palette) index(c Color) int

  // rgba returns the alpha-premultiplied red, green, blue, and alpha channels as
  // 16-bit values stored in u32s.
  pub fn (s RGBA) rgba() (u32, u32, u32, u32)

  // rgba returns the alpha-premultiplied red, green, blue, and alpha channels as
  // 16-bit values stored in u32s.
  pub fn (s RGBA64) rgba() (u32, u32, u32, u32)

  // rgba converts c to alpha-premultiplied 16-bit RGBA channels.
  pub fn (s YCbCr) rgba() (u32, u32, u32, u32)

  // cmyk_to_rgb converts a CMYK quadruple to an RGB triple.
  pub fn cmyk_to_rgb(c u8, m u8, y u8, k u8) (u8, u8, u8)

  // constant_model returns a model that converts every input color to c.
  pub fn constant_model(c Color) Model

  // rgb_to_cmyk converts an RGB triple to a CMYK quadruple.
  pub fn rgb_to_cmyk(r u8, g u8, b u8) (u8, u8, u8, u8)

  // rgb_to_ycbcr converts an RGB triple to a JFIF Y'CbCr triple.
  pub fn rgb_to_ycbcr(r u8, g u8, b u8) (u8, u8, u8)

  // to_alpha converts c to Alpha.
  pub fn to_alpha(c Color) Alpha

  // to_alpha16 converts c to Alpha16.
  pub fn to_alpha16(c Color) Alpha16

  // to_cmyk converts c to CMYK.
  pub fn to_cmyk(c Color) CMYK

  // to_gray converts c to Gray.
  pub fn to_gray(c Color) Gray

  // to_gray16 converts c to Gray16.
  pub fn to_gray16(c Color) Gray16

  // to_nrgba converts c to NRGBA.
  pub fn to_nrgba(c Color) NRGBA

  // to_nrgba64 converts c to NRGBA64.
  pub fn to_nrgba64(c Color) NRGBA64

  // to_nycbcra converts c to NYCbCrA.
  pub fn to_nycbcra(c Color) NYCbCrA

  // to_rgba converts c to RGBA.
  pub fn to_rgba(c Color) RGBA

  // to_rgba64 converts c to RGBA64.
  pub fn to_rgba64(c Color) RGBA64

  // to_ycbcr converts c to YCbCr.
  pub fn to_ycbcr(c Color) YCbCr

  // ycbcr_to_rgb converts a JFIF Y'CbCr triple to an RGB triple.
  pub fn ycbcr_to_rgb(y u8, cb u8, cr u8) (u8, u8, u8)

  // Alpha represents an 8-bit alpha color.
  pub struct Alpha {
  pub:
    // Alpha channel. Zero represents a transparent pixel. Used by `rgba()`.
    a u8
  }

  // Alpha16 represents a 16-bit alpha color.
  pub struct Alpha16 {
  pub:
    // Alpha channel. Zero represents a transparent pixel. Used by `rgba()`.
    a u16
  }

  // CMYK represents an opaque CMYK color.
  pub struct CMYK {
  pub:
    // C of `CMYK`. Used by `rgba()`.
    c u8
    // K of `CMYK`. Used by `rgba()`.
    k u8
    // M of `CMYK`. Used by `rgba()`.
    m u8
    // Y of `CMYK`. Used by `rgba()`.
    y u8
  }

  // ConstantModel converts every input color to c.
  pub struct ConstantModel {
  pub:
    // C of `ConstantModel`. Used by `convert()`.
    c Color
  }

  // Gray represents an 8-bit grayscale color.
  pub struct Gray {
  pub:
    // Y of `Gray`. Used by `rgba()`.
    y u8
  }

  // Gray16 represents a 16-bit grayscale color.
  pub struct Gray16 {
  pub:
    // Y of `Gray16`. Used by `rgba()`.
    y u16
  }

  // NRGBA represents a non-alpha-premultiplied 32-bit color.
  pub struct NRGBA {
  pub:
    // Alpha channel. Zero represents a transparent pixel. Used by `rgba()`.
    a u8
    // Blue component of the stored pixel. Used by `rgba()`.
    b u8
    // Green component of the stored pixel. Used by `rgba()`.
    g u8
    // Red component of the stored pixel. Used by `rgba()`.
    r u8
  }

  // NRGBA64 represents a non-alpha-premultiplied 64-bit color.
  pub struct NRGBA64 {
  pub:
    // Alpha channel. Zero represents a transparent pixel. Used by `rgba()`.
    a u16
    // Blue component of the stored pixel. Used by `rgba()`.
    b u16
    // Green component of the stored pixel. Used by `rgba()`.
    g u16
    // Red component of the stored pixel. Used by `rgba()`.
    r u16
  }

  // NYCbCrA represents a non-alpha-premultiplied JFIF Y'CbCr-with-alpha color.
  pub struct NYCbCrA {
  pub:
    // Alpha channel. Zero represents a transparent pixel. Used by `rgba()`.
    a u8
    // Ycbcr of `NYCbCrA`. Used by `rgba()`.
    ycbcr YCbCr
  }

  // Palette is an ordered list of colors.
  pub struct Palette {
  pub:
    // Colors of `Palette`. Used by `convert()` and `index()`.
    colors []Color
  }

  // RGBA represents a 32-bit alpha-premultiplied color.
  pub struct RGBA {
  pub:
    // Alpha channel. Zero represents a transparent pixel. Used by `rgba()`.
    a u8
    // Blue component of the stored pixel. Used by `rgba()`.
    b u8
    // Green component of the stored pixel. Used by `rgba()`.
    g u8
    // Red component of the stored pixel. Used by `rgba()`.
    r u8
  }

  // RGBA64 represents a 64-bit alpha-premultiplied color.
  pub struct RGBA64 {
  pub:
    // Alpha channel. Zero represents a transparent pixel. Used by `rgba()`.
    a u16
    // Blue component of the stored pixel. Used by `rgba()`.
    b u16
    // Green component of the stored pixel. Used by `rgba()`.
    g u16
    // Red component of the stored pixel. Used by `rgba()`.
    r u16
  }

  // YCbCr represents an opaque JFIF Y'CbCr color.
  pub struct YCbCr {
  pub:
    // Cb of `YCbCr`. Used by `rgba()`.
    cb u8
    // Cr of `YCbCr`. Used by `rgba()`.
    cr u8
    // Y of `YCbCr`. Used by `rgba()`.
    y u8
  }

  // Color is the set of color types provided by this module.
  pub type Color

  // Model converts colors into a color model.
  pub type Model
