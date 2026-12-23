## A physics joint that attaches two 3D physics bodies at a single point, allowing them to freely rotate.
class PinJoint3D extends Joint3D:

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies. `PinJoint3D` has no rotational constraint, so there is no equivalent `get_applied_torque` method.
  func get_applied_force() -> float: pass

  ## Returns the value of the specified parameter.
  func get_param(param: int) -> float: pass

  ## Sets the value of the specified parameter.
  func set_param(param: int, value: float) -> void: pass

  ## The force with which the pinned objects stay in positional relation to each other. The higher, the stronger.
  var params/bias: float

  ## The force with which the pinned objects stay in velocity relation to each other. The higher, the stronger.
  var params/damping: float

  ## If above 0, this value is the maximum value for an impulse that this Joint3D produces.
  var params/impulse_clamp: float

  ## The force with which the pinned objects stay in positional relation to each other. The higher, the stronger.
  const PARAM_BIAS = 0

  ## The force with which the pinned objects stay in velocity relation to each other. The higher, the stronger.
  const PARAM_DAMPING = 1

  ## If above 0, this value is the maximum value for an impulse that this Joint3D produces.
  const PARAM_IMPULSE_CLAMP = 2
