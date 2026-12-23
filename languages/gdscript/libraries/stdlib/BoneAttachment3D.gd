## А node that dynamically copies or overrides the 3D transform of a bone in its parent `Skeleton3D`.
class BoneAttachment3D extends Node3D:

  ## Returns the parent or external `Skeleton3D` node if it exists, otherwise returns `null`.
  func get_skeleton() -> Skeleton3D: pass

  ## A function that is called automatically when the `Skeleton3D` is updated. This function is where the `BoneAttachment3D` node updates its position so it is correctly bound when it is not set to override the bone pose.
  func on_skeleton_update() -> void: pass

  ## The index of the attached bone.
  var bone_idx: int

  ## The name of the attached bone.
  var bone_name: String

  ## The `NodePath` to the external `Skeleton3D` node.
  var external_skeleton: NodePath

  ## Whether the `BoneAttachment3D` node will override the bone pose of the bone it is attached to. When set to `true`, the `BoneAttachment3D` node can change the pose of the bone. When set to `false`, the `BoneAttachment3D` will always be set to the bone's transform.
  var override_pose: bool

  ## Overrides `Node.physics_interpolation_mode` on `BoneAttachment3D`. Defaults to `2`.
  var physics_interpolation_mode: int

  ## Whether the `BoneAttachment3D` node will use an external `Skeleton3D` node rather than attempting to use its parent node as the `Skeleton3D`. When set to `true`, the `BoneAttachment3D` node will use the external `Skeleton3D` node set in `external_skeleton`.
  var use_external_skeleton: bool
