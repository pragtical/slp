## A set of `AnimationRootNode`s placed on 2D coordinates, crossfading between the three adjacent ones. Used by `AnimationTree`.
class AnimationNodeBlendSpace2D extends AnimationRootNode:

  ## Adds a new point with `name` that represents a `node` at the position set by `pos`. You can insert it at a specific index using the `at_index` argument. If you use the default value for `at_index`, the point is inserted at the end of the blend points array.
  func add_blend_point(node: AnimationRootNode, pos: Vector2, at_index: int = -1, name: StringName = &"") -> void: pass

  ## Creates a new triangle using three points `x`, `y`, and `z`. Triangles can overlap. You can insert the triangle at a specific index using the `at_index` argument. If you use the default value for `at_index`, the point is inserted at the end of the blend points array.
  func add_triangle(x: int, y: int, z: int, at_index: int = -1) -> void: pass

  ## Returns the index of the blend point with the given `name`. Returns `-1` if no blend point with that name is found.
  func find_blend_point_by_name(name: StringName) -> int: pass

  ## Returns the number of points in the blend space.
  func get_blend_point_count() -> int: pass

  ## Returns the name of the blend point at index `point`.
  func get_blend_point_name(point: int) -> StringName: pass

  ## Returns the `AnimationRootNode` referenced by the point at index `point`.
  func get_blend_point_node(point: int) -> AnimationRootNode: pass

  ## Returns the position of the point at index `point`.
  func get_blend_point_position(point: int) -> Vector2: pass

  ## Returns the number of triangles in the blend space.
  func get_triangle_count() -> int: pass

  ## Returns the position of the point at index `point` in the triangle of index `triangle`.
  func get_triangle_point(triangle: int, point: int) -> int: pass

  ## Removes the point at index `point` from the blend space.
  func remove_blend_point(point: int) -> void: pass

  ## Removes the triangle at index `triangle` from the blend space.
  func remove_triangle(triangle: int) -> void: pass

  ## Swaps the blend points at indices `from_index` and `to_index`, exchanging their positions and properties.
  func reorder_blend_point(from_index: int, to_index: int) -> void: pass

  ## Sets the name of the blend point at index `point`. If the name conflicts with an existing point, a unique name will be generated automatically.
  func set_blend_point_name(point: int, name: StringName) -> void: pass

  ## Changes the `AnimationNode` referenced by the point at index `point`.
  func set_blend_point_node(point: int, node: AnimationRootNode) -> void: pass

  ## Updates the position of the point at index `point` in the blend space.
  func set_blend_point_position(point: int, pos: Vector2) -> void: pass

  ## Emitted every time the blend space's triangles are created, removed, or when one of their vertices changes position.
  signal triangles_updated()

  ## If `true`, the blend space is triangulated automatically. The mesh updates every time you add or remove points with `add_blend_point` and `remove_blend_point`.
  var auto_triangles: bool

  ## Controls the interpolation between animations.
  var blend_mode: int

  ## The cycle length in seconds used by `SYNC_MODE_CYCLIC_CONSTANT`. All animations are time-scaled so they complete one full cycle in this duration. Must be greater than `0` for cyclic sync to take effect.
  var cyclic_length: float

  ## The blend space's X and Y axes' upper limit for the points' position. See `add_blend_point`.
  var max_space: Vector2

  ## The blend space's X and Y axes' lower limit for the points' position. See `add_blend_point`.
  var min_space: Vector2

  ## Position increment to snap to when moving a point.
  var snap: Vector2

  ## If `true`, sync mode is enabled (equivalent to `SYNC_MODE_INDEPENDENT`). This property is kept for backward compatibility.
  var sync: bool

  ## Controls how animations are synced when blended. See `SyncMode` for available options.
  var sync_mode: int

  ## Name of the blend space's X axis.
  var x_label: String

  ## Name of the blend space's Y axis.
  var y_label: String

  ## The interpolation between animations is linear.
  const BLEND_MODE_INTERPOLATED = 0

  ## The blend space plays the animation of the animation node which blending position is closest to. Useful for frame-by-frame 2D animations.
  const BLEND_MODE_DISCRETE = 1

  ## Similar to `BLEND_MODE_DISCRETE`, but starts the new animation at the last animation's playback position.
  const BLEND_MODE_DISCRETE_CARRY = 2

  ## Inactive animations are frozen and do not advance.
  const SYNC_MODE_NONE = 0

  ## Inactive animations advance with a weight of `0`. This is equivalent to the previous `sync = true` behavior.
  const SYNC_MODE_INDEPENDENT = 1

  ## All animations are time-scaled so they stay in sync, with the cycle length dynamically computed from active blend weights. This is self-normalizing: a solo animation plays at normal speed.
  const SYNC_MODE_CYCLIC_MUTABLE = 2

  ## All animations are time-scaled so they complete one cycle in `cyclic_length` seconds, keeping them in sync regardless of their individual lengths.
  const SYNC_MODE_CYCLIC_CONSTANT = 3
