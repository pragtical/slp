## Texture-based progress bar. Useful for loading screens and life or stamina bars.
class TextureProgressBar extends Range:

  ## Returns the stretch margin with the specified index. See `stretch_margin_bottom` and related properties.
  func get_stretch_margin(margin: int) -> int: pass

  ## Sets the stretch margin with the specified index. See `stretch_margin_bottom` and related properties.
  func set_stretch_margin(margin: int, value: int) -> void: pass

  ## The fill direction. See `FillMode` for possible values.
  var fill_mode: int

  ## Overrides `Control.mouse_filter` on `TextureProgressBar`. Defaults to `1`.
  var mouse_filter: int

  ## If `true`, Godot treats the bar's textures like in `NinePatchRect`. Use the `stretch_margin_*` properties like `stretch_margin_bottom` to set up the nine patch's 3×3 grid. When using a radial `fill_mode`, this setting will only enable stretching for `texture_progress`, while `texture_under` and `texture_over` will be treated like in `NinePatchRect`.
  var nine_patch_stretch: bool

  ## Offsets `texture_progress` if `fill_mode` is `FILL_CLOCKWISE`, `FILL_COUNTER_CLOCKWISE`, or `FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE`.
  var radial_center_offset: Vector2

  ## Upper limit for the fill of `texture_progress` if `fill_mode` is `FILL_CLOCKWISE`, `FILL_COUNTER_CLOCKWISE`, or `FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE`. When the node's `value` is equal to its `max_value`, the texture fills up to this angle.
  var radial_fill_degrees: float

  ## Starting angle for the fill of `texture_progress` if `fill_mode` is `FILL_CLOCKWISE`, `FILL_COUNTER_CLOCKWISE`, or `FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE`. When the node's `value` is equal to its `min_value`, the texture doesn't show up at all. When the `value` increases, the texture fills and tends towards `radial_fill_degrees`.
  var radial_initial_angle: float

  ## Overrides `Control.size_flags_vertical` on `TextureProgressBar`. Defaults to `1`.
  var size_flags_vertical: int

  ## Overrides `Range.step` on `TextureProgressBar`. Defaults to `1.0`.
  var step: float

  ## The height of the 9-patch's bottom row. A margin of 16 means the 9-slice's bottom corners and side will have a height of 16 pixels. You can set all 4 margin values individually to create panels with non-uniform borders. Only effective if `nine_patch_stretch` is `true`.
  var stretch_margin_bottom: int

  ## The width of the 9-patch's left column. Only effective if `nine_patch_stretch` is `true`.
  var stretch_margin_left: int

  ## The width of the 9-patch's right column. Only effective if `nine_patch_stretch` is `true`.
  var stretch_margin_right: int

  ## The height of the 9-patch's top row. Only effective if `nine_patch_stretch` is `true`.
  var stretch_margin_top: int

  ## `Texture2D` that draws over the progress bar. Use it to add highlights or an upper-frame that hides part of `texture_progress`.
  var texture_over: Texture2D

  ## `Texture2D` that clips based on the node's `value` and `fill_mode`. As `value` increased, the texture fills up. It shows entirely when `value` reaches `max_value`. It doesn't show at all if `value` is equal to `min_value`.
  var texture_progress: Texture2D

  ## The offset of `texture_progress`. Useful for `texture_over` and `texture_under` with fancy borders, to avoid transparent margins in your progress texture.
  var texture_progress_offset: Vector2

  ## `Texture2D` that draws under the progress bar. The bar's background.
  var texture_under: Texture2D

  ## Multiplies the color of the bar's `texture_over` texture. The effect is similar to `CanvasItem.modulate`, except it only affects this specific texture instead of the entire node.
  var tint_over: Color

  ## Multiplies the color of the bar's `texture_progress` texture.
  var tint_progress: Color

  ## Multiplies the color of the bar's `texture_under` texture.
  var tint_under: Color

  ## The `texture_progress` fills from left to right.
  const FILL_LEFT_TO_RIGHT = 0

  ## The `texture_progress` fills from right to left.
  const FILL_RIGHT_TO_LEFT = 1

  ## The `texture_progress` fills from top to bottom.
  const FILL_TOP_TO_BOTTOM = 2

  ## The `texture_progress` fills from bottom to top.
  const FILL_BOTTOM_TO_TOP = 3

  ## Turns the node into a radial bar. The `texture_progress` fills clockwise. See `radial_center_offset`, `radial_initial_angle` and `radial_fill_degrees` to control the way the bar fills up.
  const FILL_CLOCKWISE = 4

  ## Turns the node into a radial bar. The `texture_progress` fills counterclockwise. See `radial_center_offset`, `radial_initial_angle` and `radial_fill_degrees` to control the way the bar fills up.
  const FILL_COUNTER_CLOCKWISE = 5

  ## The `texture_progress` fills from the center, expanding both towards the left and the right.
  const FILL_BILINEAR_LEFT_AND_RIGHT = 6

  ## The `texture_progress` fills from the center, expanding both towards the top and the bottom.
  const FILL_BILINEAR_TOP_AND_BOTTOM = 7

  ## Turns the node into a radial bar. The `texture_progress` fills radially from the center, expanding both clockwise and counterclockwise. See `radial_center_offset`, `radial_initial_angle` and `radial_fill_degrees` to control the way the bar fills up.
  const FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE = 8
