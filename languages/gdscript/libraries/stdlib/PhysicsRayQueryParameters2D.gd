## Provides parameters for `PhysicsDirectSpaceState2D.intersect_ray`.
class PhysicsRayQueryParameters2D extends RefCounted:

  ## Returns a new, pre-configured `PhysicsRayQueryParameters2D` object. Use it to quickly create query parameters using the most common options.
  static func create(from: Vector2, to: Vector2, collision_mask: int = 4294967295, exclude: RID[] = []) -> PhysicsRayQueryParameters2D: pass

  ## If `true`, the query will take `Area2D`s into account.
  var collide_with_areas: bool

  ## If `true`, the query will take `PhysicsBody2D`s into account.
  var collide_with_bodies: bool

  ## The physics layers the query will detect (as a bitmask). By default, all collision layers are detected. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## The list of object `RID`s that will be excluded from collisions. Use `CollisionObject2D.get_rid` to get the `RID` associated with a `CollisionObject2D`-derived node.
  var exclude: RID[]

  ## The starting point of the ray being queried for, in global coordinates.
  var from: Vector2

  ## If `true`, the query will detect a hit when starting inside shapes. In this case the collision normal will be `Vector2(0, 0)`. Does not affect concave polygon shapes.
  var hit_from_inside: bool

  ## The ending point of the ray being queried for, in global coordinates.
  var to: Vector2
