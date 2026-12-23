## A CSG Mesh shape that uses a mesh resource.
class CSGMesh3D extends CSGPrimitive3D:

  ## The `Material` used in drawing the CSG shape.
  var material: Material

  ## The `Mesh` resource to use as a CSG shape.
  var mesh: Mesh
