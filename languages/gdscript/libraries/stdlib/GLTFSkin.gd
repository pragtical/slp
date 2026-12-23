## Maps glTF skin joints to bones and inverse bind transforms during scene conversion.
class GLTFSkin extends Resource:

  ## Read the inverse binds for this `GLTFSkin`.
  func get_inverse_binds() -> Transform3D[]: pass

  ## Read the joint i to bone i for this `GLTFSkin`.
  func get_joint_i_to_bone_i() -> Dictionary: pass

  ## Read the joint i to name for this `GLTFSkin`.
  func get_joint_i_to_name() -> Dictionary: pass

  ## Set the inverse binds for this `GLTFSkin`.
  func set_inverse_binds(inverse_binds: Transform3D[]) -> void: pass

  ## Set the joint i to bone i for this `GLTFSkin`.
  func set_joint_i_to_bone_i(joint_i_to_bone_i: Dictionary) -> void: pass

  ## Set the joint i to name for this `GLTFSkin`.
  func set_joint_i_to_name(joint_i_to_name: Dictionary) -> void: pass

  ## Godot skin corresponding to the glTF joint bindings.
  var godot_skin: Skin

  ## Node indices used as joints after skeleton processing.
  var joints: PackedInt32Array

  ## Original joint order from the glTF skin before skeleton processing.
  var joints_original: PackedInt32Array

  ## Non-joint nodes included when building the skeleton hierarchy.
  var non_joints: PackedInt32Array

  ## Root node indices of the joint hierarchy.
  var roots: PackedInt32Array

  ## Skeleton index in the current glTF state.
  var skeleton: int

  ## Node index of the skeleton root specified by the skin.
  var skin_root: int
