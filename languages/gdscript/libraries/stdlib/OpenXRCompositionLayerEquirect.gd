## An OpenXR composition layer that is rendered as an internal slice of a sphere.
class OpenXRCompositionLayerEquirect extends OpenXRCompositionLayer:

  ## The central horizontal angle of the sphere. Used to set the width.
  var central_horizontal_angle: float

  ## The number of segments to use in the fallback mesh.
  var fallback_segments: int

  ## The lower vertical angle of the sphere. Used (together with `upper_vertical_angle`) to set the height.
  var lower_vertical_angle: float

  ## The radius of the sphere.
  var radius: float

  ## The upper vertical angle of the sphere. Used (together with `lower_vertical_angle`) to set the height.
  var upper_vertical_angle: float
