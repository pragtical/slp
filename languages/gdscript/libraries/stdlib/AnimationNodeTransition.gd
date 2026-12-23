## A transition within an `AnimationTree` connecting two `AnimationNode`s.
class AnimationNodeTransition extends AnimationNodeSync:

  ## Returns whether the animation breaks the loop at the end of the loop cycle for transition.
  func is_input_loop_broken_at_end(input: int) -> bool: pass

  ## Returns whether the animation restarts when the animation transitions from the other animation.
  func is_input_reset(input: int) -> bool: pass

  ## Returns `true` if auto-advance is enabled for the given `input` index.
  func is_input_set_as_auto_advance(input: int) -> bool: pass

  ## Enables or disables auto-advance for the given `input` index. If enabled, state changes to the next input after playing the animation once. If enabled for the last input state, it loops to the first.
  func set_input_as_auto_advance(input: int, enable: bool) -> void: pass

  ## If `true`, breaks the loop at the end of the loop cycle for transition, even if the animation is looping.
  func set_input_break_loop_at_end(input: int, enable: bool) -> void: pass

  ## If `true`, the destination animation is restarted when the animation transitions.
  func set_input_reset(input: int, enable: bool) -> void: pass

  ## If `true`, allows transition to the self state. When the reset option is enabled in input, the animation is restarted. If `false`, nothing happens on the transition to the self state.
  var allow_transition_to_self: bool

  ## The number of enabled input ports for this animation node.
  var input_count: int

  ## Determines how cross-fading between animations is eased. If empty, the transition will be linear. Should be a unit `Curve`.
  var xfade_curve: Curve

  ## Cross-fading time (in seconds) between each animation connected to the inputs.
  var xfade_time: float
