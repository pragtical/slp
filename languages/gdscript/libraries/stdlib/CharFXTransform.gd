## Controls how an individual character will be displayed in a `RichTextEffect`.
class CharFXTransform extends RefCounted:

  ## The color the character will be drawn with.
  var color: Color

  ## The time elapsed since the `RichTextLabel` was added to the scene tree (in seconds). Time stops when the `RichTextLabel` is paused (see `Node.process_mode`). Resets when the text in the `RichTextLabel` is changed.
  var elapsed_time: float

  ## Contains the arguments passed in the opening BBCode tag. By default, arguments are strings; if their contents match a type such as `bool`, `int` or `float`, they will be converted automatically. Color codes in the form `#rrggbb` or `#rgb` will be converted to an opaque `Color`. String arguments may not contain spaces, even if they're quoted. If present, quotes will also be present in the final string.
  var env: Dictionary

  ## `TextServer` RID of the font used to render glyph, this value can be used with `TextServer.font_*` methods to retrieve font information.
  var font: RID

  ## Glyph font size.
  var font_size: int

  ## Number of glyphs in the grapheme cluster. This value is set in the first glyph of a cluster.
  var glyph_count: int

  ## Glyph flags. See `TextServer.GraphemeFlag` for more info.
  var glyph_flags: int

  ## Glyph index specific to the `font`. If you want to replace this glyph, use `TextServer.font_get_glyph_index` with `font` to get a new glyph index for a single character.
  var glyph_index: int

  ## The position offset the character will be drawn with (in pixels).
  var offset: Vector2

  ## If `true`, FX transform is called for text outline or shadow outline drawing.
  var outline: bool

  ## Glyph outline size.
  var outline_size: int

  ## Absolute character range in the string, corresponding to the glyph.
  var range: Vector2i

  ## The character offset of the glyph, relative to the current `RichTextEffect` custom block.
  var relative_index: int

  ## If `true`, FX transform is called for text shadow or shadow outline drawing.
  var shadow: bool

  ## Glyph shadow offset.
  var shadow_offset: Vector2

  ## The current transform of the current glyph. It can be overridden (for example, by driving the position and rotation from a curve). You can also alter the existing value to apply transforms on top of other effects.
  var transform: Transform2D

  ## If `true`, the character will be drawn. If `false`, the character will be hidden. Characters around hidden characters will reflow to take the space of hidden characters. If this is not desired, set their `color` to `Color(1, 1, 1, 0)` instead.
  var visible: bool
