## Stores the result of a ray intersection query.
class PhysicsIntersectRayResult3D extends RefCounted:

  ## The colliding object.
  var collider: Object

  ## The face index at the intersection point.
  var collider_face_index: int

  ## The colliding object's ID.
  var collider_id: int

  ## The intersecting object's `RID`.
  var collider_rid: RID

  ## The shape index of the colliding shape.
  var collider_shape: int

  ## The object's surface normal at the intersection point, or `Vector3(0, 0, 0)` if the ray starts inside the shape and `PhysicsRayQueryParameters3D.hit_from_inside` is `true`.
  var normal: Vector3

  ## The intersection point.
  var position: Vector3
