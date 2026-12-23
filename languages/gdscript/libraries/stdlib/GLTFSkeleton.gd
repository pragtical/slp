## Tracks joints and bone attachments during glTF conversion.
class GLTFSkeleton extends Resource:

  ## Read the bone attachment for this `GLTFSkeleton`.
  func get_bone_attachment(idx: int) -> BoneAttachment3D: pass

  ## Read the bone attachment count for this `GLTFSkeleton`.
  func get_bone_attachment_count() -> int: pass

  ## Returns a `Dictionary` that maps skeleton bone indices to the indices of glTF nodes. This property is unused during import, and only set during export. In a glTF file, a bone is a node, so Godot converts skeleton bones to glTF nodes.
  func get_godot_bone_node() -> Dictionary: pass

  ## Read the godot skeleton for this `GLTFSkeleton`.
  func get_godot_skeleton() -> Skeleton3D: pass

  ## Read the unique names for this `GLTFSkeleton`.
  func get_unique_names() -> String[]: pass

  ## Sets a `Dictionary` that maps skeleton bone indices to the indices of glTF nodes. This property is unused during import, and only set during export. In a glTF file, a bone is a node, so Godot converts skeleton bones to glTF nodes.
  func set_godot_bone_node(godot_bone_node: Dictionary) -> void: pass

  ## Set the unique names for this `GLTFSkeleton`.
  func set_unique_names(unique_names: String[]) -> void: pass

  ## Node indices used as joints in the skeleton.
  var joints: PackedInt32Array

  ## Root node indices of the skeleton.
  var roots: PackedInt32Array
