## Observer for events from `AnimationNodeOneShot` instances.
class AnimationNodeObserverOneShot extends AnimationNodeObserver:

  ## Emitted when the one-shot has finished fading in. Only emitted if fade-in time is greater than zero.
  signal fade_in_finished()

  ## Emitted when the one-shot has started fading out. Only emitted if fade-out time is greater than zero.
  signal fade_out_started()

  ## Emitted when the one-shot has finished.
  signal finished()

  ## Emitted when the one-shot has started.
  signal started()
