/// Typst operations available through `color.`.
#let color = (

  /// Creates a grayscale color.
  /// ```typst
  /// #for x in range(256, step: 50) {
  /// box(square(fill: luma(x)))
  /// }
  /// ```
  #let luma(lightness, alpha, color) = color

  /// Creates an #link("https://bottosson.github.io/posts/oklab/")[Oklab] color.
  /// ```typst
  /// #square(
  /// fill: oklab(27%, 20%, -3%, 50%)
  /// )
  /// ```
  #let oklab(lightness, a, b, alpha, color) = color

  /// Creates an #link("https://bottosson.github.io/posts/oklab/")[Oklch] color.
  /// ```typst
  /// #square(
  /// fill: oklch(40%, 0.2, 160deg, 50%)
  /// )
  /// ```
  #let oklch(lightness, chroma, hue, alpha, color) = color

  /// Creates an RGB(A) color with linear luma.
  /// ```typst
  /// #box(square(fill: color.linear-rgb(
  /// 30%, 50%, 10%,
  /// )))
  /// #box(square(fill: color.linear-rgb(
  /// 77, 128, 26,
  /// )))
  /// ```
  #let linear-rgb(red, green, blue, alpha, color) = color

  /// Creates an RGB(A) color.
  /// ```typst
  /// #box(square(fill: rgb("#b1f2eb")))
  /// #box(square(fill: rgb(87, 127, 230)))
  /// #box(square(fill: rgb(25%, 13%, 65%)))
  /// ```
  #let rgb(red, green, blue, alpha, hex, color) = color

  /// Creates a CMYK color.
  /// ```typst
  /// #square(
  /// fill: cmyk(27%, 0%, 3%, 5%)
  /// )
  /// ```
  #let cmyk(cyan, magenta, yellow, key, color) = color

  /// Creates an HSL color.
  /// ```typst
  /// #box(square(
  /// fill: color.hsl(30deg, 50%, 60%)
  /// ))
  /// #box(square(
  /// fill: color.hsl(30deg, 128, 153)
  /// ))
  /// ```
  #let hsl(hue, saturation, lightness, alpha, color) = color

  /// Creates an HSV color.
  /// ```typst
  /// #box(square(
  /// fill: color.hsv(30deg, 50%, 60%)
  /// ))
  /// #box(square(
  /// fill: color.hsv(30deg, 128, 153)
  /// ))
  /// ```
  #let hsv(hue, saturation, value, alpha, color) = color

  /// Extracts the components of the color.
  /// ```typst
  /// #rgb(40%, 60%, 80%).components()
  /// ```
  #let components(alpha: alpha) = array

  /// Returns the color space this color is defined in.
  /// ```typst
  /// #let c = cmyk(1%, 2%, 3%, 4%)
  /// #(c.space() == cmyk)
  /// ```
  #let space() = colorspace

  /// Returns the color's RGB(A) hex code.
  /// ```typst
  /// #rgb("FFAA32").to-hex() \
  /// #rgb("020304fe").to-hex()
  /// ```
  #let to-hex() = str

  /// Lightens a color by a given factor.
  /// ```typst
  /// #let c = rgb("#4ebf19")
  /// #box(square(fill: c))
  /// #box(square(fill: c.lighten(30%)))
  /// #box(square(fill: c.lighten(60%)))
  /// #box(square(fill: c.lighten(90%)))
  /// ```
  #let lighten(factor) = color

  /// Darkens a color by a given factor.
  /// ```typst
  /// #let c = rgb("#fded0a")
  /// #box(square(fill: c))
  /// #box(square(fill: c.darken(30%)))
  /// #box(square(fill: c.darken(60%)))
  /// #box(square(fill: c.darken(90%)))
  /// ```
  #let darken(factor) = color

  /// Increases the saturation of a color by a given factor.
  /// ```typst
  /// #let c = rgb("#ac9eb4")
  /// #box(square(fill: c))
  /// #box(square(fill: c.saturate(30%)))
  /// #box(square(fill: c.saturate(60%)))
  /// #box(square(fill: c.saturate(90%)))
  /// ```
  #let saturate(factor) = color

  /// Decreases the saturation of a color by a given factor.
  /// ```typst
  /// #let c = rgb("#17cbd8")
  /// #box(square(fill: c))
  /// #box(square(fill: c.desaturate(30%)))
  /// #box(square(fill: c.desaturate(60%)))
  /// #box(square(fill: c.desaturate(90%)))
  /// ```
  #let desaturate(factor) = color

  /// Produces the complementary color using a provided color space.
  /// ```typst
  /// #box(square(fill: yellow))
  /// #box(square(fill: yellow.negate()))
  /// ```
  #let negate(space: space) = color

  /// Rotates the hue of the color by a given angle.
  /// ```typst
  /// #let c = rgb("#15e24f")
  /// #box(square(fill: c))
  /// #box(square(fill: c.rotate(20deg)))
  /// #box(square(fill: c.rotate(40deg)))
  /// #box(square(fill: c.rotate(60deg)))
  /// ```
  #let rotate(angle, space: space) = color

  /// Makes a color more transparent by a given factor.
  #let transparentize(scale) = color

  /// Makes a color more opaque by a given scale.
  #let opacify(scale) = color

  /// Creates a color by mixing two or more colors.
  /// ```typst
  /// #box(square(fill: red))
  /// #box(square(fill: red.mix(blue)))
  /// #box(square(fill: blue))
  /// ```
  #let mix(..colors, space: space) = color

)
