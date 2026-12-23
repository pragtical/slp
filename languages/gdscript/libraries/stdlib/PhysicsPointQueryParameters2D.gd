## Provides parameters for `PhysicsDirectSpaceState2D.intersect_point`.
class PhysicsPointQueryParameters2D extends RefCounted:

  ## If different from `0`, restricts the query to a specific canvas layer specified by its instance ID. See `Object.get_instance_id`.
  var canvas_instance_id: int

  ## If `true`, the query will take `Area2D`s into account.
  var collide_with_areas: bool

  ## If `true`, the query will take `PhysicsBody2D`s into account.
  var collide_with_bodies: bool

  ## The physics layers the query will detect (as a bitmask). By default, all collision layers are detected. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## The list of object `RID`s that will be excluded from collisions. Use `CollisionObject2D.get_rid` to get the `RID` associated with a `CollisionObject2D`-derived node.
  var exclude: RID[]

  ## The position being queried for, in global coordinates.
  var position: Vector2
