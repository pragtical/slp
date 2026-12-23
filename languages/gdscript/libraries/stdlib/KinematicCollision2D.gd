## Holds collision data from the movement of a `PhysicsBody2D`.
class KinematicCollision2D extends RefCounted:

  ## Returns the collision angle according to `up_direction`, which is `Vector2.UP` by default. This value is always positive.
  func get_angle(up_direction: Vector2 = Vector2(0, -1)) -> float: pass

  ## Returns the colliding body's attached `Object`.
  func get_collider() -> Object: pass

  ## Returns the unique instance ID of the colliding body's attached `Object`. See `Object.get_instance_id`.
  func get_collider_id() -> int: pass

  ## Returns the colliding body's `RID` used by the `PhysicsServer2D`.
  func get_collider_rid() -> RID: pass

  ## Returns the colliding body's shape.
  func get_collider_shape() -> Object: pass

  ## Returns the colliding body's shape index. See `CollisionObject2D`.
  func get_collider_shape_index() -> int: pass

  ## Returns the colliding body's velocity.
  func get_collider_velocity() -> Vector2: pass

  ## Returns the colliding body's length of overlap along the collision normal.
  func get_depth() -> float: pass

  ## Returns the moving object's colliding shape.
  func get_local_shape() -> Object: pass

  ## Returns the colliding body's shape's normal at the point of collision.
  func get_normal() -> Vector2: pass

  ## Returns the point of collision in global coordinates.
  func get_position() -> Vector2: pass

  ## Returns the moving object's remaining movement vector.
  func get_remainder() -> Vector2: pass

  ## Returns the moving object's travel before collision.
  func get_travel() -> Vector2: pass
