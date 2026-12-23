## A `SkeletonModifier3D` for aligning bones along a `Path3D`.
class SplineIK3D extends ChainIK3D:

  ## Returns the node path of the `Path3D` which is describing the path.
  func get_path_3d(index: int) -> NodePath: pass

  ## Returns the tilt interpolation method used between the root bone and the start point of the `Curve3D` when they are apart. See also `set_tilt_fade_in`.
  func get_tilt_fade_in(index: int) -> int: pass

  ## Returns the tilt interpolation method used between the end bone and the end point of the `Curve3D` when they are apart. See also `set_tilt_fade_out`.
  func get_tilt_fade_out(index: int) -> int: pass

  ## Returns if the tilt property of the `Curve3D` affects the bone twist.
  func is_tilt_enabled(index: int) -> bool: pass

  ## Sets the node path of the `Path3D` which is describing the path.
  func set_path_3d(index: int, path_3d: NodePath) -> void: pass

  ## Sets if the tilt property of the `Curve3D` should affect the bone twist.
  func set_tilt_enabled(index: int, enabled: bool) -> void: pass

  ## If `size` is greater than `0`, the tilt is interpolated between `size` start bones from the start point of the `Curve3D` when they are apart.
  func set_tilt_fade_in(index: int, size: int) -> void: pass

  ## If `size` is greater than `0`, the tilt is interpolated between `size` end bones from the end point of the `Curve3D` when they are apart.
  func set_tilt_fade_out(index: int, size: int) -> void: pass

  ## The number of settings.
  var setting_count: int
