## A CSG Sphere shape.
class CSGSphere3D extends CSGPrimitive3D:

  ## The material used to render the sphere.
  var material: Material

  ## Number of vertical slices for the sphere.
  var radial_segments: int

  ## Radius of the sphere.
  var radius: float

  ## Number of horizontal slices for the sphere.
  var rings: int

  ## If `true` the normals of the sphere are set to give a smooth effect making the sphere seem rounded. If `false` the sphere will have a flat shaded look.
  var smooth_faces: bool
