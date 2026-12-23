## A node for displaying plain text in 3D space.
class Label3D extends GeometryInstance3D:

  ## Returns a `TriangleMesh` with the label's vertices following its current configuration (such as its `pixel_size`).
  func generate_triangle_mesh() -> TriangleMesh: pass

  ## Returns the value of the specified flag.
  func get_draw_flag(flag: int) -> bool: pass

  ## If `true`, the specified `flag` will be enabled.
  func set_draw_flag(flag: int, enabled: bool) -> void: pass

  ## Threshold at which antialiasing will be applied on the alpha channel.
  var alpha_antialiasing_edge: float

  ## The type of alpha antialiasing to apply.
  var alpha_antialiasing_mode: int

  ## The alpha cutting mode to use for the sprite.
  var alpha_cut: int

  ## The hashing scale for Alpha Hash. Recommended values between `0` and `2`.
  var alpha_hash_scale: float

  ## Threshold at which the alpha scissor will discard values.
  var alpha_scissor_threshold: float

  ## If set to something other than `TextServer.AUTOWRAP_OFF`, the text gets wrapped inside the node's bounding rectangle. If you resize the node, it will change its height automatically to show all the text.
  var autowrap_mode: int

  ## Autowrap space trimming flags. See `TextServer.BREAK_TRIM_START_EDGE_SPACES` and `TextServer.BREAK_TRIM_END_EDGE_SPACES` for more info.
  var autowrap_trim_flags: int

  ## The billboard mode to use for the label.
  var billboard: int

  ## Overrides `GeometryInstance3D.cast_shadow` on `Label3D`. Defaults to `0`.
  var cast_shadow: int

  ## If `true`, text can be seen from the back as well, if `false`, it is invisible when looking at it from behind.
  var double_sided: bool

  ## If `true`, the label is rendered at the same size regardless of distance. The label's size on screen is the same as if the camera was `1.0` units away from the label's origin, regardless of the actual distance from the camera. The `Camera3D`'s field of view (or `Camera3D.size` when in orthogonal/frustum mode) still affects the size the label is drawn at.
  var fixed_size: bool

  ## Font configuration used to display text.
  var font: Font

  ## Font size of the `Label3D`'s text. To make the font look more detailed when up close, increase `font_size` while decreasing `pixel_size` at the same time.
  var font_size: int

  ## Overrides `GeometryInstance3D.gi_mode` on `Label3D`. Defaults to `0`.
  var gi_mode: int

  ## Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
  var horizontal_alignment: int

  ## Line fill alignment rules.
  var justification_flags: int

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be negative.
  var line_spacing: float

  ## Text `Color` of the `Label3D`.
  var modulate: Color

  ## If `true`, depth testing is disabled and the object will be drawn in render order.
  var no_depth_test: bool

  ## The text drawing offset (in pixels).
  var offset: Vector2

  ## The tint of text outline.
  var outline_modulate: Color

  ## Sets the render priority for the text outline. Higher priority objects will be sorted in front of lower priority objects.
  var outline_render_priority: int

  ## Text outline size.
  var outline_size: int

  ## The size of one pixel's width on the label to scale it in 3D. To make the font look more detailed when up close, increase `font_size` while decreasing `pixel_size` at the same time.
  var pixel_size: float

  ## Sets the render priority for the text. Higher priority objects will be sorted in front of lower priority objects.
  var render_priority: int

  ## If `true`, the `Light3D` in the `Environment` has effects on the label.
  var shaded: bool

  ## Set BiDi algorithm override for the structured text.
  var structured_text_bidi_override: int

  ## Set additional options for BiDi override.
  var structured_text_bidi_override_options: Array

  ## The text to display on screen.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## Filter flags for the texture.
  var texture_filter: int

  ## If `true`, all the text displays as UPPERCASE.
  var uppercase: bool

  ## Controls the text's vertical alignment. Supports top, center, and bottom.
  var vertical_alignment: int

  ## Text width (in pixels), used for autowrap and fill alignment.
  var width: float

  ## If set, lights in the environment affect the label.
  const FLAG_SHADED = 0

  ## If set, text can be seen from the back as well. If not, the text is invisible when looking at it from behind.
  const FLAG_DOUBLE_SIDED = 1

  ## Disables the depth test, so this object is drawn on top of all others. However, objects drawn after it in the draw order may cover it.
  const FLAG_DISABLE_DEPTH_TEST = 2

  ## Label is scaled by depth so that it always appears the same size on screen.
  const FLAG_FIXED_SIZE = 3

  ## Represents the size of the `DrawFlags` enum.
  const FLAG_MAX = 4

  ## This mode performs standard alpha blending. It can display translucent areas, but transparency sorting issues may be visible when multiple transparent materials are overlapping. `GeometryInstance3D.cast_shadow` has no effect when this transparency mode is used; the `Label3D` will never cast shadows.
  const ALPHA_CUT_DISABLED = 0

  ## This mode only allows fully transparent or fully opaque pixels. Harsh edges will be visible unless some form of screen-space antialiasing is enabled (see [member ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa]). This mode is also known as alpha testing or 1-bit transparency.
  const ALPHA_CUT_DISCARD = 1

  ## This mode draws fully opaque pixels in the depth prepass. This is slower than `ALPHA_CUT_DISABLED` or `ALPHA_CUT_DISCARD`, but it allows displaying translucent areas and smooth edges while using proper sorting.
  const ALPHA_CUT_OPAQUE_PREPASS = 2

  ## This mode draws cuts off all values below a spatially-deterministic threshold, the rest will remain opaque.
  const ALPHA_CUT_HASH = 3
