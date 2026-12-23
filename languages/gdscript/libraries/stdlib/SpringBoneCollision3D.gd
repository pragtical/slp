## A base class of the collision that interacts with `SpringBoneSimulator3D`.
class SpringBoneCollision3D extends Node3D:

  ## Get parent `Skeleton3D` node of the parent `SpringBoneSimulator3D` if found.
  func get_skeleton() -> Skeleton3D: pass

  ## The index of the attached bone.
  var bone: int

  ## The name of the attached bone.
  var bone_name: String

  ## Overrides `Node.physics_interpolation_mode` on `SpringBoneCollision3D`. Defaults to `2`.
  var physics_interpolation_mode: int

  ## The offset of the position from `Skeleton3D`'s `bone` pose position.
  var position_offset: Vector3

  ## The offset of the rotation from `Skeleton3D`'s `bone` pose rotation.
  var rotation_offset: Quaternion
