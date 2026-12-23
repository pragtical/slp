## A 2D capsule shape used for physics collision.
class CapsuleShape2D extends Shape2D:

  ## The capsule's full height, including the semicircles.
  var height: float

  ## The capsule's height, excluding the semicircles. This is the height of the central rectangular part in the middle of the capsule, and is the distance between the centers of the two semicircles. This is a wrapper for `height`.
  var mid_height: float

  ## The capsule's radius.
  var radius: float
