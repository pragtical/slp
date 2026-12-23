## Node supporting hand and finger tracking in OpenXR.
class OpenXRHand extends Node3D:

  ## Specify the type of updates to perform on the bone.
  var bone_update: int

  ## Specifies whether this node tracks the left or right hand of the player.
  var hand: int

  ## Set a `Skeleton3D` node for which the pose positions will be updated.
  var hand_skeleton: NodePath

  ## Set the motion range (if supported) limiting the hand motion.
  var motion_range: int

  ## Set the type of skeleton rig the `hand_skeleton` is compliant with.
  var skeleton_rig: int

  ## Tracking the player's left hand.
  const HAND_LEFT = 0

  ## Tracking the player's right hand.
  const HAND_RIGHT = 1

  ## Maximum supported hands.
  const HAND_MAX = 2

  ## When player grips, hand skeleton will form a full fist.
  const MOTION_RANGE_UNOBSTRUCTED = 0

  ## When player grips, hand skeleton conforms to the controller the player is holding.
  const MOTION_RANGE_CONFORM_TO_CONTROLLER = 1

  ## Maximum supported motion ranges.
  const MOTION_RANGE_MAX = 2

  ## An OpenXR compliant skeleton.
  const SKELETON_RIG_OPENXR = 0

  ## A `SkeletonProfileHumanoid` compliant skeleton.
  const SKELETON_RIG_HUMANOID = 1

  ## Maximum supported hands.
  const SKELETON_RIG_MAX = 2

  ## The skeletons bones are fully updated (both position and rotation) to match the tracked bones.
  const BONE_UPDATE_FULL = 0

  ## The skeletons bones are only rotated to align with the tracked bones, preserving bone length.
  const BONE_UPDATE_ROTATION_ONLY = 1

  ## Maximum supported bone update mode.
  const BONE_UPDATE_MAX = 2
