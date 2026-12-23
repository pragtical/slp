## A tracked hand in XR.
class XRHandTracker extends XRPositionalTracker:

  ## Returns the angular velocity for the given hand joint.
  func get_hand_joint_angular_velocity(joint: int) -> Vector3: pass

  ## Returns flags about the validity of the tracking data for the given hand joint.
  func get_hand_joint_flags(joint: int) -> int: pass

  ## Returns the linear velocity for the given hand joint.
  func get_hand_joint_linear_velocity(joint: int) -> Vector3: pass

  ## Returns the radius of the given hand joint.
  func get_hand_joint_radius(joint: int) -> float: pass

  ## Returns the transform for the given hand joint.
  func get_hand_joint_transform(joint: int) -> Transform3D: pass

  ## Sets the angular velocity for the given hand joint.
  func set_hand_joint_angular_velocity(joint: int, angular_velocity: Vector3) -> void: pass

  ## Sets flags about the validity of the tracking data for the given hand joint.
  func set_hand_joint_flags(joint: int, flags: int) -> void: pass

  ## Sets the linear velocity for the given hand joint.
  func set_hand_joint_linear_velocity(joint: int, linear_velocity: Vector3) -> void: pass

  ## Sets the radius of the given hand joint.
  func set_hand_joint_radius(joint: int, radius: float) -> void: pass

  ## Sets the transform for the given hand joint.
  func set_hand_joint_transform(joint: int, transform: Transform3D) -> void: pass

  ## Overrides `XRPositionalTracker.hand` on `XRHandTracker`. Defaults to `1`.
  var hand: int

  ## The source of the hand tracking data.
  var hand_tracking_source: int

  ## If `true`, the hand tracking data is valid.
  var has_tracking_data: bool

  ## Overrides `XRTracker.type` on `XRHandTracker`. Defaults to `16`.
  var type: int

  ## The source of hand tracking data is unknown.
  const HAND_TRACKING_SOURCE_UNKNOWN = 0

  ## The source of hand tracking data is unobstructed, meaning that an accurate method of hand tracking is used. These include optical hand tracking, data gloves, etc.
  const HAND_TRACKING_SOURCE_UNOBSTRUCTED = 1

  ## The source of hand tracking data is a controller, meaning that joint positions are inferred from controller inputs.
  const HAND_TRACKING_SOURCE_CONTROLLER = 2

  ## No hand tracking data is tracked, this either means the hand is obscured, the controller is turned off, or tracking is not supported for the current input type.
  const HAND_TRACKING_SOURCE_NOT_TRACKED = 3

  ## Represents the size of the `HandTrackingSource` enum.
  const HAND_TRACKING_SOURCE_MAX = 4

  ## Palm joint.
  const HAND_JOINT_PALM = 0

  ## Wrist joint.
  const HAND_JOINT_WRIST = 1

  ## Thumb metacarpal joint.
  const HAND_JOINT_THUMB_METACARPAL = 2

  ## Thumb phalanx proximal joint.
  const HAND_JOINT_THUMB_PHALANX_PROXIMAL = 3

  ## Thumb phalanx distal joint.
  const HAND_JOINT_THUMB_PHALANX_DISTAL = 4

  ## Thumb tip joint.
  const HAND_JOINT_THUMB_TIP = 5

  ## Index finger metacarpal joint.
  const HAND_JOINT_INDEX_FINGER_METACARPAL = 6

  ## Index finger phalanx proximal joint.
  const HAND_JOINT_INDEX_FINGER_PHALANX_PROXIMAL = 7

  ## Index finger phalanx intermediate joint.
  const HAND_JOINT_INDEX_FINGER_PHALANX_INTERMEDIATE = 8

  ## Index finger phalanx distal joint.
  const HAND_JOINT_INDEX_FINGER_PHALANX_DISTAL = 9

  ## Index finger tip joint.
  const HAND_JOINT_INDEX_FINGER_TIP = 10

  ## Middle finger metacarpal joint.
  const HAND_JOINT_MIDDLE_FINGER_METACARPAL = 11

  ## Middle finger phalanx proximal joint.
  const HAND_JOINT_MIDDLE_FINGER_PHALANX_PROXIMAL = 12

  ## Middle finger phalanx intermediate joint.
  const HAND_JOINT_MIDDLE_FINGER_PHALANX_INTERMEDIATE = 13

  ## Middle finger phalanx distal joint.
  const HAND_JOINT_MIDDLE_FINGER_PHALANX_DISTAL = 14

  ## Middle finger tip joint.
  const HAND_JOINT_MIDDLE_FINGER_TIP = 15

  ## Ring finger metacarpal joint.
  const HAND_JOINT_RING_FINGER_METACARPAL = 16

  ## Ring finger phalanx proximal joint.
  const HAND_JOINT_RING_FINGER_PHALANX_PROXIMAL = 17

  ## Ring finger phalanx intermediate joint.
  const HAND_JOINT_RING_FINGER_PHALANX_INTERMEDIATE = 18

  ## Ring finger phalanx distal joint.
  const HAND_JOINT_RING_FINGER_PHALANX_DISTAL = 19

  ## Ring finger tip joint.
  const HAND_JOINT_RING_FINGER_TIP = 20

  ## Pinky finger metacarpal joint.
  const HAND_JOINT_PINKY_FINGER_METACARPAL = 21

  ## Pinky finger phalanx proximal joint.
  const HAND_JOINT_PINKY_FINGER_PHALANX_PROXIMAL = 22

  ## Pinky finger phalanx intermediate joint.
  const HAND_JOINT_PINKY_FINGER_PHALANX_INTERMEDIATE = 23

  ## Pinky finger phalanx distal joint.
  const HAND_JOINT_PINKY_FINGER_PHALANX_DISTAL = 24

  ## Pinky finger tip joint.
  const HAND_JOINT_PINKY_FINGER_TIP = 25

  ## Represents the size of the `HandJoint` enum.
  const HAND_JOINT_MAX = 26

  ## The hand joint's orientation data is valid.
  const HAND_JOINT_FLAG_ORIENTATION_VALID = 1

  ## The hand joint's orientation is actively tracked. May not be set if tracking has been temporarily lost.
  const HAND_JOINT_FLAG_ORIENTATION_TRACKED = 2

  ## The hand joint's position data is valid.
  const HAND_JOINT_FLAG_POSITION_VALID = 4

  ## The hand joint's position is actively tracked. May not be set if tracking has been temporarily lost.
  const HAND_JOINT_FLAG_POSITION_TRACKED = 8

  ## The hand joint's linear velocity data is valid.
  const HAND_JOINT_FLAG_LINEAR_VELOCITY_VALID = 16

  ## The hand joint's angular velocity data is valid.
  const HAND_JOINT_FLAG_ANGULAR_VELOCITY_VALID = 32
