## А node that dynamically copies the 3D transform of a bone in its parent `Skeleton3D`.
class ModifierBoneTarget3D extends SkeletonModifier3D:

  ## The index of the attached bone.
  var bone: int

  ## The name of the attached bone.
  var bone_name: String

  ## Overrides `Node.physics_interpolation_mode` on `ModifierBoneTarget3D`. Defaults to `2`.
  var physics_interpolation_mode: int
