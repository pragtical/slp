## Omnidirectional light, such as a light bulb or a candle.
class OmniLight3D extends Light3D:

  ## Overrides `Light3D.light_specular` on `OmniLight3D`. Defaults to `0.5`.
  var light_specular: float

  ## Controls the distance attenuation function for omnilights.
  var omni_attenuation: float

  ## The light's radius. Note that the effectively lit area may appear to be smaller depending on the `omni_attenuation` in use. No matter the `omni_attenuation` in use, the light will never reach anything outside this radius.
  var omni_range: float
  ## Omni shadow mode for `OmniLight3D`. Defaults to `1`. Use a value from `OmniLight3D.ShadowMode`. Change it with `set_shadow_mode()`.
  var omni_shadow_mode: int

  ## Overrides `Light3D.shadow_normal_bias` on `OmniLight3D`. Defaults to `1.0`.
  var shadow_normal_bias: float

  ## Shadows are rendered to a dual-paraboloid texture. Faster than `SHADOW_CUBE`, but lower-quality.
  const SHADOW_DUAL_PARABOLOID = 0

  ## Shadows are rendered to a cubemap. Slower than `SHADOW_DUAL_PARABOLOID`, but higher-quality.
  const SHADOW_CUBE = 1
