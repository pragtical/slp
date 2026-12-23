## A 3D capsule shape used for physics collision.
class CapsuleShape3D extends Shape3D:

  ## The capsule's full height, including the hemispheres.
  var height: float

  ## The capsule's height, excluding the hemispheres. This is the height of the central cylindrical part in the middle of the capsule, and is the distance between the centers of the two hemispheres. This is a wrapper for `height`.
  var mid_height: float

  ## The capsule's radius.
  var radius: float
