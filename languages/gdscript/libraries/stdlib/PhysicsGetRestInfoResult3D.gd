## Stores the nearest collision information of a shape query.
class PhysicsGetRestInfoResult3D extends RefCounted:

  ## The colliding object's ID.
  var collider_id: int

  ## The intersecting object's `RID`.
  var collider_rid: RID

  ## The shape index of the colliding shape.
  var collider_shape: int

  ## The colliding object's velocity `Vector3`. If the object is an `Area3D`, the result is `(0, 0, 0)`.
  var collider_velocity: Vector3

  ## The collision normal of the query shape at the intersection point, pointing away from the intersecting object.
  var normal: Vector3

  ## The intersection point.
  var point: Vector3
