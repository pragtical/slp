## A customizable `StyleBox` that doesn't use a texture.
class StyleBoxFlat extends StyleBox:

  ## Returns the specified `Side`'s border width.
  func get_border_width(margin: int) -> int: pass

  ## Returns the smallest border width out of all four borders.
  func get_border_width_min() -> int: pass

  ## Returns the given `corner`'s radius.
  func get_corner_radius(corner: int) -> int: pass

  ## Returns the size of the specified `Side`'s expand margin.
  func get_expand_margin(margin: int) -> float: pass

  ## Sets the specified `Side`'s border width to `width` pixels.
  func set_border_width(margin: int, width: int) -> void: pass

  ## Sets the border width to `width` pixels for all sides.
  func set_border_width_all(width: int) -> void: pass

  ## Sets the corner radius to `radius` pixels for the given `corner`.
  func set_corner_radius(corner: int, radius: int) -> void: pass

  ## Sets the corner radius to `radius` pixels for all corners.
  func set_corner_radius_all(radius: int) -> void: pass

  ## Sets the expand margin to `size` pixels for the specified `Side`.
  func set_expand_margin(margin: int, size: float) -> void: pass

  ## Sets the expand margin to `size` pixels for all sides.
  func set_expand_margin_all(size: float) -> void: pass

  ## Antialiasing draws a small ring around the edges, which fades to transparency. As a result, edges look much smoother. This is only noticeable when using rounded corners or `skew`.
  var anti_aliasing: bool

  ## This changes the size of the antialiasing effect. `1.0` is recommended for an optimal result at 100% scale, identical to how rounded rectangles are rendered in web browsers and most vector drawing software.
  var anti_aliasing_size: float

  ## The background color of the stylebox.
  var bg_color: Color

  ## If `true`, the border will fade into the background color.
  var border_blend: bool

  ## Sets the color of the border.
  var border_color: Color

  ## Border width for the bottom border.
  var border_width_bottom: int

  ## Border width for the left border.
  var border_width_left: int

  ## Border width for the right border.
  var border_width_right: int

  ## Border width for the top border.
  var border_width_top: int

  ## This sets the number of vertices used for each corner. Higher values result in rounder corners but take more processing power to compute. When choosing a value, you should take the corner radius (`set_corner_radius_all`) into account.
  var corner_detail: int

  ## The bottom-left corner's radius. If `0`, the corner is not rounded.
  var corner_radius_bottom_left: int

  ## The bottom-right corner's radius. If `0`, the corner is not rounded.
  var corner_radius_bottom_right: int

  ## The top-left corner's radius. If `0`, the corner is not rounded.
  var corner_radius_top_left: int

  ## The top-right corner's radius. If `0`, the corner is not rounded.
  var corner_radius_top_right: int

  ## Toggles drawing of the inner part of the stylebox.
  var draw_center: bool

  ## Expands the stylebox outside of the control rect on the bottom edge. Useful in combination with `border_width_bottom` to draw a border outside the control rect.
  var expand_margin_bottom: float

  ## Expands the stylebox outside of the control rect on the left edge. Useful in combination with `border_width_left` to draw a border outside the control rect.
  var expand_margin_left: float

  ## Expands the stylebox outside of the control rect on the right edge. Useful in combination with `border_width_right` to draw a border outside the control rect.
  var expand_margin_right: float

  ## Expands the stylebox outside of the control rect on the top edge. Useful in combination with `border_width_top` to draw a border outside the control rect.
  var expand_margin_top: float

  ## The color of the shadow. This has no effect if `shadow_size` is lower than 1.
  var shadow_color: Color

  ## The shadow offset in pixels. Adjusts the position of the shadow relatively to the stylebox.
  var shadow_offset: Vector2

  ## The shadow size in pixels.
  var shadow_size: int

  ## If set to a non-zero value on either axis, `skew` distorts the StyleBox horizontally and/or vertically. This can be used for "futuristic"-style UIs. Positive values skew the StyleBox towards the right (X axis) and upwards (Y axis), while negative values skew the StyleBox towards the left (X axis) and downwards (Y axis).
  var skew: Vector2
