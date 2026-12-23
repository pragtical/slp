## One-shot timer.
class SceneTreeTimer extends RefCounted:

  ## Emitted when the timer reaches 0.
  signal timeout()

  ## The time remaining (in seconds).
  var time_left: float
