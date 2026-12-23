## A sphere shape collision that interacts with `SpringBoneSimulator3D`.
class SpringBoneCollisionSphere3D extends SpringBoneCollision3D:

  ## If `true`, the collision acts to trap the joint within the collision.
  var inside: bool

  ## The sphere's radius.
  var radius: float
