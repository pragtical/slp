## A 2D texture that creates a pattern with colors obtained from a `Gradient`.
class GradientTexture2D extends Texture2D:

  ## The gradient's fill type.
  var fill: int

  ## The initial offset used to fill the texture specified in UV coordinates.
  var fill_from: Vector2

  ## The final offset used to fill the texture specified in UV coordinates.
  var fill_to: Vector2

  ## The `Gradient` used to fill the texture.
  var gradient: Gradient

  ## The number of vertical color samples that will be obtained from the `Gradient`, which also represents the texture's height.
  var height: int

  ## The gradient's repeat type.
  var repeat: int

  ## Overrides `Resource.resource_local_to_scene` on `GradientTexture2D`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## If `true`, the generated texture will support high dynamic range (`Image.FORMAT_RGBAF` format). This allows for glow effects to work if `Environment.glow_enabled` is `true`. If `false`, the generated texture will use low dynamic range; overbright colors will be clamped (`Image.FORMAT_RGBA8` format).
  var use_hdr: bool

  ## The number of horizontal color samples that will be obtained from the `Gradient`, which also represents the texture's width.
  var width: int

  ## The colors are linearly interpolated in a straight line.
  const FILL_LINEAR = 0

  ## The colors are linearly interpolated in a circular pattern.
  const FILL_RADIAL = 1

  ## The colors are linearly interpolated in a square pattern.
  const FILL_SQUARE = 2

  ## The colors are linearly interpolated in a cone pattern.
  const FILL_CONIC = 3

  ## The gradient fill is restricted to the range defined by `fill_from` to `fill_to` offsets.
  const REPEAT_NONE = 0

  ## The texture is filled starting from `fill_from` to `fill_to` offsets, repeating the same pattern in both directions.
  const REPEAT = 1

  ## The texture is filled starting from `fill_from` to `fill_to` offsets, mirroring the pattern in both directions.
  const REPEAT_MIRROR = 2
