## A set of `AnimationRootNode`s placed on a virtual axis, crossfading between the two adjacent ones. Used by `AnimationTree`.
class AnimationNodeBlendSpace1D extends AnimationRootNode:

  ## Adds a new point with `name` that represents a `node` on the virtual axis at a given position set by `pos`. You can insert it at a specific index using the `at_index` argument. If you use the default value for `at_index`, the point is inserted at the end of the blend points array.
  func add_blend_point(node: AnimationRootNode, pos: float, at_index: int = -1, name: StringName = &"") -> void: pass

  ## Returns the index of the blend point with the given `name`. Returns `-1` if no blend point with that name is found.
  func find_blend_point_by_name(name: StringName) -> int: pass

  ## Returns the number of points on the blend axis.
  func get_blend_point_count() -> int: pass

  ## Returns the name of the blend point at index `point`.
  func get_blend_point_name(point: int) -> StringName: pass

  ## Returns the `AnimationNode` referenced by the point at index `point`.
  func get_blend_point_node(point: int) -> AnimationRootNode: pass

  ## Returns the position of the point at index `point`.
  func get_blend_point_position(point: int) -> float: pass

  ## Removes the point at index `point` from the blend axis.
  func remove_blend_point(point: int) -> void: pass

  ## Swaps the blend points at indices `from_index` and `to_index`, exchanging their positions and properties.
  func reorder_blend_point(from_index: int, to_index: int) -> void: pass

  ## Sets the name of the blend point at index `point`. If the name conflicts with an existing point, a unique name will be generated automatically.
  func set_blend_point_name(point: int, name: StringName) -> void: pass

  ## Changes the `AnimationNode` referenced by the point at index `point`.
  func set_blend_point_node(point: int, node: AnimationRootNode) -> void: pass

  ## Updates the position of the point at index `point` on the blend axis.
  func set_blend_point_position(point: int, pos: float) -> void: pass

  ## Controls the interpolation between animations.
  var blend_mode: int

  ## The cycle length in seconds used by `SYNC_MODE_CYCLIC_CONSTANT`. All animations are time-scaled so they complete one full cycle in this duration. Must be greater than `0` for cyclic sync to take effect.
  var cyclic_length: float

  ## The blend space's axis's upper limit for the points' position. See `add_blend_point`.
  var max_space: float

  ## The blend space's axis's lower limit for the points' position. See `add_blend_point`.
  var min_space: float

  ## Position increment to snap to when moving a point on the axis.
  var snap: float

  ## If `true`, sync mode is enabled (equivalent to `SYNC_MODE_INDEPENDENT`). This property is kept for backward compatibility.
  var sync: bool

  ## Controls how animations are synced when blended. See `SyncMode` for available options.
  var sync_mode: int

  ## Label of the virtual axis of the blend space.
  var value_label: String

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
