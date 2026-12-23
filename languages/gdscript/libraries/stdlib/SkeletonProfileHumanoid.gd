## A humanoid `SkeletonProfile` preset.
class SkeletonProfileHumanoid extends SkeletonProfile:

  ## Overrides `SkeletonProfile.bone_size` on `SkeletonProfileHumanoid`. Defaults to `56`.
  var bone_size: int

  ## Overrides `SkeletonProfile.group_size` on `SkeletonProfileHumanoid`. Defaults to `4`.
  var group_size: int

  ## Overrides `SkeletonProfile.root_bone` on `SkeletonProfileHumanoid`. Defaults to `&"Root"`.
  var root_bone: StringName

  ## Overrides `SkeletonProfile.scale_base_bone` on `SkeletonProfileHumanoid`. Defaults to `&"Hips"`.
  var scale_base_bone: StringName
