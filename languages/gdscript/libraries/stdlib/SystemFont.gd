## A font loaded from a system font. Falls back to a default theme font if not implemented on the host OS.
class SystemFont extends Font:

  ## If set to `true`, system fonts can be automatically used as fallbacks.
  var allow_system_fallback: bool

  ## Font anti-aliasing mode.
  var antialiasing: int

  ## If set to `true`, embedded font bitmap loading is disabled (bitmap-only and color fonts ignore this property).
  var disable_embedded_bitmaps: bool

  ## If set to `true`, italic or oblique font is preferred.
  var font_italic: bool

  ## Array of font family names to search, first matching font found is used.
  var font_names: PackedStringArray

  ## Preferred font stretch amount, compared to a normal width. A percentage value between `50%` and `200%`.
  var font_stretch: int

  ## Preferred weight (boldness) of the font. A value in the `100...999` range, normal font weight is `400`, bold font weight is `700`.
  var font_weight: int

  ## If set to `true`, auto-hinting is supported and preferred over font built-in hinting.
  var force_autohinter: bool

  ## If set to `true`, generate mipmaps for the font textures.
  var generate_mipmaps: bool

  ## Font hinting mode.
  var hinting: int

  ## If set to `true`, when aligning glyphs to the pixel boundaries rounding remainders are accumulated to ensure more uniform glyph distribution. This setting has no effect if subpixel positioning is enabled.
  var keep_rounding_remainders: bool

  ## If set to `true`, color modulation is applied when drawing colored glyphs, otherwise it's applied to the monochrome glyphs only.
  var modulate_color_glyphs: bool

  ## The width of the range around the shape between the minimum and maximum representable signed distance. If using font outlines, `msdf_pixel_range` must be set to at least twice the size of the largest font outline. The default `msdf_pixel_range` value of `16` allows outline sizes up to `8` to look correct.
  var msdf_pixel_range: int

  ## Source font size used to generate MSDF textures. Higher values allow for more precision, but are slower to render and require more memory. Only increase this value if you notice a visible lack of precision in glyph rendering.
  var msdf_size: int

  ## If set to `true`, glyphs of all sizes are rendered using single multichannel signed distance field generated from the dynamic font vector data.
  var multichannel_signed_distance_field: bool

  ## If set to a positive value, overrides the oversampling factor of the viewport this font is used in. See `Viewport.oversampling`. This value doesn't override the [code skip-lint]oversampling[/code] parameter of [code skip-lint]draw_*[/code] methods.
  var oversampling: float

  ## Font glyph subpixel positioning mode. Subpixel positioning provides shaper text and better kerning for smaller font sizes, at the cost of memory usage and font rasterization speed. Use `TextServer.SUBPIXEL_POSITIONING_AUTO` to automatically enable it based on the font size.
  var subpixel_positioning: int

  ## If set to `true`, font uses a built-in `.notdef` glyph to substitute missing glyphs, otherwise a hex code box is used.
  var use_missing_glyph: bool
