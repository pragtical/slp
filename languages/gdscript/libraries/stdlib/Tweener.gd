## Abstract class for all Tweeners used by `Tween`.
class Tweener extends RefCounted:

  ## Emitted when the `Tweener` has just finished its job or became invalid (e.g. due to a freed object).
  signal finished()
