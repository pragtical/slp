## Provides parameters for `PhysicsDirectSpaceState2D`'s methods.
class PhysicsShapeQueryParameters2D extends RefCounted:

  ## If `true`, the query will take `Area2D`s into account.
  var collide_with_areas: bool

  ## If `true`, the query will take `PhysicsBody2D`s into account.
  var collide_with_bodies: bool

  ## The physics layers the query will detect (as a bitmask). By default, all collision layers are detected. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## The list of object `RID`s that will be excluded from collisions. Use `CollisionObject2D.get_rid` to get the `RID` associated with a `CollisionObject2D`-derived node.
  var exclude: RID[]

  ## The collision margin for the shape.
  var margin: float

  ## The motion of the shape being queried for.
  var motion: Vector2

  ## The `Shape2D` that will be used for collision/intersection queries. This stores the actual reference which avoids the shape to be released while being used for queries, so always prefer using this over `shape_rid`.
  var shape: Resource

  ## The queried shape's `RID` that will be used for collision/intersection queries. Use this over `shape` if you want to optimize for performance using the Servers API:
  var shape_rid: RID

  ## The queried shape's transform matrix.
  var transform: Transform2D
