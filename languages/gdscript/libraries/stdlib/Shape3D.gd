## Abstract base class for 3D shapes used for physics collision.
class Shape3D extends Resource:

  ## Returns the `ArrayMesh` used to draw the debug collision for this `Shape3D`.
  func get_debug_mesh() -> ArrayMesh: pass

  ## The shape's custom solver bias. Defines how much bodies react to enforce contact separation when this shape is involved.
  var custom_solver_bias: float

  ## The collision margin for the shape. This is not used in Godot Physics.
  var margin: float
