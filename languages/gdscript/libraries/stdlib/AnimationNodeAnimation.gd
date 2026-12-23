## An input animation for an `AnimationNodeBlendTree`.
class AnimationNodeAnimation extends AnimationRootNode:

  ## If `true`, on receiving a request to play an animation from the start, the first frame is not drawn, but only processed, and playback starts from the next frame.
  var advance_on_start: bool

  ## Animation to use as an output. It is one of the animations provided by `AnimationTree.anim_player`.
  var animation: StringName

  ## If `use_custom_timeline` is `true`, override the loop settings of the original `Animation` resource with the value.
  var loop_mode: int

  ## Determines the playback direction of the animation.
  var play_mode: int

  ## If `use_custom_timeline` is `true`, offset the start position of the animation.
  var start_offset: float

  ## If `true`, scales the time so that the length specified in `timeline_length` is one cycle.
  var stretch_time_scale: bool

  ## The length of the custom timeline.
  var timeline_length: float

  ## If `true`, `AnimationNode` provides an animation based on the `Animation` resource with some parameters adjusted.
  var use_custom_timeline: bool

  ## Plays animation in forward direction.
  const PLAY_MODE_FORWARD = 0

  ## Plays animation in backward direction.
  const PLAY_MODE_BACKWARD = 1
