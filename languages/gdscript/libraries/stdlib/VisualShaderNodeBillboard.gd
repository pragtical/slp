## A node that controls how the object faces the camera to be used within the visual shader graph.
class VisualShaderNodeBillboard extends VisualShaderNode:

  ## Controls how the object faces the camera.
  var billboard_type: int

  ## If `true`, the shader will keep the scale set for the mesh. Otherwise, the scale is lost when billboarding.
  var keep_scale: bool

  ## Billboarding is disabled and the node does nothing.
  const BILLBOARD_TYPE_DISABLED = 0

  ## A standard billboarding algorithm is enabled.
  const BILLBOARD_TYPE_ENABLED = 1

  ## A billboarding algorithm to rotate around Y-axis is enabled.
  const BILLBOARD_TYPE_FIXED_Y = 2

  ## A billboarding algorithm designed to use on particles is enabled.
  const BILLBOARD_TYPE_PARTICLES = 3

  ## Represents the size of the `BillboardType` enum.
  const BILLBOARD_TYPE_MAX = 4
