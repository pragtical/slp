## Class representing a spherical `PrimitiveMesh`.
class SphereMesh extends PrimitiveMesh:

  ## Full height of the sphere.
  var height: float

  ## If `true`, a hemisphere is created rather than a full sphere.
  var is_hemisphere: bool

  ## Number of radial segments on the sphere.
  var radial_segments: int

  ## Radius of sphere.
  var radius: float

  ## Number of segments along the height of the sphere.
  var rings: int
