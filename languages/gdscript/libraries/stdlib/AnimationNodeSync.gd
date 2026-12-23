## Base class for `AnimationNode`s with multiple input ports that must be synchronized.
class AnimationNodeSync extends AnimationNode:

  ## If `false`, the blended animations' frame are stopped when the blend value is `0`.
  var sync: bool
