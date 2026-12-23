## A node that may modify Skeleton3D's bone with associating the two bones.
class BoneConstraint3D extends SkeletonModifier3D:

  ## Clear all settings.
  func clear_setting() -> void: pass

  ## Returns the apply amount of the setting at `index`.
  func get_amount(index: int) -> float: pass

  ## Returns the apply bone of the setting at `index`. This bone will be modified.
  func get_apply_bone(index: int) -> int: pass

  ## Returns the apply bone name of the setting at `index`. This bone will be modified.
  func get_apply_bone_name(index: int) -> String: pass

  ## Returns the reference bone of the setting at `index`.
  func get_reference_bone(index: int) -> int: pass

  ## Returns the reference bone name of the setting at `index`.
  func get_reference_bone_name(index: int) -> String: pass

  ## Returns the reference node path of the setting at `index`.
  func get_reference_node(index: int) -> NodePath: pass

  ## Returns the reference target type of the setting at `index`. See also `ReferenceType`.
  func get_reference_type(index: int) -> int: pass

  ## Returns the number of settings in the modifier.
  func get_setting_count() -> int: pass

  ## Sets the apply amount of the setting at `index` to `amount`.
  func set_amount(index: int, amount: float) -> void: pass

  ## Sets the apply bone of the setting at `index` to `bone`. This bone will be modified.
  func set_apply_bone(index: int, bone: int) -> void: pass

  ## Sets the apply bone of the setting at `index` to `bone_name`. This bone will be modified.
  func set_apply_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the reference bone of the setting at `index` to `bone`.
  func set_reference_bone(index: int, bone: int) -> void: pass

  ## Sets the reference bone of the setting at `index` to `bone_name`.
  func set_reference_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the reference node path of the setting at `index` to `node`.
  func set_reference_node(index: int, node: NodePath) -> void: pass

  ## Sets the reference target type of the setting at `index` to `type`. See also `ReferenceType`.
  func set_reference_type(index: int, type: int) -> void: pass

  ## Sets the number of settings in the modifier.
  func set_setting_count(count: int) -> void: pass

  ## The reference target is a bone. In this case, the reference target space is local space.
  const REFERENCE_TYPE_BONE = 0

  ## The reference target is a `Node3D`. In this case, the reference target space is model space.
  const REFERENCE_TYPE_NODE = 1
