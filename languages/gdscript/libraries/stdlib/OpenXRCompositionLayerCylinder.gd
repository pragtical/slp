## An OpenXR composition layer that is rendered as an internal slice of a cylinder.
class OpenXRCompositionLayerCylinder extends OpenXRCompositionLayer:

  ## The aspect ratio of the slice. Used to set the height relative to the width.
  var aspect_ratio: float

  ## The central angle of the cylinder. Used to set the width.
  var central_angle: float

  ## The number of segments to use in the fallback mesh.
  var fallback_segments: int

  ## The radius of the cylinder.
  var radius: float
