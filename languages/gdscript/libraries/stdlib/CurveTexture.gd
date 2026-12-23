## A 1D texture where pixel brightness corresponds to points on a curve.
class CurveTexture extends Texture2D:

  ## The `Curve` that is rendered onto the texture. Should be a unit `Curve`.
  var curve: Curve

  ## Overrides `Resource.resource_local_to_scene` on `CurveTexture`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## The format the texture should be generated with. When passing a CurveTexture as an input to a `Shader`, this may need to be adjusted.
  var texture_mode: int

  ## The width of the texture (in pixels). Higher values make it possible to represent high-frequency data better (such as sudden direction changes), at the cost of increased generation time and memory usage.
  var width: int

  ## Store the curve equally across the red, green and blue channels. This uses more video memory, but is more compatible with shaders that only read the green and blue values.
  const TEXTURE_MODE_RGB = 0

  ## Store the curve only in the red channel. This saves video memory, but some custom shaders may not be able to work with this.
  const TEXTURE_MODE_RED = 1
