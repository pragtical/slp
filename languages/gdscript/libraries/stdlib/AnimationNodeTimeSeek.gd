## A time-seeking animation node used in `AnimationTree`.
class AnimationNodeTimeSeek extends AnimationNode:

  ## If `true`, some processes are executed to handle keys between seeks, such as calculating root motion and finding the nearest discrete key.
  var explicit_elapse: bool
