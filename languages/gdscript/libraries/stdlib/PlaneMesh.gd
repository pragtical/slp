## Class representing a planar `PrimitiveMesh`.
class PlaneMesh extends PrimitiveMesh:

  ## Offset of the generated plane. Useful for particles.
  var center_offset: Vector3

  ## Direction that the `PlaneMesh` is facing.
  var orientation: int

  ## Size of the generated plane.
  var size: Vector2

  ## Number of subdivision along the Z axis.
  var subdivide_depth: int

  ## Number of subdivision along the X axis.
  var subdivide_width: int

  ## `PlaneMesh` will face the positive X-axis.
  const FACE_X = 0

  ## `PlaneMesh` will face the positive Y-axis. This matches the behavior of the `PlaneMesh` in Godot 3.x.
  const FACE_Y = 1

  ## `PlaneMesh` will face the positive Z-axis. This matches the behavior of the QuadMesh in Godot 3.x.
  const FACE_Z = 2
