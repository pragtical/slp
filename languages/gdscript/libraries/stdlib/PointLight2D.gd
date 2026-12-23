## Positional 2D light source.
class PointLight2D extends Light2D:

  ## The height of the light. Used with 2D normal mapping. The units are in pixels, e.g. if the height is 100, then it will illuminate an object 100 pixels away at a 45° angle to the plane.
  var height: float

  ## The offset of the light's `texture`.
  var offset: Vector2

  ## `Texture2D` used for the light's appearance.
  var texture: Texture2D

  ## The `texture`'s scale factor.
  var texture_scale: float
