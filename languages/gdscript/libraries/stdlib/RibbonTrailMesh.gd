## Represents a straight ribbon-shaped `PrimitiveMesh` with variable width.
class RibbonTrailMesh extends PrimitiveMesh:

  ## Determines the size of the ribbon along its length. The size of a particular section segment is obtained by multiplying the baseline `size` by the value of this curve at the given distance. For values smaller than `0`, the faces will be inverted. Should be a unit `Curve`.
  var curve: Curve

  ## The length of a section of the ribbon.
  var section_length: float

  ## The number of segments in a section. The `curve` is sampled on each segment to determine its size. Higher values result in a more detailed ribbon at the cost of performance.
  var section_segments: int

  ## The total number of sections on the ribbon.
  var sections: int

  ## Determines the shape of the ribbon.
  var shape: int

  ## The baseline size of the ribbon. The size of a particular section segment is obtained by multiplying this size by the value of the `curve` at the given distance.
  var size: float

  ## Gives the mesh a single flat face.
  const SHAPE_FLAT = 0

  ## Gives the mesh two perpendicular flat faces, making a cross shape.
  const SHAPE_CROSS = 1
