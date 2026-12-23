## A tracked object.
class XRPositionalTracker extends XRTracker:

  ## Returns an input for this tracker. It can return a boolean, float or `Vector2` value depending on whether the input is a button, trigger or thumbstick/thumbpad.
  func get_input(name: StringName) -> Variant: pass

  ## Returns the current `XRPose` state object for the bound `name` pose.
  func get_pose(name: StringName) -> XRPose: pass

  ## Returns `true` if the tracker is available and is currently tracking the bound `name` pose.
  func has_pose(name: StringName) -> bool: pass

  ## Marks this pose as invalid, we don't clear the last reported state but it allows users to decide if trackers need to be hidden if we lose tracking or just remain at their last known position.
  func invalidate_pose(name: StringName) -> void: pass

  ## Changes the value for the given input. This method is called by an `XRInterface` implementation and should not be used directly.
  func set_input(name: StringName, value: Variant) -> void: pass

  ## Sets the transform, linear velocity, angular velocity and tracking confidence for the given pose. This method is called by an `XRInterface` implementation and should not be used directly.
  func set_pose(name: StringName, transform: Transform3D, linear_velocity: Vector3, angular_velocity: Vector3, tracking_confidence: int) -> void: pass

  ## Emitted when a button on this tracker is pressed. Note that many XR runtimes allow other inputs to be mapped to buttons.
  signal button_pressed(action_name: String)

  ## Emitted when a button on this tracker is released.
  signal button_released(action_name: String)

  ## Emitted when a trigger or similar input on this tracker changes value.
  signal input_float_changed(action_name: String, value: float)

  ## Emitted when a thumbstick or thumbpad on this tracker moves.
  signal input_vector2_changed(action_name: String, vector: Vector2)

  ## Emitted when the state of a pose tracked by this tracker changes.
  signal pose_changed(pose: XRPose)

  ## Emitted when a pose tracked by this tracker stops getting updated tracking data.
  signal pose_lost_tracking(pose: XRPose)

  ## Emitted when the profile of our tracker changes.
  signal profile_changed(role: String)

  ## Defines which hand this tracker relates to.
  var hand: int

  ## The profile associated with this tracker, interface dependent but will indicate the type of controller being tracked.
  var profile: String

  ## The hand this tracker is held in is unknown or not applicable.
  const TRACKER_HAND_UNKNOWN = 0

  ## This tracker is the left hand controller.
  const TRACKER_HAND_LEFT = 1

  ## This tracker is the right hand controller.
  const TRACKER_HAND_RIGHT = 2

  ## Represents the size of the `TrackerHand` enum.
  const TRACKER_HAND_MAX = 3
