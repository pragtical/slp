## This object contains all data related to a pose on a tracked object.
class XRPose extends RefCounted:

  ## Returns the `transform` with world scale and our reference frame applied. This is the transform used to position `XRNode3D` objects.
  func get_adjusted_transform() -> Transform3D: pass

  ## The angular velocity for this pose.
  var angular_velocity: Vector3

  ## If `true` our tracking data is up to date. If `false` we're no longer receiving new tracking data and our state is whatever that last valid state was.
  var has_tracking_data: bool

  ## The linear velocity of this pose.
  var linear_velocity: Vector3

  ## The name of this pose. Usually, this name is derived from an action map set up by the user. Godot also suggests some pose names that `XRInterface` objects are expected to implement:
  var name: StringName

  ## The tracking confidence for this pose, provides insight on how accurate the spatial positioning of this record is.
  var tracking_confidence: int

  ## The transform containing the original and transform as reported by the XR runtime.
  var transform: Transform3D

  ## No tracking information is available for this pose.
  const XR_TRACKING_CONFIDENCE_NONE = 0

  ## Tracking information may be inaccurate or estimated. For example, with inside out tracking this would indicate a controller may be (partially) obscured.
  const XR_TRACKING_CONFIDENCE_LOW = 1

  ## Tracking information is considered accurate and up to date.
  const XR_TRACKING_CONFIDENCE_HIGH = 2
