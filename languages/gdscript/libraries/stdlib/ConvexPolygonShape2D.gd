## A 2D convex polygon shape used for physics collision.
class ConvexPolygonShape2D extends Shape2D:

  ## Based on the set of points provided, this assigns the `points` property using the convex hull algorithm, removing all unneeded points. See `Geometry2D.convex_hull` for details.
  func set_point_cloud(point_cloud: PackedVector2Array) -> void: pass

  ## The polygon's list of vertices that form a convex hull. Can be in either clockwise or counterclockwise order.
  var points: PackedVector2Array
