## A tracked body in XR.
class XRBodyTracker extends XRPositionalTracker:

  ## Returns flags about the validity of the tracking data for the given body joint.
  func get_joint_flags(joint: int) -> int: pass

  ## Returns the transform for the given body joint.
  func get_joint_transform(joint: int) -> Transform3D: pass

  ## Sets flags about the validity of the tracking data for the given body joint.
  func set_joint_flags(joint: int, flags: int) -> void: pass

  ## Sets the transform for the given body joint.
  func set_joint_transform(joint: int, transform: Transform3D) -> void: pass

  ## The type of body tracking data captured.
  var body_flags: int

  ## If `true`, the body tracking data is valid.
  var has_tracking_data: bool

  ## Overrides `XRTracker.type` on `XRBodyTracker`. Defaults to `32`.
  var type: int

  ## Upper body tracking supported.
  const BODY_FLAG_UPPER_BODY_SUPPORTED = 1

  ## Lower body tracking supported.
  const BODY_FLAG_LOWER_BODY_SUPPORTED = 2

  ## Hand tracking supported.
  const BODY_FLAG_HANDS_SUPPORTED = 4

  ## Root joint.
  const JOINT_ROOT = 0

  ## Hips joint.
  const JOINT_HIPS = 1

  ## Spine joint.
  const JOINT_SPINE = 2

  ## Chest joint.
  const JOINT_CHEST = 3

  ## Upper chest joint.
  const JOINT_UPPER_CHEST = 4

  ## Neck joint.
  const JOINT_NECK = 5

  ## Head joint.
  const JOINT_HEAD = 6

  ## Head tip joint.
  const JOINT_HEAD_TIP = 7

  ## Left shoulder joint.
  const JOINT_LEFT_SHOULDER = 8

  ## Left upper arm joint.
  const JOINT_LEFT_UPPER_ARM = 9

  ## Left lower arm joint.
  const JOINT_LEFT_LOWER_ARM = 10

  ## Right shoulder joint.
  const JOINT_RIGHT_SHOULDER = 11

  ## Right upper arm joint.
  const JOINT_RIGHT_UPPER_ARM = 12

  ## Right lower arm joint.
  const JOINT_RIGHT_LOWER_ARM = 13

  ## Left upper leg joint.
  const JOINT_LEFT_UPPER_LEG = 14

  ## Left lower leg joint.
  const JOINT_LEFT_LOWER_LEG = 15

  ## Left foot joint.
  const JOINT_LEFT_FOOT = 16

  ## Left toes joint.
  const JOINT_LEFT_TOES = 17

  ## Right upper leg joint.
  const JOINT_RIGHT_UPPER_LEG = 18

  ## Right lower leg joint.
  const JOINT_RIGHT_LOWER_LEG = 19

  ## Right foot joint.
  const JOINT_RIGHT_FOOT = 20

  ## Right toes joint.
  const JOINT_RIGHT_TOES = 21

  ## Left hand joint.
  const JOINT_LEFT_HAND = 22

  ## Left palm joint.
  const JOINT_LEFT_PALM = 23

  ## Left wrist joint.
  const JOINT_LEFT_WRIST = 24

  ## Left thumb metacarpal joint.
  const JOINT_LEFT_THUMB_METACARPAL = 25

  ## Left thumb phalanx proximal joint.
  const JOINT_LEFT_THUMB_PHALANX_PROXIMAL = 26

  ## Left thumb phalanx distal joint.
  const JOINT_LEFT_THUMB_PHALANX_DISTAL = 27

  ## Left thumb tip joint.
  const JOINT_LEFT_THUMB_TIP = 28

  ## Left index finger metacarpal joint.
  const JOINT_LEFT_INDEX_FINGER_METACARPAL = 29

  ## Left index finger phalanx proximal joint.
  const JOINT_LEFT_INDEX_FINGER_PHALANX_PROXIMAL = 30

  ## Left index finger phalanx intermediate joint.
  const JOINT_LEFT_INDEX_FINGER_PHALANX_INTERMEDIATE = 31

  ## Left index finger phalanx distal joint.
  const JOINT_LEFT_INDEX_FINGER_PHALANX_DISTAL = 32

  ## Left index finger tip joint.
  const JOINT_LEFT_INDEX_FINGER_TIP = 33

  ## Left middle finger metacarpal joint.
  const JOINT_LEFT_MIDDLE_FINGER_METACARPAL = 34

  ## Left middle finger phalanx proximal joint.
  const JOINT_LEFT_MIDDLE_FINGER_PHALANX_PROXIMAL = 35

  ## Left middle finger phalanx intermediate joint.
  const JOINT_LEFT_MIDDLE_FINGER_PHALANX_INTERMEDIATE = 36

  ## Left middle finger phalanx distal joint.
  const JOINT_LEFT_MIDDLE_FINGER_PHALANX_DISTAL = 37

  ## Left middle finger tip joint.
  const JOINT_LEFT_MIDDLE_FINGER_TIP = 38

  ## Left ring finger metacarpal joint.
  const JOINT_LEFT_RING_FINGER_METACARPAL = 39

  ## Left ring finger phalanx proximal joint.
  const JOINT_LEFT_RING_FINGER_PHALANX_PROXIMAL = 40

  ## Left ring finger phalanx intermediate joint.
  const JOINT_LEFT_RING_FINGER_PHALANX_INTERMEDIATE = 41

  ## Left ring finger phalanx distal joint.
  const JOINT_LEFT_RING_FINGER_PHALANX_DISTAL = 42

  ## Left ring finger tip joint.
  const JOINT_LEFT_RING_FINGER_TIP = 43

  ## Left pinky finger metacarpal joint.
  const JOINT_LEFT_PINKY_FINGER_METACARPAL = 44

  ## Left pinky finger phalanx proximal joint.
  const JOINT_LEFT_PINKY_FINGER_PHALANX_PROXIMAL = 45

  ## Left pinky finger phalanx intermediate joint.
  const JOINT_LEFT_PINKY_FINGER_PHALANX_INTERMEDIATE = 46

  ## Left pinky finger phalanx distal joint.
  const JOINT_LEFT_PINKY_FINGER_PHALANX_DISTAL = 47

  ## Left pinky finger tip joint.
  const JOINT_LEFT_PINKY_FINGER_TIP = 48

  ## Right hand joint.
  const JOINT_RIGHT_HAND = 49

  ## Right palm joint.
  const JOINT_RIGHT_PALM = 50

  ## Right wrist joint.
  const JOINT_RIGHT_WRIST = 51

  ## Right thumb metacarpal joint.
  const JOINT_RIGHT_THUMB_METACARPAL = 52

  ## Right thumb phalanx proximal joint.
  const JOINT_RIGHT_THUMB_PHALANX_PROXIMAL = 53

  ## Right thumb phalanx distal joint.
  const JOINT_RIGHT_THUMB_PHALANX_DISTAL = 54

  ## Right thumb tip joint.
  const JOINT_RIGHT_THUMB_TIP = 55

  ## Right index finger metacarpal joint.
  const JOINT_RIGHT_INDEX_FINGER_METACARPAL = 56

  ## Right index finger phalanx proximal joint.
  const JOINT_RIGHT_INDEX_FINGER_PHALANX_PROXIMAL = 57

  ## Right index finger phalanx intermediate joint.
  const JOINT_RIGHT_INDEX_FINGER_PHALANX_INTERMEDIATE = 58

  ## Right index finger phalanx distal joint.
  const JOINT_RIGHT_INDEX_FINGER_PHALANX_DISTAL = 59

  ## Right index finger tip joint.
  const JOINT_RIGHT_INDEX_FINGER_TIP = 60

  ## Right middle finger metacarpal joint.
  const JOINT_RIGHT_MIDDLE_FINGER_METACARPAL = 61

  ## Right middle finger phalanx proximal joint.
  const JOINT_RIGHT_MIDDLE_FINGER_PHALANX_PROXIMAL = 62

  ## Right middle finger phalanx intermediate joint.
  const JOINT_RIGHT_MIDDLE_FINGER_PHALANX_INTERMEDIATE = 63

  ## Right middle finger phalanx distal joint.
  const JOINT_RIGHT_MIDDLE_FINGER_PHALANX_DISTAL = 64

  ## Right middle finger tip joint.
  const JOINT_RIGHT_MIDDLE_FINGER_TIP = 65

  ## Right ring finger metacarpal joint.
  const JOINT_RIGHT_RING_FINGER_METACARPAL = 66

  ## Right ring finger phalanx proximal joint.
  const JOINT_RIGHT_RING_FINGER_PHALANX_PROXIMAL = 67

  ## Right ring finger phalanx intermediate joint.
  const JOINT_RIGHT_RING_FINGER_PHALANX_INTERMEDIATE = 68

  ## Right ring finger phalanx distal joint.
  const JOINT_RIGHT_RING_FINGER_PHALANX_DISTAL = 69

  ## Right ring finger tip joint.
  const JOINT_RIGHT_RING_FINGER_TIP = 70

  ## Right pinky finger metacarpal joint.
  const JOINT_RIGHT_PINKY_FINGER_METACARPAL = 71

  ## Right pinky finger phalanx proximal joint.
  const JOINT_RIGHT_PINKY_FINGER_PHALANX_PROXIMAL = 72

  ## Right pinky finger phalanx intermediate joint.
  const JOINT_RIGHT_PINKY_FINGER_PHALANX_INTERMEDIATE = 73

  ## Right pinky finger phalanx distal joint.
  const JOINT_RIGHT_PINKY_FINGER_PHALANX_DISTAL = 74

  ## Right pinky finger tip joint.
  const JOINT_RIGHT_PINKY_FINGER_TIP = 75

  ## Lower chest joint.
  const JOINT_LOWER_CHEST = 76

  ## Left scapula joint.
  const JOINT_LEFT_SCAPULA = 77

  ## Left wrist twist joint.
  const JOINT_LEFT_WRIST_TWIST = 78

  ## Right scapula joint.
  const JOINT_RIGHT_SCAPULA = 79

  ## Right wrist twist joint.
  const JOINT_RIGHT_WRIST_TWIST = 80

  ## Left foot twist joint.
  const JOINT_LEFT_FOOT_TWIST = 81

  ## Left heel joint.
  const JOINT_LEFT_HEEL = 82

  ## Left middle foot joint.
  const JOINT_LEFT_MIDDLE_FOOT = 83

  ## Right foot twist joint.
  const JOINT_RIGHT_FOOT_TWIST = 84

  ## Right heel joint.
  const JOINT_RIGHT_HEEL = 85

  ## Right middle foot joint.
  const JOINT_RIGHT_MIDDLE_FOOT = 86

  ## Represents the size of the `Joint` enum.
  const JOINT_MAX = 87

  ## The joint's orientation data is valid.
  const JOINT_FLAG_ORIENTATION_VALID = 1

  ## The joint's orientation is actively tracked. May not be set if tracking has been temporarily lost.
  const JOINT_FLAG_ORIENTATION_TRACKED = 2

  ## The joint's position data is valid.
  const JOINT_FLAG_POSITION_VALID = 4

  ## The joint's position is actively tracked. May not be set if tracking has been temporarily lost.
  const JOINT_FLAG_POSITION_TRACKED = 8
