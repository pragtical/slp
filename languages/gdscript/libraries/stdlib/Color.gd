## A color represented in RGBA format.
class Color:

  ## Returns a new color resulting from overlaying this color over the given color. In a painting program, you can imagine it as the `over` color painted over this color (including alpha).
  func blend(over: Color) -> Color: pass

  ## Returns a new color with all components clamped between the components of `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clamp(min: Color = Color(0, 0, 0, 0), max: Color = Color(1, 1, 1, 1)) -> Color: pass

  ## Returns a new color resulting from making this color darker by the specified `amount` (ratio from 0.0 to 1.0). See also `lightened`.
  func darkened(amount: float) -> Color: pass

  ## Constructs a color from an [url=https://en.wikipedia.org/wiki/HSL_and_HSV]HSV profile[/url]. The hue (`h`), saturation (`s`), and value (`v`) are typically between 0.0 and 1.0.
  static func from_hsv(h: float, s: float, v: float, alpha: float = 1.0) -> Color: pass

  ## Constructs a color from an [url=https://bottosson.github.io/posts/colorpicker/]OK HSL profile[/url]. The hue (`h`), saturation (`s`), and lightness (`l`) are typically between 0.0 and 1.0.
  static func from_ok_hsl(h: float, s: float, l: float, alpha: float = 1.0) -> Color: pass

  ## Returns a `Color` constructed from red (`r8`), green (`g8`), blue (`b8`), and optionally alpha (`a8`) integer channels, each divided by `255.0` for their final value.
  static func from_rgba8(r8: int, g8: int, b8: int, a8: int = 255) -> Color: pass

  ## Decodes a `Color` from an RGBE9995 format integer. See `Image.FORMAT_RGBE9995`.
  static func from_rgbe9995(rgbe: int) -> Color: pass

  ## Creates a `Color` from the given string, which can be either an HTML color code or a named color (case-insensitive). Returns `default` if the color cannot be inferred from the string.
  static func from_string(str: String, default: Color) -> Color: pass

  ## Returns the light intensity of the color, as a value between 0.0 and 1.0 (inclusive). This is useful when determining light or dark color. Colors with a luminance smaller than 0.5 can be generally considered dark.
  func get_luminance() -> float: pass

  ## Returns the `Color` associated with the provided `hex` integer in 32-bit RGBA format (8 bits per channel). This method is the inverse of `to_rgba32`.
  static func hex(hex: int) -> Color: pass

  ## Returns the `Color` associated with the provided `hex` integer in 64-bit RGBA format (16 bits per channel). This method is the inverse of `to_rgba64`.
  static func hex64(hex: int) -> Color: pass

  ## Returns a new color from `rgba`, an HTML hexadecimal color string. `rgba` is not case-sensitive, and may be prefixed by a hash sign (`#`).
  static func html(rgba: String) -> Color: pass

  ## Returns `true` if `color` is a valid HTML hexadecimal color string. The string must be a hexadecimal value (case-insensitive) of either 3, 4, 6 or 8 digits, and may be prefixed by a hash sign (`#`). This method is identical to `String.is_valid_html_color`.
  static func html_is_valid(color: String) -> bool: pass

  ## Returns the color with its `r`, `g`, and `b` components inverted (`(1 - r, 1 - g, 1 - b, a)`).
  func inverted() -> Color: pass

  ## Returns `true` if this color and `to` are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
  func is_equal_approx(to: Color) -> bool: pass

  ## Returns the linear interpolation between this color's components and `to`'s components. The interpolation factor `weight` should be between 0.0 and 1.0 (inclusive). See also [method @GlobalScope.lerp].
  func lerp(to: Color, weight: float) -> Color: pass

  ## Returns a new color resulting from making this color lighter by the specified `amount`, which should be a ratio from 0.0 to 1.0. See also `darkened`.
  func lightened(amount: float) -> Color: pass

  ## Returns a copy of the color that is encoded using the [url=https://en.wikipedia.org/wiki/SRGB]nonlinear sRGB transfer function[/url]. This method requires the original color to use linear encoding. See also `srgb_to_linear` which performs the opposite operation.
  func linear_to_srgb() -> Color: pass

  ## Returns a copy of the color that uses linear encoding. This method requires the original color to be encoded using the [url=https://en.wikipedia.org/wiki/SRGB]nonlinear sRGB transfer function[/url]. See also `linear_to_srgb` which performs the opposite operation.
  func srgb_to_linear() -> Color: pass

  ## Returns the color converted to a 32-bit integer in ABGR format (each component is 8 bits). ABGR is the reversed version of the default RGBA format.
  func to_abgr32() -> int: pass

  ## Returns the color converted to a 64-bit integer in ABGR format (each component is 16 bits). ABGR is the reversed version of the default RGBA format.
  func to_abgr64() -> int: pass

  ## Returns the color converted to a 32-bit integer in ARGB format (each component is 8 bits). ARGB is more compatible with DirectX.
  func to_argb32() -> int: pass

  ## Returns the color converted to a 64-bit integer in ARGB format (each component is 16 bits). ARGB is more compatible with DirectX.
  func to_argb64() -> int: pass

  ## Returns the color converted to an HTML hexadecimal color `String` in RGBA format, without the hash (`#`) prefix.
  func to_html(with_alpha: bool = true) -> String: pass

  ## Returns the color converted to a 32-bit integer in RGBA format (each component is 8 bits). RGBA is Godot's default format. This method is the inverse of `hex`.
  func to_rgba32() -> int: pass

  ## Returns the color converted to a 64-bit integer in RGBA format (each component is 16 bits). RGBA is Godot's default format. This method is the inverse of `hex64`.
  func to_rgba64() -> int: pass

  ## The color's alpha component, typically on the range of 0 to 1. A value of 0 means that the color is fully transparent. A value of 1 means that the color is fully opaque.
  var a: float

  ## Wrapper for `a` that uses the range 0 to 255, instead of 0 to 1.
  var a8: int

  ## The color's blue component, typically on the range of 0 to 1.
  var b: float

  ## Wrapper for `b` that uses the range 0 to 255, instead of 0 to 1.
  var b8: int

  ## The color's green component, typically on the range of 0 to 1.
  var g: float

  ## Wrapper for `g` that uses the range 0 to 255, instead of 0 to 1.
  var g8: int

  ## The HSV hue of this color, on the range 0 to 1.
  var h: float

  ## The OKHSL hue of this color, on the range 0 to 1.
  var ok_hsl_h: float

  ## The OKHSL lightness of this color, on the range 0 to 1.
  var ok_hsl_l: float

  ## The OKHSL saturation of this color, on the range 0 to 1.
  var ok_hsl_s: float

  ## The color's red component, typically on the range of 0 to 1.
  var r: float

  ## Wrapper for `r` that uses the range 0 to 255, instead of 0 to 1.
  var r8: int

  ## The HSV saturation of this color, on the range 0 to 1.
  var s: float

  ## The HSV value (brightness) of this color, on the range 0 to 1.
  var v: float

  ## Alice blue color.
  const ALICE_BLUE = Color(0.9411765, 0.972549, 1, 1)

  ## Antique white color.
  const ANTIQUE_WHITE = Color(0.98039216, 0.92156863, 0.84313726, 1)

  ## Aqua color.
  const AQUA = Color(0, 1, 1, 1)

  ## Aquamarine color.
  const AQUAMARINE = Color(0.49803922, 1, 0.83137256, 1)

  ## Azure color.
  const AZURE = Color(0.9411765, 1, 1, 1)

  ## Beige color.
  const BEIGE = Color(0.9607843, 0.9607843, 0.8627451, 1)

  ## Bisque color.
  const BISQUE = Color(1, 0.89411765, 0.76862746, 1)

  ## Black color. In GDScript, this is the default value of any color.
  const BLACK = Color(0, 0, 0, 1)

  ## Blanched almond color.
  const BLANCHED_ALMOND = Color(1, 0.92156863, 0.8039216, 1)

  ## Blue color.
  const BLUE = Color(0, 0, 1, 1)

  ## Blue violet color.
  const BLUE_VIOLET = Color(0.5411765, 0.16862746, 0.8862745, 1)

  ## Brown color.
  const BROWN = Color(0.64705884, 0.16470589, 0.16470589, 1)

  ## Burlywood color.
  const BURLYWOOD = Color(0.87058824, 0.72156864, 0.5294118, 1)

  ## Cadet blue color.
  const CADET_BLUE = Color(0.37254903, 0.61960787, 0.627451, 1)

  ## Chartreuse color.
  const CHARTREUSE = Color(0.49803922, 1, 0, 1)

  ## Chocolate color.
  const CHOCOLATE = Color(0.8235294, 0.4117647, 0.11764706, 1)

  ## Coral color.
  const CORAL = Color(1, 0.49803922, 0.3137255, 1)

  ## Cornflower blue color.
  const CORNFLOWER_BLUE = Color(0.39215687, 0.58431375, 0.92941177, 1)

  ## Cornsilk color.
  const CORNSILK = Color(1, 0.972549, 0.8627451, 1)

  ## Crimson color.
  const CRIMSON = Color(0.8627451, 0.078431375, 0.23529412, 1)

  ## Cyan color.
  const CYAN = Color(0, 1, 1, 1)

  ## Dark blue color.
  const DARK_BLUE = Color(0, 0, 0.54509807, 1)

  ## Dark cyan color.
  const DARK_CYAN = Color(0, 0.54509807, 0.54509807, 1)

  ## Dark goldenrod color.
  const DARK_GOLDENROD = Color(0.72156864, 0.5254902, 0.043137256, 1)

  ## Dark gray color.
  const DARK_GRAY = Color(0.6627451, 0.6627451, 0.6627451, 1)

  ## Dark green color.
  const DARK_GREEN = Color(0, 0.39215687, 0, 1)

  ## Dark khaki color.
  const DARK_KHAKI = Color(0.7411765, 0.7176471, 0.41960785, 1)

  ## Dark magenta color.
  const DARK_MAGENTA = Color(0.54509807, 0, 0.54509807, 1)

  ## Dark olive green color.
  const DARK_OLIVE_GREEN = Color(0.33333334, 0.41960785, 0.18431373, 1)

  ## Dark orange color.
  const DARK_ORANGE = Color(1, 0.54901963, 0, 1)

  ## Dark orchid color.
  const DARK_ORCHID = Color(0.6, 0.19607843, 0.8, 1)

  ## Dark red color.
  const DARK_RED = Color(0.54509807, 0, 0, 1)

  ## Dark salmon color.
  const DARK_SALMON = Color(0.9137255, 0.5882353, 0.47843137, 1)

  ## Dark sea green color.
  const DARK_SEA_GREEN = Color(0.56078434, 0.7372549, 0.56078434, 1)

  ## Dark slate blue color.
  const DARK_SLATE_BLUE = Color(0.28235295, 0.23921569, 0.54509807, 1)

  ## Dark slate gray color.
  const DARK_SLATE_GRAY = Color(0.18431373, 0.30980393, 0.30980393, 1)

  ## Dark turquoise color.
  const DARK_TURQUOISE = Color(0, 0.80784315, 0.81960785, 1)

  ## Dark violet color.
  const DARK_VIOLET = Color(0.5803922, 0, 0.827451, 1)

  ## Deep pink color.
  const DEEP_PINK = Color(1, 0.078431375, 0.5764706, 1)

  ## Deep sky blue color.
  const DEEP_SKY_BLUE = Color(0, 0.7490196, 1, 1)

  ## Dim gray color.
  const DIM_GRAY = Color(0.4117647, 0.4117647, 0.4117647, 1)

  ## Dodger blue color.
  const DODGER_BLUE = Color(0.11764706, 0.5647059, 1, 1)

  ## Firebrick color.
  const FIREBRICK = Color(0.69803923, 0.13333334, 0.13333334, 1)

  ## Floral white color.
  const FLORAL_WHITE = Color(1, 0.98039216, 0.9411765, 1)

  ## Forest green color.
  const FOREST_GREEN = Color(0.13333334, 0.54509807, 0.13333334, 1)

  ## Fuchsia color.
  const FUCHSIA = Color(1, 0, 1, 1)

  ## Gainsboro color.
  const GAINSBORO = Color(0.8627451, 0.8627451, 0.8627451, 1)

  ## Ghost white color.
  const GHOST_WHITE = Color(0.972549, 0.972549, 1, 1)

  ## Gold color.
  const GOLD = Color(1, 0.84313726, 0, 1)

  ## Goldenrod color.
  const GOLDENROD = Color(0.85490197, 0.64705884, 0.1254902, 1)

  ## Gray color.
  const GRAY = Color(0.74509805, 0.74509805, 0.74509805, 1)

  ## Green color.
  const GREEN = Color(0, 1, 0, 1)

  ## Green yellow color.
  const GREEN_YELLOW = Color(0.6784314, 1, 0.18431373, 1)

  ## Honeydew color.
  const HONEYDEW = Color(0.9411765, 1, 0.9411765, 1)

  ## Hot pink color.
  const HOT_PINK = Color(1, 0.4117647, 0.7058824, 1)

  ## Indian red color.
  const INDIAN_RED = Color(0.8039216, 0.36078432, 0.36078432, 1)

  ## Indigo color.
  const INDIGO = Color(0.29411766, 0, 0.50980395, 1)

  ## Ivory color.
  const IVORY = Color(1, 1, 0.9411765, 1)

  ## Khaki color.
  const KHAKI = Color(0.9411765, 0.9019608, 0.54901963, 1)

  ## Lavender color.
  const LAVENDER = Color(0.9019608, 0.9019608, 0.98039216, 1)

  ## Lavender blush color.
  const LAVENDER_BLUSH = Color(1, 0.9411765, 0.9607843, 1)

  ## Lawn green color.
  const LAWN_GREEN = Color(0.4862745, 0.9882353, 0, 1)

  ## Lemon chiffon color.
  const LEMON_CHIFFON = Color(1, 0.98039216, 0.8039216, 1)

  ## Light blue color.
  const LIGHT_BLUE = Color(0.6784314, 0.84705883, 0.9019608, 1)

  ## Light coral color.
  const LIGHT_CORAL = Color(0.9411765, 0.5019608, 0.5019608, 1)

  ## Light cyan color.
  const LIGHT_CYAN = Color(0.8784314, 1, 1, 1)

  ## Light goldenrod color.
  const LIGHT_GOLDENROD = Color(0.98039216, 0.98039216, 0.8235294, 1)

  ## Light gray color.
  const LIGHT_GRAY = Color(0.827451, 0.827451, 0.827451, 1)

  ## Light green color.
  const LIGHT_GREEN = Color(0.5647059, 0.93333334, 0.5647059, 1)

  ## Light pink color.
  const LIGHT_PINK = Color(1, 0.7137255, 0.75686276, 1)

  ## Light salmon color.
  const LIGHT_SALMON = Color(1, 0.627451, 0.47843137, 1)

  ## Light sea green color.
  const LIGHT_SEA_GREEN = Color(0.1254902, 0.69803923, 0.6666667, 1)

  ## Light sky blue color.
  const LIGHT_SKY_BLUE = Color(0.5294118, 0.80784315, 0.98039216, 1)

  ## Light slate gray color.
  const LIGHT_SLATE_GRAY = Color(0.46666667, 0.53333336, 0.6, 1)

  ## Light steel blue color.
  const LIGHT_STEEL_BLUE = Color(0.6901961, 0.76862746, 0.87058824, 1)

  ## Light yellow color.
  const LIGHT_YELLOW = Color(1, 1, 0.8784314, 1)

  ## Lime color.
  const LIME = Color(0, 1, 0, 1)

  ## Lime green color.
  const LIME_GREEN = Color(0.19607843, 0.8039216, 0.19607843, 1)

  ## Linen color.
  const LINEN = Color(0.98039216, 0.9411765, 0.9019608, 1)

  ## Magenta color.
  const MAGENTA = Color(1, 0, 1, 1)

  ## Maroon color.
  const MAROON = Color(0.6901961, 0.1882353, 0.3764706, 1)

  ## Medium aquamarine color.
  const MEDIUM_AQUAMARINE = Color(0.4, 0.8039216, 0.6666667, 1)

  ## Medium blue color.
  const MEDIUM_BLUE = Color(0, 0, 0.8039216, 1)

  ## Medium orchid color.
  const MEDIUM_ORCHID = Color(0.7294118, 0.33333334, 0.827451, 1)

  ## Medium purple color.
  const MEDIUM_PURPLE = Color(0.5764706, 0.4392157, 0.85882354, 1)

  ## Medium sea green color.
  const MEDIUM_SEA_GREEN = Color(0.23529412, 0.7019608, 0.44313726, 1)

  ## Medium slate blue color.
  const MEDIUM_SLATE_BLUE = Color(0.48235294, 0.40784314, 0.93333334, 1)

  ## Medium spring green color.
  const MEDIUM_SPRING_GREEN = Color(0, 0.98039216, 0.6039216, 1)

  ## Medium turquoise color.
  const MEDIUM_TURQUOISE = Color(0.28235295, 0.81960785, 0.8, 1)

  ## Medium violet red color.
  const MEDIUM_VIOLET_RED = Color(0.78039217, 0.08235294, 0.52156866, 1)

  ## Midnight blue color.
  const MIDNIGHT_BLUE = Color(0.09803922, 0.09803922, 0.4392157, 1)

  ## Mint cream color.
  const MINT_CREAM = Color(0.9607843, 1, 0.98039216, 1)

  ## Misty rose color.
  const MISTY_ROSE = Color(1, 0.89411765, 0.88235295, 1)

  ## Moccasin color.
  const MOCCASIN = Color(1, 0.89411765, 0.70980394, 1)

  ## Navajo white color.
  const NAVAJO_WHITE = Color(1, 0.87058824, 0.6784314, 1)

  ## Navy blue color.
  const NAVY_BLUE = Color(0, 0, 0.5019608, 1)

  ## Old lace color.
  const OLD_LACE = Color(0.99215686, 0.9607843, 0.9019608, 1)

  ## Olive color.
  const OLIVE = Color(0.5019608, 0.5019608, 0, 1)

  ## Olive drab color.
  const OLIVE_DRAB = Color(0.41960785, 0.5568628, 0.13725491, 1)

  ## Orange color.
  const ORANGE = Color(1, 0.64705884, 0, 1)

  ## Orange red color.
  const ORANGE_RED = Color(1, 0.27058825, 0, 1)

  ## Orchid color.
  const ORCHID = Color(0.85490197, 0.4392157, 0.8392157, 1)

  ## Pale goldenrod color.
  const PALE_GOLDENROD = Color(0.93333334, 0.9098039, 0.6666667, 1)

  ## Pale green color.
  const PALE_GREEN = Color(0.59607846, 0.9843137, 0.59607846, 1)

  ## Pale turquoise color.
  const PALE_TURQUOISE = Color(0.6862745, 0.93333334, 0.93333334, 1)

  ## Pale violet red color.
  const PALE_VIOLET_RED = Color(0.85882354, 0.4392157, 0.5764706, 1)

  ## Papaya whip color.
  const PAPAYA_WHIP = Color(1, 0.9372549, 0.8352941, 1)

  ## Peach puff color.
  const PEACH_PUFF = Color(1, 0.85490197, 0.7254902, 1)

  ## Peru color.
  const PERU = Color(0.8039216, 0.52156866, 0.24705882, 1)

  ## Pink color.
  const PINK = Color(1, 0.7529412, 0.79607844, 1)

  ## Plum color.
  const PLUM = Color(0.8666667, 0.627451, 0.8666667, 1)

  ## Powder blue color.
  const POWDER_BLUE = Color(0.6901961, 0.8784314, 0.9019608, 1)

  ## Purple color.
  const PURPLE = Color(0.627451, 0.1254902, 0.9411765, 1)

  ## Rebecca purple color.
  const REBECCA_PURPLE = Color(0.4, 0.2, 0.6, 1)

  ## Red color.
  const RED = Color(1, 0, 0, 1)

  ## Rosy brown color.
  const ROSY_BROWN = Color(0.7372549, 0.56078434, 0.56078434, 1)

  ## Royal blue color.
  const ROYAL_BLUE = Color(0.25490198, 0.4117647, 0.88235295, 1)

  ## Saddle brown color.
  const SADDLE_BROWN = Color(0.54509807, 0.27058825, 0.07450981, 1)

  ## Salmon color.
  const SALMON = Color(0.98039216, 0.5019608, 0.44705883, 1)

  ## Sandy brown color.
  const SANDY_BROWN = Color(0.95686275, 0.6431373, 0.3764706, 1)

  ## Sea green color.
  const SEA_GREEN = Color(0.18039216, 0.54509807, 0.34117648, 1)

  ## Seashell color.
  const SEASHELL = Color(1, 0.9607843, 0.93333334, 1)

  ## Sienna color.
  const SIENNA = Color(0.627451, 0.32156864, 0.1764706, 1)

  ## Silver color.
  const SILVER = Color(0.7529412, 0.7529412, 0.7529412, 1)

  ## Sky blue color.
  const SKY_BLUE = Color(0.5294118, 0.80784315, 0.92156863, 1)

  ## Slate blue color.
  const SLATE_BLUE = Color(0.41568628, 0.3529412, 0.8039216, 1)

  ## Slate gray color.
  const SLATE_GRAY = Color(0.4392157, 0.5019608, 0.5647059, 1)

  ## Snow color.
  const SNOW = Color(1, 0.98039216, 0.98039216, 1)

  ## Spring green color.
  const SPRING_GREEN = Color(0, 1, 0.49803922, 1)

  ## Steel blue color.
  const STEEL_BLUE = Color(0.27450982, 0.50980395, 0.7058824, 1)

  ## Tan color.
  const TAN = Color(0.8235294, 0.7058824, 0.54901963, 1)

  ## Teal color.
  const TEAL = Color(0, 0.5019608, 0.5019608, 1)

  ## Thistle color.
  const THISTLE = Color(0.84705883, 0.7490196, 0.84705883, 1)

  ## Tomato color.
  const TOMATO = Color(1, 0.3882353, 0.2784314, 1)

  ## Transparent color (white with zero alpha).
  const TRANSPARENT = Color(1, 1, 1, 0)

  ## Turquoise color.
  const TURQUOISE = Color(0.2509804, 0.8784314, 0.8156863, 1)

  ## Violet color.
  const VIOLET = Color(0.93333334, 0.50980395, 0.93333334, 1)

  ## Web gray color.
  const WEB_GRAY = Color(0.5019608, 0.5019608, 0.5019608, 1)

  ## Web green color.
  const WEB_GREEN = Color(0, 0.5019608, 0, 1)

  ## Web maroon color.
  const WEB_MAROON = Color(0.5019608, 0, 0, 1)

  ## Web purple color.
  const WEB_PURPLE = Color(0.5019608, 0, 0.5019608, 1)

  ## Wheat color.
  const WHEAT = Color(0.9607843, 0.87058824, 0.7019608, 1)

  ## White color.
  const WHITE = Color(1, 1, 1, 1)

  ## White smoke color.
  const WHITE_SMOKE = Color(0.9607843, 0.9607843, 0.9607843, 1)

  ## Yellow color.
  const YELLOW = Color(1, 1, 0, 1)

  ## Yellow green color.
  const YELLOW_GREEN = Color(0.6039216, 0.8039216, 0.19607843, 1)
