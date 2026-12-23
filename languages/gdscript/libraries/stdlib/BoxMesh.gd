## Generate an axis-aligned box `PrimitiveMesh`.
class BoxMesh extends PrimitiveMesh:

  ## The box's width, height and depth.
  var size: Vector3

  ## Number of extra edge loops inserted along the Z axis.
  var subdivide_depth: int

  ## Number of extra edge loops inserted along the Y axis.
  var subdivide_height: int

  ## Number of extra edge loops inserted along the X axis.
  var subdivide_width: int
