## A node for driving hand meshes from `XRHandTracker` data.
class XRHandModifier3D extends SkeletonModifier3D:

  ## Specifies the type of updates to perform on the bones.
  var bone_update: int

  ## The name of the `XRHandTracker` registered with `XRServer` to obtain the hand tracking data from.
  var hand_tracker: StringName

  ## The skeleton's bones are fully updated (both position and rotation) to match the tracked bones.
  const BONE_UPDATE_FULL = 0

  ## The skeleton's bones are only rotated to align with the tracked bones, preserving bone length.
  const BONE_UPDATE_ROTATION_ONLY = 1

  ## Represents the size of the `BoneUpdate` enum.
  const BONE_UPDATE_MAX = 2
