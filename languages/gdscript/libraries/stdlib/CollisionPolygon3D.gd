## A node that provides a thickened polygon shape (a prism) to a `CollisionObject3D` parent.
class CollisionPolygon3D extends Node3D:

  ## The collision shape color that is displayed in the editor, or in the running project if Debug > Visible Collision Shapes is checked at the top of the editor.
  var debug_color: Color

  ## If `true`, when the shape is displayed, it will show a solid fill color in addition to its wireframe.
  var debug_fill: bool

  ## Length that the resulting collision extends in either direction perpendicular to its 2D polygon.
  var depth: float

  ## If `true`, no collision will be produced. This property should be changed with `Object.set_deferred`.
  var disabled: bool

  ## The collision margin for the generated `Shape3D`. See `Shape3D.margin` for more details.
  var margin: float

  ## Array of vertices which define the 2D polygon in the local XY plane.
  var polygon: PackedVector2Array
