## Awaits a specified signal.
class AwaitTweener extends Tweener:

  ## Sets the maximum time an `AwaitTweener` can wait for the signal. Can be used as a safeguard for signals that may never be emitted. If not specified, the tweener will wait indefinitely.
  func set_timeout(timeout: float) -> AwaitTweener: pass
