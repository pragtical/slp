## A `SkeletonModifier3D` to apply inertial wavering to bone chains.
class SpringBoneSimulator3D extends SkeletonModifier3D:

  ## Returns `true` if all child `SpringBoneCollision3D`s are contained in the collision list at `index` in the settings.
  func are_all_child_collisions_enabled(index: int) -> bool: pass

  ## Clears all collisions from the collision list at `index` in the settings when `are_all_child_collisions_enabled` is `false`.
  func clear_collisions(index: int) -> void: pass

  ## Clears all exclude collisions from the collision list at `index` in the settings when `are_all_child_collisions_enabled` is `true`.
  func clear_exclude_collisions(index: int) -> void: pass

  ## Clears all settings.
  func clear_settings() -> void: pass

  ## Returns the center bone index of the bone chain.
  func get_center_bone(index: int) -> int: pass

  ## Returns the center bone name of the bone chain.
  func get_center_bone_name(index: int) -> String: pass

  ## Returns what the center originates from in the bone chain.
  func get_center_from(index: int) -> int: pass

  ## Returns the center node path of the bone chain.
  func get_center_node(index: int) -> NodePath: pass

  ## Returns the collision count of the bone chain's collision list when `are_all_child_collisions_enabled` is `false`.
  func get_collision_count(index: int) -> int: pass

  ## Returns the node path of the `SpringBoneCollision3D` at `collision` in the bone chain's collision list when `are_all_child_collisions_enabled` is `false`.
  func get_collision_path(index: int, collision: int) -> NodePath: pass

  ## Returns the drag force damping curve of the bone chain.
  func get_drag(index: int) -> float: pass

  ## Returns the drag force damping curve of the bone chain.
  func get_drag_damping_curve(index: int) -> Curve: pass

  ## Returns the end bone index of the bone chain.
  func get_end_bone(index: int) -> int: pass

  ## Returns the tail direction of the end bone of the bone chain when `is_end_bone_extended` is `true`.
  func get_end_bone_direction(index: int) -> int: pass

  ## Returns the end bone tail length of the bone chain when `is_end_bone_extended` is `true`.
  func get_end_bone_length(index: int) -> float: pass

  ## Returns the end bone name of the bone chain.
  func get_end_bone_name(index: int) -> String: pass

  ## Returns the exclude collision count of the bone chain's exclude collision list when `are_all_child_collisions_enabled` is `true`.
  func get_exclude_collision_count(index: int) -> int: pass

  ## Returns the node path of the `SpringBoneCollision3D` at `collision` in the bone chain's exclude collision list when `are_all_child_collisions_enabled` is `true`.
  func get_exclude_collision_path(index: int, collision: int) -> NodePath: pass

  ## Returns the gravity amount of the bone chain.
  func get_gravity(index: int) -> float: pass

  ## Returns the gravity amount damping curve of the bone chain.
  func get_gravity_damping_curve(index: int) -> Curve: pass

  ## Returns the gravity direction of the bone chain.
  func get_gravity_direction(index: int) -> Vector3: pass

  ## Returns the bone index at `joint` in the bone chain's joint list.
  func get_joint_bone(index: int, joint: int) -> int: pass

  ## Returns the bone name at `joint` in the bone chain's joint list.
  func get_joint_bone_name(index: int, joint: int) -> String: pass

  ## Returns the joint count of the bone chain's joint list.
  func get_joint_count(index: int) -> int: pass

  ## Returns the drag force at `joint` in the bone chain's joint list.
  func get_joint_drag(index: int, joint: int) -> float: pass

  ## Returns the gravity amount at `joint` in the bone chain's joint list.
  func get_joint_gravity(index: int, joint: int) -> float: pass

  ## Returns the gravity direction at `joint` in the bone chain's joint list.
  func get_joint_gravity_direction(index: int, joint: int) -> Vector3: pass

  ## Returns the radius at `joint` in the bone chain's joint list.
  func get_joint_radius(index: int, joint: int) -> float: pass

  ## Returns the rotation axis at `joint` in the bone chain's joint list.
  func get_joint_rotation_axis(index: int, joint: int) -> int: pass

  ## Returns the rotation axis vector for the specified joint in the bone chain. This vector represents the axis around which the joint can rotate. It is determined based on the rotation axis set for the joint.
  func get_joint_rotation_axis_vector(index: int, joint: int) -> Vector3: pass

  ## Returns the stiffness force at `joint` in the bone chain's joint list.
  func get_joint_stiffness(index: int, joint: int) -> float: pass

  ## Returns the joint radius of the bone chain.
  func get_radius(index: int) -> float: pass

  ## Returns the joint radius damping curve of the bone chain.
  func get_radius_damping_curve(index: int) -> Curve: pass

  ## Returns the root bone index of the bone chain.
  func get_root_bone(index: int) -> int: pass

  ## Returns the root bone name of the bone chain.
  func get_root_bone_name(index: int) -> String: pass

  ## Returns the rotation axis of the bone chain.
  func get_rotation_axis(index: int) -> int: pass

  ## Returns the rotation axis vector of the bone chain. This vector represents the axis around which the bone chain can rotate. It is determined based on the rotation axis set for the bone chain.
  func get_rotation_axis_vector(index: int) -> Vector3: pass

  ## Returns the stiffness force of the bone chain.
  func get_stiffness(index: int) -> float: pass

  ## Returns the stiffness force damping curve of the bone chain.
  func get_stiffness_damping_curve(index: int) -> Curve: pass

  ## Returns `true` if the config can be edited individually for each joint.
  func is_config_individual(index: int) -> bool: pass

  ## Returns `true` if the end bone is extended to have a tail.
  func is_end_bone_extended(index: int) -> bool: pass

  ## Resets a simulating state with respect to the current bone pose.
  func reset() -> void: pass

  ## Sets the center bone index of the bone chain.
  func set_center_bone(index: int, bone: int) -> void: pass

  ## Sets the center bone name of the bone chain.
  func set_center_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets what the center originates from in the bone chain.
  func set_center_from(index: int, center_from: int) -> void: pass

  ## Sets the center node path of the bone chain.
  func set_center_node(index: int, node_path: NodePath) -> void: pass

  ## Sets the number of collisions in the collision list at `index` in the settings when `are_all_child_collisions_enabled` is `false`.
  func set_collision_count(index: int, count: int) -> void: pass

  ## Sets the node path of the `SpringBoneCollision3D` at `collision` in the bone chain's collision list when `are_all_child_collisions_enabled` is `false`.
  func set_collision_path(index: int, collision: int, node_path: NodePath) -> void: pass

  ## Sets the drag force of the bone chain. The greater the value, the more suppressed the wiggling.
  func set_drag(index: int, drag: float) -> void: pass

  ## Sets the drag force damping curve of the bone chain.
  func set_drag_damping_curve(index: int, curve: Curve) -> void: pass

  ## If `enabled` is `true`, all child `SpringBoneCollision3D`s are colliding and `set_exclude_collision_path` is enabled as an exclusion list at `index` in the settings.
  func set_enable_all_child_collisions(index: int, enabled: bool) -> void: pass

  ## Sets the end bone index of the bone chain.
  func set_end_bone(index: int, bone: int) -> void: pass

  ## Sets the end bone tail direction of the bone chain when `is_end_bone_extended` is `true`.
  func set_end_bone_direction(index: int, bone_direction: int) -> void: pass

  ## Sets the end bone tail length of the bone chain when `is_end_bone_extended` is `true`.
  func set_end_bone_length(index: int, length: float) -> void: pass

  ## Sets the end bone name of the bone chain.
  func set_end_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the number of exclude collisions in the exclude collision list at `index` in the settings when `are_all_child_collisions_enabled` is `true`.
  func set_exclude_collision_count(index: int, count: int) -> void: pass

  ## Sets the node path of the `SpringBoneCollision3D` at `collision` in the bone chain's exclude collision list when `are_all_child_collisions_enabled` is `true`.
  func set_exclude_collision_path(index: int, collision: int, node_path: NodePath) -> void: pass

  ## If `enabled` is `true`, the end bone is extended to have a tail.
  func set_extend_end_bone(index: int, enabled: bool) -> void: pass

  ## Sets the gravity amount of the bone chain. This value is not an acceleration, but a constant velocity of movement in `set_gravity_direction`.
  func set_gravity(index: int, gravity: float) -> void: pass

  ## Sets the gravity amount damping curve of the bone chain.
  func set_gravity_damping_curve(index: int, curve: Curve) -> void: pass

  ## Sets the gravity direction of the bone chain. This value is internally normalized and then multiplied by `set_gravity`.
  func set_gravity_direction(index: int, gravity_direction: Vector3) -> void: pass

  ## If `enabled` is `true`, the config can be edited individually for each joint.
  func set_individual_config(index: int, enabled: bool) -> void: pass

  ## Sets the drag force at `joint` in the bone chain's joint list when `is_config_individual` is `true`.
  func set_joint_drag(index: int, joint: int, drag: float) -> void: pass

  ## Sets the gravity amount at `joint` in the bone chain's joint list when `is_config_individual` is `true`.
  func set_joint_gravity(index: int, joint: int, gravity: float) -> void: pass

  ## Sets the gravity direction at `joint` in the bone chain's joint list when `is_config_individual` is `true`.
  func set_joint_gravity_direction(index: int, joint: int, gravity_direction: Vector3) -> void: pass

  ## Sets the joint radius at `joint` in the bone chain's joint list when `is_config_individual` is `true`.
  func set_joint_radius(index: int, joint: int, radius: float) -> void: pass

  ## Sets the rotation axis at `joint` in the bone chain's joint list when `is_config_individual` is `true`.
  func set_joint_rotation_axis(index: int, joint: int, axis: int) -> void: pass

  ## Sets the rotation axis vector for the specified joint in the bone chain.
  func set_joint_rotation_axis_vector(index: int, joint: int, vector: Vector3) -> void: pass

  ## Sets the stiffness force at `joint` in the bone chain's joint list when `is_config_individual` is `true`.
  func set_joint_stiffness(index: int, joint: int, stiffness: float) -> void: pass

  ## Sets the joint radius of the bone chain. It is used to move and slide with the `SpringBoneCollision3D` in the collision list.
  func set_radius(index: int, radius: float) -> void: pass

  ## Sets the joint radius damping curve of the bone chain.
  func set_radius_damping_curve(index: int, curve: Curve) -> void: pass

  ## Sets the root bone index of the bone chain.
  func set_root_bone(index: int, bone: int) -> void: pass

  ## Sets the root bone name of the bone chain.
  func set_root_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the rotation axis of the bone chain. If set to a specific axis, it acts like a hinge joint. The value is cached in each joint setting in the joint list.
  func set_rotation_axis(index: int, axis: int) -> void: pass

  ## Sets the rotation axis vector of the bone chain. The value is cached in each joint setting in the joint list.
  func set_rotation_axis_vector(index: int, vector: Vector3) -> void: pass

  ## Sets the stiffness force of the bone chain. The greater the value, the faster it recovers to its initial pose.
  func set_stiffness(index: int, stiffness: float) -> void: pass

  ## Sets the stiffness force damping curve of the bone chain.
  func set_stiffness_damping_curve(index: int, curve: Curve) -> void: pass

  ## The constant force that always affected bones. It is equal to the result when the parent `Skeleton3D` moves at this speed in the opposite direction.
  var external_force: Vector3

  ## If `true`, the solver retrieves the bone axis from the bone pose every frame.
  var mutable_bone_axes: bool

  ## The number of settings.
  var setting_count: int

  ## The world origin is defined as center.
  const CENTER_FROM_WORLD_ORIGIN = 0

  ## The `Node3D` specified by `set_center_node` is defined as center.
  const CENTER_FROM_NODE = 1

  ## The bone pose origin of the parent `Skeleton3D` specified by `set_center_bone` is defined as center.
  const CENTER_FROM_BONE = 2
