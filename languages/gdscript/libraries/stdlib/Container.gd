## Base class for all GUI containers.
class Container extends Control:

  ## Implement to return a list of allowed horizontal `Control.SizeFlags` for child nodes. This doesn't technically prevent the usages of any other size flags, if your implementation requires that. This only limits the options available to the user in the Inspector dock.
  func _get_allowed_size_flags_horizontal() -> PackedInt32Array: pass

  ## Implement to return a list of allowed vertical `Control.SizeFlags` for child nodes. This doesn't technically prevent the usages of any other size flags, if your implementation requires that. This only limits the options available to the user in the Inspector dock.
  func _get_allowed_size_flags_vertical() -> PackedInt32Array: pass

  ## Fit a child control in a given rect. This is mainly a helper for creating custom container classes.
  func fit_child_in_rect(child: Control, rect: Rect2) -> void: pass

  ## Queue resort of the contained children. This is called automatically anyway, but can be called upon request.
  func queue_sort() -> void: pass

  ## Emitted when children are going to be sorted.
  signal pre_sort_children()

  ## Emitted when sorting the children is needed.
  signal sort_children()

  ## If `true`, this container is marked as a region for accessibility. Use `Control.accessibility_name` to give the region a descriptive name. Screen readers can navigate between regions using landmark navigation.
  var accessibility_region: bool

  ## Overrides `Control.mouse_filter` on `Container`. Defaults to `1`.
  var mouse_filter: int

  ## Overrides `Control.propagate_maximum_size` on `Container`. Defaults to `true`.
  var propagate_maximum_size: bool

  ## Notification just before children are going to be sorted, in case there's something to process beforehand.
  const NOTIFICATION_PRE_SORT_CHILDREN = 50

  ## Notification for when sorting the children, it must be obeyed immediately.
  const NOTIFICATION_SORT_CHILDREN = 51
