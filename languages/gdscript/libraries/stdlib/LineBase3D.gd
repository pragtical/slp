## A base class to draw a 3D line in space.
class LineBase3D extends GeometryInstance3D:

  ## Align the line normal to the local Y axis of the line node.
  const MESH_ALIGNMENT_LOCAL = 0

  ## Align the normal of each section of the LineBase3D to face the camera.
  const MESH_ALIGNMENT_BILLBOARD = 1

  ## Represents the size of the `MeshAlignment` enum.
  const MESH_ALIGNMENT_MAX = 2

  ## Assign UVs from `0` to `1` across the length of the line.
  const TILING_MODE_STRETCH = 0

  ## Assign UVs from `0` to current length, across the length of the line.
  const TILING_MODE_TILE = 1

  ## Represents the size of the `TilingMode` enum.
  const TILING_MAX = 2

  ## Assign a built-in mix material to the line.
  const MATERIAL_MODE_MIX = 0

  ## Assign a built-in additive material to the line.
  const MATERIAL_MODE_ADD = 1

  ## Assign a custom material to the line.
  const MATERIAL_MODE_CUSTOM = 2

  ## Represents the size of the `MaterialMode` enum.
  const MATERIAL_MODE_MAX = 3
