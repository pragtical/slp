## A node that provides a `Shape2D` to a `CollisionObject2D` parent.
class CollisionShape2D extends Node2D:

  ## The collision shape color that is displayed in the editor, or in the running project if Debug > Visible Collision Shapes is checked at the top of the editor.
  var debug_color: Color

  ## A disabled collision shape has no effect in the world. This property should be changed with `Object.set_deferred`.
  var disabled: bool

  ## Sets whether this collision shape should only detect collision on one side (top or bottom).
  var one_way_collision: bool

  ## The direction used for one-way collision.
  var one_way_collision_direction: Vector2

  ## The margin used for one-way collision (in pixels). Higher values will make the shape thicker, and work better for colliders that enter the shape at a high velocity.
  var one_way_collision_margin: float

  ## The actual shape owned by this collision shape.
  var shape: Shape2D
