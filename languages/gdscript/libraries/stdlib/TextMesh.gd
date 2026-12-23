## Generate a `PrimitiveMesh` from the text.
class TextMesh extends PrimitiveMesh:

  ## If set to something other than `TextServer.AUTOWRAP_OFF`, the text gets wrapped inside the node's bounding rectangle. If you resize the node, it will change its height automatically to show all the text.
  var autowrap_mode: int

  ## Step (in pixels) used to approximate Bézier curves. Lower values result in smoother curves, but is slower to generate and render. Consider adjusting this according to the font size and the typical viewing distance.
  var curve_step: float

  ## Depths of the mesh, if set to `0.0` only front surface, is generated, and UV layout is changed to use full texture for the front face only.
  var depth: float

  ## Font configuration used to display text.
  var font: Font

  ## Font size of the `TextMesh`'s text. This property works in tandem with `pixel_size`. Higher values will result in a more detailed font, regardless of `curve_step` and `pixel_size`. Consider keeping this value below 63 (inclusive) for good performance, and adjust `pixel_size` as needed to enlarge text.
  var font_size: int

  ## Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
  var horizontal_alignment: int

  ## Line fill alignment rules.
  var justification_flags: int

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be negative.
  var line_spacing: float

  ## The text drawing offset (in pixels).
  var offset: Vector2

  ## The size of one pixel's width on the text to scale it in 3D. This property works in tandem with `font_size`.
  var pixel_size: float

  ## Set BiDi algorithm override for the structured text.
  var structured_text_bidi_override: int

  ## Set additional options for BiDi override.
  var structured_text_bidi_override_options: Array

  ## The text to generate mesh from.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## If `true`, all the text displays as UPPERCASE.
  var uppercase: bool

  ## Controls the text's vertical alignment. Supports top, center, and bottom.
  var vertical_alignment: int

  ## Text width (in pixels), used for fill alignment.
  var width: float
