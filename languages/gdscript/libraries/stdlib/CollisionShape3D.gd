## A node that provides a `Shape3D` to a `CollisionObject3D` parent.
class CollisionShape3D extends Node3D:

  ## Sets the collision shape's shape to the addition of all its convexed `MeshInstance3D` siblings geometry.
  func make_convex_from_siblings() -> void: pass

  ## This method does nothing.
  func resource_changed(resource: Resource) -> void: pass

  ## The collision shape color that is displayed in the editor, or in the running project if Debug > Visible Collision Shapes is checked at the top of the editor.
  var debug_color: Color

  ## If `true`, when the shape is displayed, it will show a solid fill color in addition to its wireframe.
  var debug_fill: bool

  ## A disabled collision shape has no effect in the world. This property should be changed with `Object.set_deferred`.
  var disabled: bool

  ## The actual shape owned by this collision shape.
  var shape: Shape3D
