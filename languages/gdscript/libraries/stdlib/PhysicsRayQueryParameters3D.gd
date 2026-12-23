## Provides parameters for `PhysicsDirectSpaceState3D.intersect_ray`.
class PhysicsRayQueryParameters3D extends RefCounted:

  ## Returns a new, pre-configured `PhysicsRayQueryParameters3D` object. Use it to quickly create query parameters using the most common options.
  static func create(from: Vector3, to: Vector3, collision_mask: int = 4294967295, exclude: RID[] = []) -> PhysicsRayQueryParameters3D: pass

  ## If `true`, the query will take `Area3D`s into account.
  var collide_with_areas: bool

  ## If `true`, the query will take `PhysicsBody3D`s into account.
  var collide_with_bodies: bool

  ## The physics layers the query will detect (as a bitmask). By default, all collision layers are detected. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## The list of object `RID`s that will be excluded from collisions. Use `CollisionObject3D.get_rid` to get the `RID` associated with a `CollisionObject3D`-derived node.
  var exclude: RID[]

  ## The starting point of the ray being queried for, in global coordinates.
  var from: Vector3

  ## If `true`, the query will hit back faces with concave polygon shapes with back face enabled or heightmap shapes.
  var hit_back_faces: bool

  ## If `true`, the query will detect a hit when starting inside shapes. In this case the collision normal will be `Vector3(0, 0, 0)`. Does not affect concave polygon shapes or heightmap shapes.
  var hit_from_inside: bool

  ## The ending point of the ray being queried for, in global coordinates.
  var to: Vector3
