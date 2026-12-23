## A control that displays a texture by keeping its corners intact, but tiling its edges and center.
class NinePatchRect extends Control:

  ## Returns the size of the margin on the specified `Side`.
  func get_patch_margin(margin: int) -> int: pass

  ## Sets the size of the margin on the specified `Side` to `value` pixels.
  func set_patch_margin(margin: int, value: int) -> void: pass

  ## Emitted when the node's texture changes.
  signal texture_changed()

  ## The stretch mode to use for horizontal stretching/tiling.
  var axis_stretch_horizontal: int

  ## The stretch mode to use for vertical stretching/tiling.
  var axis_stretch_vertical: int

  ## If `true`, draw the panel's center. Else, only draw the 9-slice's borders.
  var draw_center: bool

  ## Overrides `Control.mouse_filter` on `NinePatchRect`. Defaults to `2`.
  var mouse_filter: int

  ## The height of the 9-slice's bottom row. A margin of 16 means the 9-slice's bottom corners and side will have a height of 16 pixels. You can set all 4 margin values individually to create panels with non-uniform borders.
  var patch_margin_bottom: int

  ## The width of the 9-slice's left column. A margin of 16 means the 9-slice's left corners and side will have a width of 16 pixels. You can set all 4 margin values individually to create panels with non-uniform borders.
  var patch_margin_left: int

  ## The width of the 9-slice's right column. A margin of 16 means the 9-slice's right corners and side will have a width of 16 pixels. You can set all 4 margin values individually to create panels with non-uniform borders.
  var patch_margin_right: int

  ## The height of the 9-slice's top row. A margin of 16 means the 9-slice's top corners and side will have a height of 16 pixels. You can set all 4 margin values individually to create panels with non-uniform borders.
  var patch_margin_top: int

  ## Rectangular region of the texture to sample from. If you're working with an atlas, use this property to define the area the 9-slice should use. All other properties are relative to this one. If the rect is empty, NinePatchRect will use the whole texture.
  var region_rect: Rect2

  ## The node's texture resource.
  var texture: Texture2D

  ## Stretches the center texture across the NinePatchRect. This may cause the texture to be distorted.
  const AXIS_STRETCH_MODE_STRETCH = 0

  ## Repeats the center texture across the NinePatchRect. This won't cause any visible distortion. The texture must be seamless for this to work without displaying artifacts between edges.
  const AXIS_STRETCH_MODE_TILE = 1

  ## Repeats the center texture across the NinePatchRect, but will also stretch the texture to make sure each tile is visible in full. This may cause the texture to be distorted, but less than `AXIS_STRETCH_MODE_STRETCH`. The texture must be seamless for this to work without displaying artifacts between edges.
  const AXIS_STRETCH_MODE_TILE_FIT = 2
