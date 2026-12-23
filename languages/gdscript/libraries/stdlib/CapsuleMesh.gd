## Class representing a capsule-shaped `PrimitiveMesh`.
class CapsuleMesh extends PrimitiveMesh:

  ## Total height of the capsule mesh (including the hemispherical ends).
  var height: float

  ## Number of radial segments on the capsule mesh.
  var radial_segments: int

  ## Radius of the capsule mesh.
  var radius: float

  ## Number of rings along the height of the capsule.
  var rings: int
