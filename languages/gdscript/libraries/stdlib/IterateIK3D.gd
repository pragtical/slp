## A `SkeletonModifier3D` to approach the goal by repeating small rotations.
class IterateIK3D extends ChainIK3D:

  ## Returns the joint limitation at `joint` in the bone chain's joint list.
  func get_joint_limitation(index: int, joint: int) -> JointLimitation3D: pass

  ## Returns the joint limitation right axis at `joint` in the bone chain's joint list.
  func get_joint_limitation_right_axis(index: int, joint: int) -> int: pass

  ## Returns the joint limitation right axis vector at `joint` in the bone chain's joint list.
  func get_joint_limitation_right_axis_vector(index: int, joint: int) -> Vector3: pass

  ## Returns the joint limitation rotation offset at `joint` in the bone chain's joint list.
  func get_joint_limitation_rotation_offset(index: int, joint: int) -> Quaternion: pass

  ## Returns the rotation axis at `joint` in the bone chain's joint list.
  func get_joint_rotation_axis(index: int, joint: int) -> int: pass

  ## Returns the rotation axis vector for the specified joint in the bone chain. This vector represents the axis around which the joint can rotate. It is determined based on the rotation axis set for the joint.
  func get_joint_rotation_axis_vector(index: int, joint: int) -> Vector3: pass

  ## Returns the target node that the end bone is trying to reach.
  func get_target_node(index: int) -> NodePath: pass

  ## Returns whether the limitation at `joint` in the bone chain's joint list is applied based on the `Skeleton3D.get_bone_rest`.
  func is_joint_using_rest_for_limitation(index: int, joint: int) -> bool: pass

  ## Sets the joint limitation at `joint` in the bone chain's joint list.
  func set_joint_limitation(index: int, joint: int, limitation: JointLimitation3D) -> void: pass

  ## Sets the joint limitation right axis at `joint` in the bone chain's joint list.
  func set_joint_limitation_right_axis(index: int, joint: int, direction: int) -> void: pass

  ## Sets the optional joint limitation right axis vector at `joint` in the bone chain's joint list.
  func set_joint_limitation_right_axis_vector(index: int, joint: int, vector: Vector3) -> void: pass

  ## Sets the joint limitation rotation offset at `joint` in the bone chain's joint list.
  func set_joint_limitation_rotation_offset(index: int, joint: int, offset: Quaternion) -> void: pass

  ## Sets the rotation axis at `joint` in the bone chain's joint list.
  func set_joint_rotation_axis(index: int, joint: int, axis: int) -> void: pass

  ## Sets the rotation axis vector for the specified joint in the bone chain.
  func set_joint_rotation_axis_vector(index: int, joint: int, axis_vector: Vector3) -> void: pass

  ## Sets whether the limitation and the rotation axis at `joint` in the bone chain's joint list are applied based on the `Skeleton3D.get_bone_rest`. See also `set_joint_rotation_axis`.
  func set_joint_use_rest_for_limitation(index: int, joint: int, enabled: bool) -> void: pass

  ## Sets the target node that the end bone is trying to reach.
  func set_target_node(index: int, target_node: NodePath) -> void: pass

  ## The maximum amount each bone can rotate in a single iteration.
  var angular_delta_limit: float

  ## If `false`, the result is calculated from the previous frame's `IterateIK3D` result as the initial state.
  var deterministic: bool

  ## The number of iteration loops used by the IK solver to produce more accurate results.
  var max_iterations: int

  ## The minimum distance between the end bone and the target. If the distance is below this value, the IK solver stops any further iterations.
  var min_distance: float

  ## The number of settings.
  var setting_count: int
