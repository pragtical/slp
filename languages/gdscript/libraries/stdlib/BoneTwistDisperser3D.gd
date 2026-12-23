## A node that propagates and disperses the child bone's twist to the parent bones.
class BoneTwistDisperser3D extends SkeletonModifier3D:

  ## Clears all settings.
  func clear_settings() -> void: pass

  ## Returns the damping curve when `get_disperse_mode` is `DISPERSE_MODE_CUSTOM`.
  func get_damping_curve(index: int) -> Curve: pass

  ## Returns whether to use automatic amount assignment or to allow manual assignment.
  func get_disperse_mode(index: int) -> int: pass

  ## Returns the end bone index of the bone chain.
  func get_end_bone(index: int) -> int: pass

  ## Returns the tail direction of the end bone of the bone chain when `is_end_bone_extended` is `true`.
  func get_end_bone_direction(index: int) -> int: pass

  ## Returns the end bone name of the bone chain.
  func get_end_bone_name(index: int) -> String: pass

  ## Returns the bone index at `joint` in the bone chain's joint list.
  func get_joint_bone(index: int, joint: int) -> int: pass

  ## Returns the bone name at `joint` in the bone chain's joint list.
  func get_joint_bone_name(index: int, joint: int) -> String: pass

  ## Returns the joint count of the bone chain's joint list.
  func get_joint_count(index: int) -> int: pass

  ## Returns the twist amount at `joint` in the bone chain's joint list when `get_disperse_mode` is `DISPERSE_MODE_CUSTOM`.
  func get_joint_twist_amount(index: int, joint: int) -> float: pass

  ## Returns the reference bone to extract twist of the setting at `index`.
  func get_reference_bone(index: int) -> int: pass

  ## Returns the reference bone name to extract twist of the setting at `index`.
  func get_reference_bone_name(index: int) -> String: pass

  ## Returns the root bone index of the bone chain.
  func get_root_bone(index: int) -> int: pass

  ## Returns the root bone name of the bone chain.
  func get_root_bone_name(index: int) -> String: pass

  ## Returns the rotation to an arbitrary state before twisting for the current bone pose to extract the twist when `is_twist_from_rest` is `false`.
  func get_twist_from(index: int) -> Quaternion: pass

  ## Returns the position at which to divide the segment between joints for weight assignment when `get_disperse_mode` is `DISPERSE_MODE_WEIGHTED`.
  func get_weight_position(index: int) -> float: pass

  ## Returns `true` if the end bone is extended to have a tail.
  func is_end_bone_extended(index: int) -> bool: pass

  ## Returns `true` if extracting the twist amount from the difference between the bone rest and the current bone pose.
  func is_twist_from_rest(index: int) -> bool: pass

  ## Sets the damping curve when `get_disperse_mode` is `DISPERSE_MODE_CUSTOM`.
  func set_damping_curve(index: int, curve: Curve) -> void: pass

  ## Sets whether to use automatic amount assignment or to allow manual assignment.
  func set_disperse_mode(index: int, disperse_mode: int) -> void: pass

  ## Sets the end bone index of the bone chain.
  func set_end_bone(index: int, bone: int) -> void: pass

  ## Sets the end bone tail direction of the bone chain when `is_end_bone_extended` is `true`.
  func set_end_bone_direction(index: int, bone_direction: int) -> void: pass

  ## Sets the end bone name of the bone chain.
  func set_end_bone_name(index: int, bone_name: String) -> void: pass

  ## If `enabled` is `true`, the end bone is extended to have a tail.
  func set_extend_end_bone(index: int, enabled: bool) -> void: pass

  ## Sets the twist amount at `joint` in the bone chain's joint list when `get_disperse_mode` is `DISPERSE_MODE_CUSTOM`.
  func set_joint_twist_amount(index: int, joint: int, twist_amount: float) -> void: pass

  ## Sets the root bone index of the bone chain.
  func set_root_bone(index: int, bone: int) -> void: pass

  ## Sets the root bone name of the bone chain.
  func set_root_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the rotation to an arbitrary state before twisting for the current bone pose to extract the twist when `is_twist_from_rest` is `false`.
  func set_twist_from(index: int, from: Quaternion) -> void: pass

  ## If `enabled` is `true`, it extracts the twist amount from the difference between the bone rest and the current bone pose.
  func set_twist_from_rest(index: int, enabled: bool) -> void: pass

  ## Sets the position at which to divide the segment between joints for weight assignment when `get_disperse_mode` is `DISPERSE_MODE_WEIGHTED`.
  func set_weight_position(index: int, weight_position: float) -> void: pass

  ## If `true`, the solver retrieves the bone axis from the bone pose every frame.
  var mutable_bone_axes: bool

  ## The number of settings.
  var setting_count: int

  ## Assign amounts so that they monotonically increase from `0.0` to `1.0`, ensuring all weights are equal. For example, with five joints, the amounts would be `0.2`, `0.4`, `0.6`, `0.8`, and `1.0` starting from the root bone.
  const DISPERSE_MODE_EVEN = 0

  ## Assign amounts so that they monotonically increase from `0.0` to `1.0`, based on the length of the bones between joint segments. See also `set_weight_position`.
  const DISPERSE_MODE_WEIGHTED = 1

  ## You can assign arbitrary amounts to the joint list. See also `set_joint_twist_amount`.
  const DISPERSE_MODE_CUSTOM = 2
