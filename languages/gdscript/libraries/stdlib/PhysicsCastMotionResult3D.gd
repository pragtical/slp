## Stores the result of a shape motion cast query.
class PhysicsCastMotionResult3D extends RefCounted:

  ## The maximum fraction of the motion that can be made without a collision.
  var safe_fraction: float

  ## The minimum fraction of the distance that must be moved for a collision.
  var unsafe_fraction: float
