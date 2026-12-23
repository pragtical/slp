## Interpolates an abstract value and supplies it to a method called over time.
class MethodTweener extends Tweener:

  ## Sets the time in seconds after which the `MethodTweener` will start interpolating. By default there's no delay.
  func set_delay(delay: float) -> MethodTweener: pass

  ## Sets the type of used easing from `Tween.EaseType`. If not set, the default easing is used from the `Tween` that contains this Tweener.
  func set_ease(ease: int) -> MethodTweener: pass

  ## Sets the type of used transition from `Tween.TransitionType`. If not set, the default transition is used from the `Tween` that contains this Tweener.
  func set_trans(trans: int) -> MethodTweener: pass
