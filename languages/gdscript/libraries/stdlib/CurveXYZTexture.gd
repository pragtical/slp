## A 1D texture where the red, green, and blue color channels correspond to points on 3 curves.
class CurveXYZTexture extends Texture2D:

  ## The `Curve` that is rendered onto the texture's red channel. Should be a unit `Curve`.
  var curve_x: Curve

  ## The `Curve` that is rendered onto the texture's green channel. Should be a unit `Curve`.
  var curve_y: Curve

  ## The `Curve` that is rendered onto the texture's blue channel. Should be a unit `Curve`.
  var curve_z: Curve

  ## Overrides `Resource.resource_local_to_scene` on `CurveXYZTexture`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## The width of the texture (in pixels). Higher values make it possible to represent high-frequency data better (such as sudden direction changes), at the cost of increased generation time and memory usage.
  var width: int
