## Camera settings in an easy to use format.
class CameraAttributesPractical extends CameraAttributes:

  ## The maximum sensitivity (in ISO) used when calculating auto exposure. When calculating scene average luminance, color values will be clamped to at least this value. This limits the auto-exposure from exposing below a certain brightness, resulting in a cut off point where the scene will remain bright.
  var auto_exposure_max_sensitivity: float

  ## The minimum sensitivity (in ISO) used when calculating auto exposure. When calculating scene average luminance, color values will be clamped to at least this value. This limits the auto-exposure from exposing above a certain brightness, resulting in a cut off point where the scene will remain dark.
  var auto_exposure_min_sensitivity: float

  ## Sets the maximum amount of blur. When using physically-based blur amounts, will instead act as a multiplier. High values lead to an increased amount of blurriness, but can be much more expensive to calculate. It is best to keep this as low as possible for a given art style.
  var dof_blur_amount: float

  ## Objects further from the `Camera3D` by this amount will be blurred by the depth of field effect. Measured in meters.
  var dof_blur_far_distance: float

  ## Enables depth of field blur for objects further than `dof_blur_far_distance`. Strength of blur is controlled by `dof_blur_amount` and modulated by `dof_blur_far_transition`.
  var dof_blur_far_enabled: bool

  ## When positive, distance over which (starting from `dof_blur_far_distance`) blur effect will scale from 0 to `dof_blur_amount`. When negative, uses physically-based scaling so depth of field effect will scale from 0 at `dof_blur_far_distance` and will increase in a physically accurate way as objects get further from the `Camera3D`.
  var dof_blur_far_transition: float

  ## Objects closer from the `Camera3D` by this amount will be blurred by the depth of field effect. Measured in meters.
  var dof_blur_near_distance: float

  ## Enables depth of field blur for objects closer than `dof_blur_near_distance`. Strength of blur is controlled by `dof_blur_amount` and modulated by `dof_blur_near_transition`.
  var dof_blur_near_enabled: bool

  ## When positive, distance over which blur effect will scale from 0 to `dof_blur_amount`, ending at `dof_blur_near_distance`. When negative, uses physically-based scaling so depth of field effect will scale from 0 at `dof_blur_near_distance` and will increase in a physically accurate way as objects get closer to the `Camera3D`.
  var dof_blur_near_transition: float
