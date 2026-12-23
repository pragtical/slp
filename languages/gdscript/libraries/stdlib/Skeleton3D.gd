## A node containing a bone hierarchy, used to create a 3D skeletal animation.
class Skeleton3D extends Node3D:

  ## Adds a new bone with the given name. Returns the new bone's index, or `-1` if this method fails.
  func add_bone(name: String) -> int: pass

  ## Manually advance the child `SkeletonModifier3D`s by the specified time (in seconds).
  func advance(delta: float) -> void: pass

  ## Clear all the bones in this skeleton.
  func clear_bones() -> void: pass

  ## Removes the global pose override on all bones in the skeleton.
  func clear_bones_global_pose_override() -> void: pass
  ## Engine callback for create skin from rest transforms in `Skeleton3D`. Provide the result as `Skin`.
  func create_skin_from_rest_transforms() -> Skin: pass

  ## Returns the bone index that matches `name` as its name. Returns `-1` if no bone with this name exists.
  func find_bone(name: String) -> int: pass

  ## Force updates the bone transforms/poses for all bones in the skeleton.
  func force_update_all_bone_transforms() -> void: pass

  ## Force updates the bone transform for the bone at `bone_idx` and all of its children.
  func force_update_bone_child_transform(bone_idx: int) -> void: pass

  ## Returns an array containing the bone indexes of all the child node of the passed in bone, `bone_idx`.
  func get_bone_children(bone_idx: int) -> PackedInt32Array: pass

  ## Returns the number of bones in the skeleton.
  func get_bone_count() -> int: pass

  ## Returns the overall transform of the specified bone, with respect to the skeleton. Being relative to the skeleton frame, this is not the actual "global" transform of the bone.
  func get_bone_global_pose(bone_idx: int) -> Transform3D: pass

  ## Returns the overall transform of the specified bone, with respect to the skeleton, but without any global pose overrides. Being relative to the skeleton frame, this is not the actual "global" transform of the bone.
  func get_bone_global_pose_no_override(bone_idx: int) -> Transform3D: pass

  ## Returns the global pose override transform for `bone_idx`.
  func get_bone_global_pose_override(bone_idx: int) -> Transform3D: pass

  ## Returns the global rest transform for `bone_idx`.
  func get_bone_global_rest(bone_idx: int) -> Transform3D: pass

  ## Returns the metadata with the given `key` for the bone at index `bone_idx`.
  func get_bone_meta(bone_idx: int, key: StringName) -> Variant: pass

  ## Returns the list of all metadata keys for the bone at index `bone_idx`.
  func get_bone_meta_list(bone_idx: int) -> StringName[]: pass

  ## Returns the name of the bone at index `bone_idx`.
  func get_bone_name(bone_idx: int) -> String: pass

  ## Returns the bone index which is the parent of the bone at `bone_idx`. If -1, then bone has no parent.
  func get_bone_parent(bone_idx: int) -> int: pass

  ## Returns the pose transform of the specified bone.
  func get_bone_pose(bone_idx: int) -> Transform3D: pass

  ## Returns the pose position of the bone at `bone_idx`. The returned `Vector3` is in the local coordinate space of the bone's parent, or of the `Skeleton3D` node if the bone has no parent.
  func get_bone_pose_position(bone_idx: int) -> Vector3: pass

  ## Returns the pose rotation of the bone at `bone_idx`. The returned `Quaternion` is local to the bone with respect to the rotation of any parent bones.
  func get_bone_pose_rotation(bone_idx: int) -> Quaternion: pass

  ## Returns the pose scale of the bone at `bone_idx`.
  func get_bone_pose_scale(bone_idx: int) -> Vector3: pass

  ## Returns the rest transform for a bone `bone_idx`.
  func get_bone_rest(bone_idx: int) -> Transform3D: pass

  ## Returns the skin scale of the bone at `bone_idx`.
  func get_bone_skin_scale(bone_idx: int) -> Vector3: pass

  ## Returns all bone names concatenated with commas (`,`) as a single `StringName`.
  func get_concatenated_bone_names() -> StringName: pass

  ## Returns an array with all of the bones that are parentless. Another way to look at this is that it returns the indexes of all the bones that are not dependent or modified by other bones in the Skeleton.
  func get_parentless_bones() -> PackedInt32Array: pass

  ## Returns the number of times the bone hierarchy has changed within this skeleton, including renames.
  func get_version() -> int: pass

  ## Returns `true` if the bone at index `bone_idx` has metadata with the given `key`.
  func has_bone_meta(bone_idx: int, key: StringName) -> bool: pass

  ## Returns whether the bone pose for the bone at `bone_idx` is enabled.
  func is_bone_enabled(bone_idx: int) -> bool: pass

  ## Returns all bones in the skeleton to their rest poses.
  func localize_rests() -> void: pass

  ## Adds a collision exception to the physical bone.
  func physical_bones_add_collision_exception(exception: RID) -> void: pass

  ## Removes a collision exception to the physical bone.
  func physical_bones_remove_collision_exception(exception: RID) -> void: pass

  ## Tells the `PhysicalBone3D` nodes in the Skeleton to start simulating and reacting to the physics world.
  func physical_bones_start_simulation(bones: StringName[] = []) -> void: pass

  ## Tells the `PhysicalBone3D` nodes in the Skeleton to stop simulating.
  func physical_bones_stop_simulation() -> void: pass

  ## Binds the given Skin to the Skeleton.
  func register_skin(skin: Skin) -> SkinReference: pass

  ## Sets the bone pose to rest for `bone_idx`.
  func reset_bone_pose(bone_idx: int, reset_bone_skin_scale: bool = false) -> void: pass

  ## Sets all bone poses to rests.
  func reset_bone_poses(reset_bone_skin_scale: bool = false) -> void: pass

  ## Disables the pose for the bone at `bone_idx` if `false`, enables the bone pose if `true`.
  func set_bone_enabled(bone_idx: int, enabled: bool = true) -> void: pass

  ## Sets the global pose transform, `pose`, for the bone at `bone_idx`.
  func set_bone_global_pose(bone_idx: int, pose: Transform3D) -> void: pass

  ## Sets the global pose transform, `pose`, for the bone at `bone_idx`.
  func set_bone_global_pose_override(bone_idx: int, pose: Transform3D, amount: float, persistent: bool = false) -> void: pass

  ## Sets the metadata with the given `key` to `value` for the bone at index `bone_idx`.
  func set_bone_meta(bone_idx: int, key: StringName, value: Variant) -> void: pass

  ## Sets the bone name, `name`, for the bone at `bone_idx`.
  func set_bone_name(bone_idx: int, name: String) -> void: pass

  ## Sets the bone index `parent_idx` as the parent of the bone at `bone_idx`. If -1, then bone has no parent.
  func set_bone_parent(bone_idx: int, parent_idx: int) -> void: pass

  ## Sets the pose transform, `pose`, for the bone at `bone_idx`.
  func set_bone_pose(bone_idx: int, pose: Transform3D) -> void: pass

  ## Sets the pose position of the bone at `bone_idx` to `position`. `position` is a `Vector3` describing a position in the local coordinate space of the bone's parent, or of the `Skeleton3D` node if the bone has no parent.
  func set_bone_pose_position(bone_idx: int, position: Vector3) -> void: pass

  ## Sets the pose rotation of the bone at `bone_idx` to `rotation`. `rotation` is a `Quaternion` describing a rotation in the bone's local coordinate space with respect to the rotation of any parent bones.
  func set_bone_pose_rotation(bone_idx: int, rotation: Quaternion) -> void: pass

  ## Sets the pose scale of the bone at `bone_idx` to `scale`.
  func set_bone_pose_scale(bone_idx: int, scale: Vector3) -> void: pass

  ## Sets the rest transform for bone `bone_idx`.
  func set_bone_rest(bone_idx: int, rest: Transform3D) -> void: pass

  ## Sets the skin scale of the bone at `bone_idx` to `skin_scale`. This scale does not affect bone children. This is useful for modifying the visual thickness of a skin.
  func set_bone_skin_scale(bone_idx: int, skin_scale: Vector3) -> void: pass

  ## Unparents the bone at `bone_idx` and sets its rest position to that of its parent prior to being reset.
  func unparent_bone_and_rest(bone_idx: int) -> void: pass

  ## Emitted when the bone at `bone_idx` is toggled with `set_bone_enabled`. Use `is_bone_enabled` to check the new value.
  signal bone_enabled_changed(bone_idx: int)

  ## Emitted when the list of bones changes, such as when calling `add_bone`, `set_bone_parent`, `unparent_bone_and_rest`, or `clear_bones`.
  signal bone_list_changed()

  ## Emitted when the pose is updated.
  signal pose_updated()

  ## Emitted when the rest is updated.
  signal rest_updated()

  ## Emitted when the value of `show_rest_only` changes.
  signal show_rest_only_changed()

  ## Emitted when the final pose has been calculated will be applied to the skin in the update process.
  signal skeleton_updated()

  ## If you follow the recommended workflow and explicitly have `PhysicalBoneSimulator3D` as a child of `Skeleton3D`, you can control whether it is affected by raycasting without running `physical_bones_start_simulation`, by its `SkeletonModifier3D.active`.
  var animate_physical_bones: bool

  ## Sets the processing timing for the Modifier.
  var modifier_callback_mode_process: int

  ## Multiplies the 3D position track animation.
  var motion_scale: float

  ## If `true`, forces the bones in their default rest pose, regardless of their values. In the editor, this also prevents the bones from being edited.
  var show_rest_only: bool

  ## Notification received when this skeleton's pose needs to be updated. In that case, this is called only once per frame in a deferred process.
  const NOTIFICATION_UPDATE_SKELETON = 50

  ## Set a flag to process modification during physics frames (see `Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS`).
  const MODIFIER_CALLBACK_MODE_PROCESS_PHYSICS = 0

  ## Set a flag to process modification during process frames (see `Node.NOTIFICATION_INTERNAL_PROCESS`).
  const MODIFIER_CALLBACK_MODE_PROCESS_IDLE = 1

  ## Do not process modification. Use `advance` to process the modification manually.
  const MODIFIER_CALLBACK_MODE_PROCESS_MANUAL = 2
