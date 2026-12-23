## Abstract base class for 2D shapes used for physics collision.
class Shape2D extends Resource:

  ## Returns `true` if this shape is colliding with another.
  func collide(local_xform: Transform2D, with_shape: Shape2D, shape_xform: Transform2D) -> bool: pass

  ## Returns a list of contact point pairs where this shape touches another.
  func collide_and_get_contacts(local_xform: Transform2D, with_shape: Shape2D, shape_xform: Transform2D) -> PackedVector2Array: pass

  ## Returns whether this shape would collide with another, if a given movement was applied.
  func collide_with_motion(local_xform: Transform2D, local_motion: Vector2, with_shape: Shape2D, shape_xform: Transform2D, shape_motion: Vector2) -> bool: pass

  ## Returns a list of contact point pairs where this shape would touch another, if a given movement was applied.
  func collide_with_motion_and_get_contacts(local_xform: Transform2D, local_motion: Vector2, with_shape: Shape2D, shape_xform: Transform2D, shape_motion: Vector2) -> PackedVector2Array: pass

  ## Draws a solid shape onto a `CanvasItem` with the `RenderingServer` API filled with the specified `color`. The exact drawing method is specific for each shape and cannot be configured.
  func draw(canvas_item: RID, color: Color) -> void: pass

  ## Returns a `Rect2` representing the shapes boundary.
  func get_rect() -> Rect2: pass

  ## The shape's custom solver bias. Defines how much bodies react to enforce contact separation when this shape is involved.
  var custom_solver_bias: float
