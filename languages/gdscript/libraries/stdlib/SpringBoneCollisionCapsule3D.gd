## A capsule shape collision that interacts with `SpringBoneSimulator3D`.
class SpringBoneCollisionCapsule3D extends SpringBoneCollision3D:

  ## The capsule's full height, including the hemispheres.
  var height: float

  ## If `true`, the collision acts to trap the joint within the collision.
  var inside: bool

  ## The capsule's height, excluding the hemispheres. This is the height of the central cylindrical part in the middle of the capsule, and is the distance between the centers of the two hemispheres. This is a wrapper for `height`.
  var mid_height: float

  ## The capsule's radius.
  var radius: float
