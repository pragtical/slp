## A node to draw lines behind moving objects.
class Trail3D extends LineBase3D:

  ## Clears the trail.
  func clear() -> void: pass

  ## Returns the current length of the trail.
  func get_current_length() -> float: pass

  ## The color of the trail.
  var color: Color

  ## The color gradient over the trail length.
  var color_gradient: Gradient

  ## If `true`, the trail will generate new points from its head.
  var emitting: bool

  ## The lifetime of the trail when `limit_mode` is `LIMIT_MODE_LIFETIME`.
  var lifetime: float

  ## Whether to limit the trail by lifetime or length.
  var limit_mode: int

  ## The material to assign to the trail mesh when `material_mode` is `LineBase3D.MATERIAL_MODE_CUSTOM`.
  var material: ShaderMaterial

  ## The material mode for the trail.
  var material_mode: int

  ## The maximum length of the trail when `limit_mode` is `LIMIT_MODE_MAX_LENGTH`.
  var max_length: float

  ## Alignment of the trail. Possible options are `LineBase3D.MESH_ALIGNMENT_LOCAL` for a 3D line, and `LineBase3D.MESH_ALIGNMENT_BILLBOARD` for a billboarded line.
  var mesh_alignment: int

  ## Minimum required distance before adding a new section.
  var min_section_length: float

  ## If `true`, pins the UVs to their positions in space.
  var pin_uv: bool

  ## How to tile the UVs across the length of the trail.
  var tiling_mode: int

  ## UV multiplier across the length of the trail.
  var tiling_multiplier: float

  ## Width of the trail.
  var width: float

  ## Width across the length of the trail.
  var width_curve: Curve

  ## Limit the trail length in time.
  const LIMIT_MODE_LIFETIME = 0

  ## Limit the trail length in size.
  const LIMIT_MODE_MAX_LENGTH = 1

  ## Represents the size of the `LimitMode` enum.
  const LIMIT_MODE_MAX = 2
