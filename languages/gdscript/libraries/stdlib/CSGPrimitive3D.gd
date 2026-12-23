## Base class for CSG primitives.
class CSGPrimitive3D extends CSGShape3D:

  ## If set, the order of the vertices in each triangle are reversed resulting in the backside of the mesh being drawn.
  var flip_faces: bool
