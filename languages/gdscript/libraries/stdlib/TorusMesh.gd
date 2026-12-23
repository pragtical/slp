## Class representing a torus `PrimitiveMesh`.
class TorusMesh extends PrimitiveMesh:

  ## The inner radius of the torus.
  var inner_radius: float

  ## The outer radius of the torus.
  var outer_radius: float

  ## The number of edges each ring of the torus is constructed of.
  var ring_segments: int

  ## The number of slices the torus is constructed of.
  var rings: int
