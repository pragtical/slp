## Provides parameters for `PhysicsDirectSpaceState3D.intersect_point`.
class PhysicsPointQueryParameters3D extends RefCounted:

  ## If `true`, the query will take `Area3D`s into account.
  var collide_with_areas: bool

  ## If `true`, the query will take `PhysicsBody3D`s into account.
  var collide_with_bodies: bool

  ## The physics layers the query will detect (as a bitmask). By default, all collision layers are detected. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## The list of object `RID`s that will be excluded from collisions. Use `CollisionObject3D.get_rid` to get the `RID` associated with a `CollisionObject3D`-derived node.
  var exclude: RID[]

  ## The position being queried for, in global coordinates.
  var position: Vector3
