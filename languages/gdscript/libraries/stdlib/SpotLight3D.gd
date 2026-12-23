## A spotlight, such as a reflector spotlight or a lantern.
class SpotLight3D extends Light3D:

  ## Overrides `Light3D.light_specular` on `SpotLight3D`. Defaults to `0.5`.
  var light_specular: float

  ## Overrides `Light3D.shadow_bias` on `SpotLight3D`. Defaults to `0.03`.
  var shadow_bias: float

  ## Overrides `Light3D.shadow_normal_bias` on `SpotLight3D`. Defaults to `1.0`.
  var shadow_normal_bias: float

  ## The spotlight's angle in degrees. This is the angular radius, meaning the angle from the -Z axis, the cone's center, to the edge of the cone. The default angular radius of 45 degrees corresponds to a cone with an angular diameter of 90 degrees.
  var spot_angle: float

  ## The spotlight's angular attenuation curve. See also `spot_attenuation`.
  var spot_angle_attenuation: float

  ## Controls the distance attenuation function for spotlights.
  var spot_attenuation: float

  ## The maximal range that can be reached by the spotlight. Note that the effectively lit area may appear to be smaller depending on the `spot_attenuation` in use. No matter the `spot_attenuation` in use, the light will never reach anything outside this range.
  var spot_range: float
