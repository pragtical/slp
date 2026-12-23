## A node that provides a polygon shape to a `CollisionObject2D` parent.
class CollisionPolygon2D extends Node2D:

  ## Collision build mode.
  var build_mode: int

  ## If `true`, no collisions will be detected. This property should be changed with `Object.set_deferred`.
  var disabled: bool

  ## If `true`, only edges that face up, relative to `CollisionPolygon2D`'s rotation, will collide with other objects.
  var one_way_collision: bool

  ## The direction used for one-way collision.
  var one_way_collision_direction: Vector2

  ## The margin used for one-way collision (in pixels). Higher values will make the shape thicker, and work better for colliders that enter the polygon at a high velocity.
  var one_way_collision_margin: float

  ## The polygon's list of vertices. Each point will be connected to the next, and the final point will be connected to the first.
  var polygon: PackedVector2Array

  ## Collisions will include the polygon and its contained area. In this mode the node has the same effect as several `ConvexPolygonShape2D` nodes, one for each convex shape in the convex decomposition of the polygon (but without the overhead of multiple nodes).
  const BUILD_SOLIDS = 0

  ## Collisions will only include the polygon edges. In this mode the node has the same effect as a single `ConcavePolygonShape2D` made of segments, with the restriction that each segment (after the first one) starts where the previous one ends, and the last one ends where the first one starts (forming a closed but hollow polygon).
  const BUILD_SEGMENTS = 1
