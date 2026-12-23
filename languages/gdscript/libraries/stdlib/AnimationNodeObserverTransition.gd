## Observer for events from `AnimationNodeTransition` instances.
class AnimationNodeObserverTransition extends AnimationNodeObserver:

  ## Emitted when transitioning out of a state. If crossfade time is greater than zero, emits when the crossfade finishes. Otherwise, emits immediately before `state_started` emits for the new state.
  signal state_finished(state: String)

  ## Emitted when a transition to a new state starts.
  signal state_started(state: String)
