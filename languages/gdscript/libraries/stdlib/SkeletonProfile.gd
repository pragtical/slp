## Base class for a profile of a virtual skeleton used as a target for retargeting.
class SkeletonProfile extends Resource:

  ## Returns the bone index that matches `bone_name` as its name.
  func find_bone(bone_name: StringName) -> int: pass

  ## Returns the name of the bone at `bone_idx` that will be the key name in the `BoneMap`.
  func get_bone_name(bone_idx: int) -> StringName: pass

  ## Returns the name of the bone which is the parent to the bone at `bone_idx`. The result is empty if the bone has no parent.
  func get_bone_parent(bone_idx: int) -> StringName: pass

  ## Returns the name of the bone which is the tail of the bone at `bone_idx`.
  func get_bone_tail(bone_idx: int) -> StringName: pass

  ## Returns the group of the bone at `bone_idx`.
  func get_group(bone_idx: int) -> StringName: pass

  ## Returns the name of the group at `group_idx` that will be the drawing group in the `BoneMap` editor.
  func get_group_name(group_idx: int) -> StringName: pass

  ## Returns the offset of the bone at `bone_idx` that will be the button position in the `BoneMap` editor.
  func get_handle_offset(bone_idx: int) -> Vector2: pass

  ## Returns the reference pose transform for bone `bone_idx`.
  func get_reference_pose(bone_idx: int) -> Transform3D: pass

  ## Returns the tail direction of the bone at `bone_idx`.
  func get_tail_direction(bone_idx: int) -> int: pass

  ## Returns the texture of the group at `group_idx` that will be the drawing group background image in the `BoneMap` editor.
  func get_texture(group_idx: int) -> Texture2D: pass

  ## Returns whether the bone at `bone_idx` is required for retargeting.
  func is_required(bone_idx: int) -> bool: pass

  ## Sets the name of the bone at `bone_idx` that will be the key name in the `BoneMap`.
  func set_bone_name(bone_idx: int, bone_name: StringName) -> void: pass

  ## Sets the bone with name `bone_parent` as the parent of the bone at `bone_idx`. If an empty string is passed, then the bone has no parent.
  func set_bone_parent(bone_idx: int, bone_parent: StringName) -> void: pass

  ## Sets the bone with name `bone_tail` as the tail of the bone at `bone_idx`.
  func set_bone_tail(bone_idx: int, bone_tail: StringName) -> void: pass

  ## Sets the group of the bone at `bone_idx`.
  func set_group(bone_idx: int, group: StringName) -> void: pass

  ## Sets the name of the group at `group_idx` that will be the drawing group in the `BoneMap` editor.
  func set_group_name(group_idx: int, group_name: StringName) -> void: pass

  ## Sets the offset of the bone at `bone_idx` that will be the button position in the `BoneMap` editor.
  func set_handle_offset(bone_idx: int, handle_offset: Vector2) -> void: pass

  ## Sets the reference pose transform for bone `bone_idx`.
  func set_reference_pose(bone_idx: int, bone_name: Transform3D) -> void: pass

  ## Sets the required status for bone `bone_idx` to `required`.
  func set_required(bone_idx: int, required: bool) -> void: pass

  ## Sets the tail direction of the bone at `bone_idx`.
  func set_tail_direction(bone_idx: int, tail_direction: int) -> void: pass

  ## Sets the texture of the group at `group_idx` that will be the drawing group background image in the `BoneMap` editor.
  func set_texture(group_idx: int, texture: Texture2D) -> void: pass

  ## This signal is emitted when change the value in profile. This is used to update key name in the `BoneMap` and to redraw the `BoneMap` editor.
  signal profile_updated()

  ## The amount of bones in retargeting section's `BoneMap` editor. For example, `SkeletonProfileHumanoid` has 56 bones.
  var bone_size: int

  ## The amount of groups of bones in retargeting section's `BoneMap` editor. For example, `SkeletonProfileHumanoid` has 4 groups.
  var group_size: int

  ## A bone name that will be used as the root bone in `AnimationTree`. This should be the bone of the parent of hips that exists at the world origin.
  var root_bone: StringName

  ## A bone name which will use model's height as the coefficient for normalization. For example, `SkeletonProfileHumanoid` defines it as `Hips`.
  var scale_base_bone: StringName

  ## Direction to the average coordinates of bone children.
  const TAIL_DIRECTION_AVERAGE_CHILDREN = 0

  ## Direction to the coordinates of specified bone child.
  const TAIL_DIRECTION_SPECIFIC_CHILD = 1

  ## Direction is not calculated.
  const TAIL_DIRECTION_END = 2
