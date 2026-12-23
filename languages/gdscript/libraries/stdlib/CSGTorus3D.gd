## A CSG Torus shape.
class CSGTorus3D extends CSGPrimitive3D:

  ## The inner radius of the torus.
  var inner_radius: float

  ## The material used to render the torus.
  var material: Material

  ## The outer radius of the torus.
  var outer_radius: float

  ## The number of edges each ring of the torus is constructed of.
  var ring_sides: int

  ## The number of slices the torus is constructed of.
  var sides: int

  ## If `true` the normals of the torus are set to give a smooth effect making the torus seem rounded. If `false` the torus will have a flat shaded look.
  var smooth_faces: bool
