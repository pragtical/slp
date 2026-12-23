## An area light, such as a neon light tube or a screen.
class AreaLight3D extends Light3D:

  ## Controls the distance attenuation function for this area light.
  var area_attenuation: float

  ## Defines whether the energy is normalized (divided) by the surface area of the light. If set to `true`, changing the size does not affect the total energy output, and does not dramatically alter the brightness of the scene.
  var area_normalize_energy: bool

  ## The range of the area in meters. This determines the maximum distance from any point on the area at which the area can still emit light.
  var area_range: float

  ## The extents (width and height) of the area in meters.
  var area_size: Vector2

  ## An optional texture to use as a light source. Changing the texture at runtime might impact performance, as it needs to be drawn to the area light atlas with filtered mipmaps.
  var area_texture: Texture2D

  ## Overrides `Light3D.light_size` on `AreaLight3D`. Defaults to `0.5`.
  var light_size: float

  ## Overrides `Light3D.shadow_normal_bias` on `AreaLight3D`. Defaults to `1.0`.
  var shadow_normal_bias: float
