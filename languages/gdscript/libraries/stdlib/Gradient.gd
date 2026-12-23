## A color transition.
class Gradient extends Resource:

  ## Adds the specified color to the gradient, with the specified offset.
  func add_point(offset: float, color: Color) -> void: pass

  ## Returns the color of the gradient color at index `point`.
  func get_color(point: int) -> Color: pass

  ## Returns the offset of the gradient color at index `point`.
  func get_offset(point: int) -> float: pass

  ## Returns the number of colors in the gradient.
  func get_point_count() -> int: pass

  ## Removes the color at index `point`.
  func remove_point(point: int) -> void: pass

  ## Reverses/mirrors the gradient.
  func reverse() -> void: pass

  ## Returns the interpolated color specified by `offset`. `offset` should be between `0.0` and `1.0` (inclusive). Using a value lower than `0.0` will return the same color as `0.0`, and using a value higher than `1.0` will return the same color as `1.0`. If your input value is not within this range, consider using [method @GlobalScope.remap] on the input value with output values set to `0.0` and `1.0`.
  func sample(offset: float) -> Color: pass

  ## Sets the color of the gradient color at index `point`.
  func set_color(point: int, color: Color) -> void: pass

  ## Sets the offset for the gradient color at index `point`.
  func set_offset(point: int, offset: float) -> void: pass

  ## Gradient's colors as a `PackedColorArray`.
  var colors: PackedColorArray

  ## The color space used to interpolate between points of the gradient. It does not affect the returned colors, which will always use nonlinear sRGB encoding.
  var interpolation_color_space: int

  ## The algorithm used to interpolate between points of the gradient.
  var interpolation_mode: int

  ## Gradient's offsets as a `PackedFloat32Array`.
  var offsets: PackedFloat32Array

  ## Linear interpolation.
  const GRADIENT_INTERPOLATE_LINEAR = 0

  ## Constant interpolation, color changes abruptly at each point and stays uniform between. This might cause visible aliasing when used for a gradient texture in some cases.
  const GRADIENT_INTERPOLATE_CONSTANT = 1

  ## Cubic interpolation.
  const GRADIENT_INTERPOLATE_CUBIC = 2

  ## sRGB color space.
  const GRADIENT_COLOR_SPACE_SRGB = 0

  ## Linear sRGB color space.
  const GRADIENT_COLOR_SPACE_LINEAR_SRGB = 1

  ## [url=https://bottosson.github.io/posts/oklab/]Oklab[/url] color space. This color space provides a smooth and uniform-looking transition between colors.
  const GRADIENT_COLOR_SPACE_OKLAB = 2
