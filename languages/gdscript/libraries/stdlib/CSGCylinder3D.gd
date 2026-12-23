## A CSG Cylinder shape.
class CSGCylinder3D extends CSGPrimitive3D:

  ## If `true` a cone is created, the `radius` will only apply to one side.
  var cone: bool

  ## The height of the cylinder.
  var height: float

  ## The material used to render the cylinder.
  var material: Material

  ## The radius of the cylinder.
  var radius: float

  ## The number of sides of the cylinder, the higher this number the more detail there will be in the cylinder.
  var sides: int

  ## If `true` the normals of the cylinder are set to give a smooth effect making the cylinder seem rounded. If `false` the cylinder will have a flat shaded look.
  var smooth_faces: bool
