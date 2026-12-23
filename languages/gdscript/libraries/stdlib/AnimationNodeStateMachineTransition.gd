## A transition within an `AnimationNodeStateMachine` connecting two `AnimationRootNode`s.
class AnimationNodeStateMachineTransition extends Resource:

  ## Emitted when `advance_condition` is changed.
  signal advance_condition_changed()

  ## Turn on auto advance when this condition is set. The provided name will become a boolean parameter on the `AnimationTree` that can be controlled from code (see [url=$DOCS_URL/tutorials/animation/animation_tree.html#controlling-from-code]Using AnimationTree[/url]). For example, if `AnimationTree.tree_root` is an `AnimationNodeStateMachine` and `advance_condition` is set to `"idle"`:
  var advance_condition: StringName

  ## Use an expression as a condition for state machine transitions. It is possible to create complex animation advance conditions for switching between states and gives much greater flexibility for creating complex state machines by directly interfacing with the script code.
  var advance_expression: String

  ## Determines whether the transition should be disabled, enabled when using `AnimationNodeStateMachinePlayback.travel`, or traversed automatically if the `advance_condition` and `advance_expression` checks are `true` (if assigned).
  var advance_mode: int

  ## If `true`, breaks the loop at the end of the loop cycle for transition, even if the animation is looping.
  var break_loop_at_end: bool

  ## Lower priority transitions are preferred when travelling through the tree via `AnimationNodeStateMachinePlayback.travel` or `advance_mode` is set to `ADVANCE_MODE_AUTO`.
  var priority: int

  ## If `true`, the destination animation is played back from the beginning when switched.
  var reset: bool

  ## The transition type.
  var switch_mode: int

  ## Ease curve for better control over cross-fade between this state and the next. Should be a unit `Curve`.
  var xfade_curve: Curve

  ## The time to cross-fade between this state and the next.
  var xfade_time: float

  ## Switch to the next state immediately. The current state will end and blend into the beginning of the new one.
  const SWITCH_MODE_IMMEDIATE = 0

  ## Switch to the next state immediately, but will seek the new state to the playback position of the old state.
  const SWITCH_MODE_SYNC = 1

  ## Wait for the current state playback to end, then switch to the beginning of the next state animation.
  const SWITCH_MODE_AT_END = 2

  ## Don't use this transition.
  const ADVANCE_MODE_DISABLED = 0

  ## Only use this transition during `AnimationNodeStateMachinePlayback.travel`.
  const ADVANCE_MODE_ENABLED = 1

  ## Automatically use this transition if the `advance_condition` and `advance_expression` checks are `true` (if assigned).
  const ADVANCE_MODE_AUTO = 2
