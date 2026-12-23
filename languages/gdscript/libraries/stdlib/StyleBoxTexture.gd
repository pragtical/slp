## A texture-based nine-patch `StyleBox`.
class StyleBoxTexture extends StyleBox:

  ## Returns the expand margin size of the specified `Side`.
  func get_expand_margin(margin: int) -> float: pass

  ## Returns the margin size of the specified `Side`.
  func get_texture_margin(margin: int) -> float: pass

  ## Sets the expand margin to `size` pixels for the specified `Side`.
  func set_expand_margin(margin: int, size: float) -> void: pass

  ## Sets the expand margin to `size` pixels for all sides.
  func set_expand_margin_all(size: float) -> void: pass

  ## Sets the margin to `size` pixels for the specified `Side`.
  func set_texture_margin(margin: int, size: float) -> void: pass

  ## Sets the margin to `size` pixels for all sides.
  func set_texture_margin_all(size: float) -> void: pass

  ## Controls how the stylebox's texture will be stretched or tiled horizontally.
  var axis_stretch_horizontal: int

  ## Controls how the stylebox's texture will be stretched or tiled vertically.
  var axis_stretch_vertical: int

  ## If `true`, the nine-patch texture's center tile will be drawn.
  var draw_center: bool

  ## Expands the bottom margin of this style box when drawing, causing it to be drawn larger than requested.
  var expand_margin_bottom: float

  ## Expands the left margin of this style box when drawing, causing it to be drawn larger than requested.
  var expand_margin_left: float

  ## Expands the right margin of this style box when drawing, causing it to be drawn larger than requested.
  var expand_margin_right: float

  ## Expands the top margin of this style box when drawing, causing it to be drawn larger than requested.
  var expand_margin_top: float

  ## Modulates the color of the texture when this style box is drawn.
  var modulate_color: Color

  ## The region to use from the `texture`.
  var region_rect: Rect2

  ## The texture to use when drawing this style box.
  var texture: Texture2D

  ## Increases the bottom margin of the 3×3 texture box.
  var texture_margin_bottom: float

  ## Increases the left margin of the 3×3 texture box.
  var texture_margin_left: float

  ## Increases the right margin of the 3×3 texture box.
  var texture_margin_right: float

  ## Increases the top margin of the 3×3 texture box.
  var texture_margin_top: float

  ## Stretch the stylebox's texture. This results in visible distortion unless the texture size matches the stylebox's size perfectly.
  const AXIS_STRETCH_MODE_STRETCH = 0

  ## Repeats the stylebox's texture to match the stylebox's size according to the nine-patch system.
  const AXIS_STRETCH_MODE_TILE = 1

  ## Repeats the stylebox's texture to match the stylebox's size according to the nine-patch system. Unlike `AXIS_STRETCH_MODE_TILE`, the texture may be slightly stretched to make the nine-patch texture tile seamlessly.
  const AXIS_STRETCH_MODE_TILE_FIT = 2
