## Provides methods for some common 2D geometric operations.
class Geometry2D extends Object:

  ## Returns the [url=https://en.wikipedia.org/wiki/Bresenham%27s_line_algorithm]Bresenham line[/url] between the `from` and `to` points. A Bresenham line is a series of pixels that draws a line and is always 1-pixel thick on every row and column of the drawing (never more, never less).
  func bresenham_line(from: Vector2i, to: Vector2i) -> Vector2i[]: pass

  ## Clips `polygon_a` against `polygon_b` and returns an array of clipped polygons. This performs `OPERATION_DIFFERENCE` between polygons. Returns an empty array if `polygon_b` completely overlaps `polygon_a`.
  func clip_polygons(polygon_a: PackedVector2Array, polygon_b: PackedVector2Array) -> PackedVector2Array[]: pass

  ## Clips `polyline` against `polygon` and returns an array of clipped polylines. This performs `OPERATION_DIFFERENCE` between the polyline and the polygon. This operation can be thought of as cutting a line with a closed shape.
  func clip_polyline_with_polygon(polyline: PackedVector2Array, polygon: PackedVector2Array) -> PackedVector2Array[]: pass

  ## Given an array of `Vector2`s, returns the convex hull as a list of points in counterclockwise order. The last point is the same as the first one.
  func convex_hull(points: PackedVector2Array) -> PackedVector2Array: pass

  ## Decomposes the `polygon` into multiple convex hulls and returns an array of `PackedVector2Array`.
  func decompose_polygon_in_convex(polygon: PackedVector2Array) -> PackedVector2Array[]: pass

  ## Mutually excludes common area defined by intersection of `polygon_a` and `polygon_b` (see `intersect_polygons`) and returns an array of excluded polygons. This performs `OPERATION_XOR` between polygons. In other words, returns all but common area between polygons.
  func exclude_polygons(polygon_a: PackedVector2Array, polygon_b: PackedVector2Array) -> PackedVector2Array[]: pass

  ## Returns the 2D point on the 2D segment (`s1`, `s2`) that is closest to `point`. The returned point will always be inside the specified segment.
  func get_closest_point_to_segment(point: Vector2, s1: Vector2, s2: Vector2) -> Vector2: pass

  ## Returns the 2D point on the 2D line defined by (`s1`, `s2`) that is closest to `point`. The returned point can be inside the segment (`s1`, `s2`) or outside of it, i.e. somewhere on the line extending from the segment.
  func get_closest_point_to_segment_uncapped(point: Vector2, s1: Vector2, s2: Vector2) -> Vector2: pass

  ## Given the two 2D segments (`p1`, `q1`) and (`p2`, `q2`), finds those two points on the two segments that are closest to each other. Returns a `PackedVector2Array` that contains this point on (`p1`, `q1`) as well the accompanying point on (`p2`, `q2`).
  func get_closest_points_between_segments(p1: Vector2, q1: Vector2, p2: Vector2, q2: Vector2) -> PackedVector2Array: pass

  ## Intersects `polygon_a` with `polygon_b` and returns an array of intersected polygons. This performs `OPERATION_INTERSECTION` between polygons. In other words, returns common area shared by polygons. Returns an empty array if no intersection occurs.
  func intersect_polygons(polygon_a: PackedVector2Array, polygon_b: PackedVector2Array) -> PackedVector2Array[]: pass

  ## Intersects `polyline` with `polygon` and returns an array of intersected polylines. This performs `OPERATION_INTERSECTION` between the polyline and the polygon. This operation can be thought of as chopping a line with a closed shape.
  func intersect_polyline_with_polygon(polyline: PackedVector2Array, polygon: PackedVector2Array) -> PackedVector2Array[]: pass

  ## Returns `true` if `point` is inside the circle or if it's located exactly on the circle's boundary, otherwise returns `false`.
  func is_point_in_circle(point: Vector2, circle_position: Vector2, circle_radius: float) -> bool: pass

  ## Returns `true` if `point` is inside `polygon` or if it's located exactly on polygon's boundary, otherwise returns `false`.
  func is_point_in_polygon(point: Vector2, polygon: PackedVector2Array) -> bool: pass

  ## Returns `true` if `polygon`'s vertices are ordered in clockwise order, otherwise returns `false`.
  func is_polygon_clockwise(polygon: PackedVector2Array) -> bool: pass

  ## Returns the point of intersection between the two lines (`from_a`, `dir_a`) and (`from_b`, `dir_b`). Returns a `Vector2`, or `null` if the lines are parallel.
  func line_intersects_line(from_a: Vector2, dir_a: Vector2, from_b: Vector2, dir_b: Vector2) -> Variant: pass

  ## Given an array of `Vector2`s representing tiles, builds an atlas. The returned dictionary has two keys: `points` is a `PackedVector2Array` that specifies the positions of each tile, `size` contains the overall size of the whole atlas as `Vector2i`.
  func make_atlas(sizes: PackedVector2Array) -> Dictionary: pass

  ## Merges (combines) `polygon_a` and `polygon_b` and returns an array of merged polygons. This performs `OPERATION_UNION` between polygons.
  func merge_polygons(polygon_a: PackedVector2Array, polygon_b: PackedVector2Array) -> PackedVector2Array[]: pass

  ## Inflates or deflates `polygon` by `delta` units (pixels). If `delta` is positive, makes the polygon grow outward. If `delta` is negative, shrinks the polygon inward. Returns an array of polygons because inflating/deflating may result in multiple discrete polygons. Returns an empty array if `delta` is negative and the absolute value of it approximately exceeds the minimum bounding rectangle dimensions of the polygon.
  func offset_polygon(polygon: PackedVector2Array, delta: float, join_type: int = 0) -> PackedVector2Array[]: pass

  ## Inflates or deflates `polyline` by `delta` units (pixels), producing polygons. If `delta` is positive, makes the polyline grow outward. Returns an array of polygons because inflating/deflating may result in multiple discrete polygons. If `delta` is negative, returns an empty array.
  func offset_polyline(polyline: PackedVector2Array, delta: float, join_type: int = 0, end_type: int = 3) -> PackedVector2Array[]: pass

  ## Returns if `point` is inside the triangle specified by `a`, `b` and `c`.
  func point_is_inside_triangle(point: Vector2, a: Vector2, b: Vector2, c: Vector2) -> bool: pass

  ## Given the 2D segment (`segment_from`, `segment_to`), returns the position on the segment (as a number between 0 and 1) at which the segment hits the circle that is located at position `circle_position` and has radius `circle_radius`. If the segment does not intersect the circle, -1 is returned (this is also the case if the line extending the segment would intersect the circle, but the segment does not).
  func segment_intersects_circle(segment_from: Vector2, segment_to: Vector2, circle_position: Vector2, circle_radius: float) -> float: pass

  ## Checks if two line segments intersect, with line `a` between `from_a` and `to_a` and line `b` between `from_b` and `to_b`. If the line segments intersect, the point of intersection is returned as a `Vector2`. If no intersection takes place, `null` is returned.
  func segment_intersects_segment(from_a: Vector2, to_a: Vector2, from_b: Vector2, to_b: Vector2) -> Variant: pass

  ## Triangulates the area specified by discrete set of `points` such that no point is inside the circumcircle of any resulting triangle. Returns a `PackedInt32Array` where each triangle consists of three consecutive point indices into `points` (i.e. the returned array will have `n * 3` elements, with `n` being the number of found triangles). If the triangulation did not succeed, an empty `PackedInt32Array` is returned.
  func triangulate_delaunay(points: PackedVector2Array) -> PackedInt32Array: pass

  ## Triangulates the polygon specified by the points in `polygon`. Returns a `PackedInt32Array` where each triangle consists of three consecutive point indices into `polygon` (i.e. the returned array will have `n * 3` elements, with `n` being the number of found triangles). Output triangles will always be counter clockwise, and the contour will be flipped if it's clockwise. If the triangulation did not succeed, an empty `PackedInt32Array` is returned.
  func triangulate_polygon(polygon: PackedVector2Array) -> PackedInt32Array: pass

  ## Create regions where either subject or clip polygons (or both) are filled.
  const OPERATION_UNION = 0

  ## Create regions where subject polygons are filled except where clip polygons are filled.
  const OPERATION_DIFFERENCE = 1

  ## Create regions where both subject and clip polygons are filled.
  const OPERATION_INTERSECTION = 2

  ## Create regions where either subject or clip polygons are filled but not where both are filled.
  const OPERATION_XOR = 3

  ## Squaring is applied uniformally at all convex edge joins at `1 * delta`.
  const JOIN_SQUARE = 0

  ## While flattened paths can never perfectly trace an arc, they are approximated by a series of arc chords.
  const JOIN_ROUND = 1

  ## There's a necessary limit to mitered joins since offsetting edges that join at very acute angles will produce excessively long and narrow "spikes". For any given edge join, when miter offsetting would exceed that maximum distance, "square" joining is applied.
  const JOIN_MITER = 2

  ## Endpoints are joined using the `PolyJoinType` value and the path filled as a polygon.
  const END_POLYGON = 0

  ## Endpoints are joined using the `PolyJoinType` value and the path filled as a polyline.
  const END_JOINED = 1

  ## Endpoints are squared off with no extension.
  const END_BUTT = 2

  ## Endpoints are squared off and extended by `delta` units.
  const END_SQUARE = 3

  ## Endpoints are rounded off and extended by `delta` units.
  const END_ROUND = 4
