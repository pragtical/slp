## A node used to rotate all bones of a `Skeleton3D` bone chain a way that places the end bone at a desired 3D position.
class SkeletonIK3D extends SkeletonModifier3D:

  ## Returns the parent `Skeleton3D` node that was present when SkeletonIK entered the scene tree. Returns `null` if the parent node was not a `Skeleton3D` node when SkeletonIK3D entered the scene tree.
  func get_parent_skeleton() -> Skeleton3D: pass

  ## Returns `true` if SkeletonIK is applying IK effects on continues frames to the `Skeleton3D` bones. Returns `false` if SkeletonIK is stopped or `start` was used with the `one_time` parameter set to `true`.
  func is_running() -> bool: pass

  ## Starts applying IK effects on each frame to the `Skeleton3D` bones but will only take effect starting on the next frame. If `one_time` is `true`, this will take effect immediately but also reset on the next frame.
  func start(one_time: bool = false) -> void: pass

  ## Stops applying IK effects on each frame to the `Skeleton3D` bones and also calls `Skeleton3D.clear_bones_global_pose_override` to remove existing overrides on all bones.
  func stop() -> void: pass

  ## Interpolation value for how much the IK results are applied to the current skeleton bone chain. A value of `1.0` will overwrite all skeleton bone transforms completely while a value of `0.0` will visually disable the SkeletonIK.
  var interpolation: float

  ## Secondary target position (first is `target` property or `target_node`) for the IK chain. Use magnet position (pole target) to control the bending of the IK chain. Only works if the bone chain has more than 2 bones. The middle chain bone position will be linearly interpolated with the magnet position.
  var magnet: Vector3

  ## Number of iteration loops used by the IK solver to produce more accurate (and elegant) bone chain results.
  var max_iterations: int

  ## The minimum distance between bone and goal target. If the distance is below this value, the IK solver stops further iterations.
  var min_distance: float

  ## If `true` overwrites the rotation of the tip bone with the rotation of the `target` (or `target_node` if defined).
  var override_tip_basis: bool

  ## The name of the current root bone, the first bone in the IK chain.
  var root_bone: StringName

  ## The first target of the IK chain where the tip bone is placed and, if `override_tip_basis` is `true`, how the tip bone is rotated. If `target_node` points to a valid node, that node's transform is used instead and this property is ignored.
  var target: Transform3D

  ## Target node `NodePath` for the IK chain. If available, the node's current `Transform3D` is used instead of the `target` property.
  var target_node: NodePath

  ## The name of the current tip bone, the last bone in the IK chain placed at the `target` transform (or `target_node` if defined).
  var tip_bone: StringName

  ## If `true`, instructs the IK solver to consider the secondary magnet target (pole target) when calculating the bone chain. Use the magnet position (pole target) to control the bending of the IK chain.
  var use_magnet: bool
