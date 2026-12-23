## A node for driving body meshes from `XRBodyTracker` data.
class XRBodyModifier3D extends SkeletonModifier3D:

  ## The name of the `XRBodyTracker` registered with `XRServer` to obtain the body tracking data from.
  var body_tracker: StringName

  ## Specifies the body parts to update.
  var body_update: int

  ## Specifies the type of updates to perform on the bones.
  var bone_update: int

  ## The skeleton's upper body joints are updated.
  const BODY_UPDATE_UPPER_BODY = 1

  ## The skeleton's lower body joints are updated.
  const BODY_UPDATE_LOWER_BODY = 2

  ## The skeleton's hand joints are updated.
  const BODY_UPDATE_HANDS = 4

  ## The skeleton's bones are fully updated (both position and rotation) to match the tracked bones.
  const BONE_UPDATE_FULL = 0

  ## The skeleton's bones are only rotated to align with the tracked bones, preserving bone length.
  const BONE_UPDATE_ROTATION_ONLY = 1

  ## Represents the size of the `BoneUpdate` enum.
  const BONE_UPDATE_MAX = 2
