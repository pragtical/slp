## A variation of a font with additional settings.
class FontVariation extends Font:

  ## Sets the spacing for `spacing` to `value` in pixels (not relative to the font size).
  func set_spacing(spacing: int, value: int) -> void: pass

  ## Base font used to create a variation. If not set, default `Theme` font is used.
  var base_font: Font

  ## Extra baseline offset (as a fraction of font height).
  var baseline_offset: float

  ## A set of OpenType feature tags. More info: [url=https://docs.microsoft.com/en-us/typography/opentype/spec/featuretags]OpenType feature tags[/url].
  var opentype_features: Dictionary

  ## An array of colors to override predefined palette. Use `Color(0, 0, 0, 0)`, to keep predefined palette color at specific position.
  var palette_custom_colors: PackedColorArray

  ## A palette index.
  var palette_index: int

  ## Extra spacing at the bottom of the line in pixels.
  var spacing_bottom: int

  ## Extra spacing between graphical glyphs.
  var spacing_glyph: int

  ## Extra width of the space glyphs.
  var spacing_space: int

  ## Extra spacing at the top of the line in pixels.
  var spacing_top: int

  ## If is not equal to zero, emboldens the font outlines. Negative values reduce the outline thickness.
  var variation_embolden: float

  ## Active face index in the TrueType / OpenType collection file.
  var variation_face_index: int

  ## Font OpenType variation coordinates. More info: [url=https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg]OpenType variation tags[/url].
  var variation_opentype: Dictionary

  ## 2D transform, applied to the font outlines, can be used for slanting, flipping and rotating glyphs.
  var variation_transform: Transform2D
