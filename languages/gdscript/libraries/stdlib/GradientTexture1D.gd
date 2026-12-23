## A 1D texture that uses colors obtained from a `Gradient`.
class GradientTexture1D extends Texture2D:

  ## The `Gradient` used to fill the texture.
  var gradient: Gradient

  ## Overrides `Resource.resource_local_to_scene` on `GradientTexture1D`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## If `true`, the generated texture will support high dynamic range (`Image.FORMAT_RGBAF` format). This allows for glow effects to work if `Environment.glow_enabled` is `true`. If `false`, the generated texture will use low dynamic range; overbright colors will be clamped (`Image.FORMAT_RGBA8` format).
  var use_hdr: bool

  ## The number of color samples that will be obtained from the `Gradient`.
  var width: int
