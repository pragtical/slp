## Class representing a prism-shaped `PrimitiveMesh`.
class PrismMesh extends PrimitiveMesh:

  ## Displacement of the upper edge along the X axis. 0.0 positions edge straight above the bottom-left edge.
  var left_to_right: float

  ## Size of the prism.
  var size: Vector3

  ## Number of added edge loops along the Z axis.
  var subdivide_depth: int

  ## Number of added edge loops along the Y axis.
  var subdivide_height: int

  ## Number of added edge loops along the X axis.
  var subdivide_width: int
