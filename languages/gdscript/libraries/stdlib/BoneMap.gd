## Describes a mapping of bone names for retargeting `Skeleton3D` into common names defined by a `SkeletonProfile`.
class BoneMap extends Resource:

  ## Returns a profile bone name having `skeleton_bone_name`. If not found, an empty `StringName` will be returned.
  func find_profile_bone_name(skeleton_bone_name: StringName) -> StringName: pass

  ## Returns a skeleton bone name is mapped to `profile_bone_name`.
  func get_skeleton_bone_name(profile_bone_name: StringName) -> StringName: pass

  ## Maps a skeleton bone name to `profile_bone_name`.
  func set_skeleton_bone_name(profile_bone_name: StringName, skeleton_bone_name: StringName) -> void: pass

  ## This signal is emitted when change the key value in the `BoneMap`. This is used to validate mapping and to update `BoneMap` editor.
  signal bone_map_updated()

  ## This signal is emitted when change the value in profile or change the reference of profile. This is used to update key names in the `BoneMap` and to redraw the `BoneMap` editor.
  signal profile_updated()

  ## A `SkeletonProfile` of the mapping target. Key names in the `BoneMap` are synchronized with it.
  var profile: SkeletonProfile
