## 2D sprite node in 3D environment.
class SpriteBase3D extends GeometryInstance3D:

  ## Returns a `TriangleMesh` with the sprite's vertices following its current configuration (such as its `axis` and `pixel_size`).
  func generate_triangle_mesh() -> TriangleMesh: pass

  ## Returns the value of the specified flag.
  func get_draw_flag(flag: int) -> bool: pass

  ## Returns the rectangle representing this sprite.
  func get_item_rect() -> Rect2: pass

  ## If `true`, the specified flag will be enabled.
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

  ## The direction in which the front of the texture faces.
  var axis: int

  ## The billboard mode to use for the sprite.
  var billboard: int

  ## If `true`, texture will be centered.
  var centered: bool

  ## If `true`, texture can be seen from the back as well, if `false`, it is invisible when looking at it from behind.
  var double_sided: bool

  ## If `true`, the texture is rendered at the same size regardless of distance. The texture's size on screen is the same as if the camera was `1.0` units away from the texture's origin, regardless of the actual distance from the camera. The `Camera3D`'s field of view (or `Camera3D.size` when in orthogonal/frustum mode) still affects the size the sprite is drawn at.
  var fixed_size: bool

  ## If `true`, texture is flipped horizontally.
  var flip_h: bool

  ## If `true`, texture is flipped vertically.
  var flip_v: bool

  ## A color value used to multiply the texture's colors. Can be used for mood-coloring or to simulate the color of ambient light.
  var modulate: Color

  ## If `true`, depth testing is disabled and the object will be drawn in render order.
  var no_depth_test: bool

  ## The texture's drawing offset.
  var offset: Vector2

  ## The size of one pixel's width on the sprite to scale it in 3D.
  var pixel_size: float

  ## Sets the render priority for the sprite. Higher priority objects will be sorted in front of lower priority objects.
  var render_priority: int

  ## If `true`, the `Light3D` in the `Environment` has effects on the sprite.
  var shaded: bool

  ## Filter flags for the texture.
  var texture_filter: int

  ## If `true`, the texture's transparency and the opacity are used to make those parts of the sprite invisible.
  var transparent: bool

  ## If set, the texture's transparency and the opacity are used to make those parts of the sprite invisible.
  const FLAG_TRANSPARENT = 0

  ## If set, lights in the environment affect the sprite.
  const FLAG_SHADED = 1

  ## If set, texture can be seen from the back as well. If not, the texture is invisible when looking at it from behind.
  const FLAG_DOUBLE_SIDED = 2

  ## Disables the depth test, so this object is drawn on top of all others. However, objects drawn after it in the draw order may cover it.
  const FLAG_DISABLE_DEPTH_TEST = 3

  ## Label is scaled by depth so that it always appears the same size on screen.
  const FLAG_FIXED_SIZE = 4

  ## Represents the size of the `DrawFlags` enum.
  const FLAG_MAX = 5

  ## This mode performs standard alpha blending. It can display translucent areas, but transparency sorting issues may be visible when multiple transparent materials are overlapping.
  const ALPHA_CUT_DISABLED = 0

  ## This mode only allows fully transparent or fully opaque pixels. Harsh edges will be visible unless some form of screen-space antialiasing is enabled (see [member ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa]). On the bright side, this mode doesn't suffer from transparency sorting issues when multiple transparent materials are overlapping. This mode is also known as alpha testing or 1-bit transparency.
  const ALPHA_CUT_DISCARD = 1

  ## This mode draws fully opaque pixels in the depth prepass. This is slower than `ALPHA_CUT_DISABLED` or `ALPHA_CUT_DISCARD`, but it allows displaying translucent areas and smooth edges while using proper sorting.
  const ALPHA_CUT_OPAQUE_PREPASS = 2

  ## This mode draws cuts off all values below a spatially-deterministic threshold, the rest will remain opaque.
  const ALPHA_CUT_HASH = 3
