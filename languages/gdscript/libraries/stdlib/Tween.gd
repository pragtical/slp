## Lightweight object used for general-purpose animation via script, using `Tweener`s.
class Tween extends RefCounted:

  ## Binds this `Tween` with the given `node`. `Tween`s are processed directly by the `SceneTree`, so they run independently of the animated nodes. When you bind a `Node` with the `Tween`, the `Tween` will halt the animation when the object is not inside tree and the `Tween` will be automatically killed when the bound object is freed. Also `TWEEN_PAUSE_BOUND` will make the pausing behavior dependent on the bound node.
  func bind_node(node: Node) -> Tween: pass

  ## Used to chain two `Tweener`s after `set_parallel` is called with `true`.
  func chain() -> Tween: pass

  ## Processes the `Tween` by the given `delta` value, in seconds. This is mostly useful for manual control when the `Tween` is paused. It can also be used to end the `Tween` animation immediately, by setting `delta` longer than the whole duration of the `Tween` animation.
  func custom_step(delta: float) -> bool: pass

  ## Returns the number of remaining loops for this `Tween` (see `set_loops`). A return value of `-1` indicates an infinitely looping `Tween`, and a return value of `0` indicates that the `Tween` has already finished.
  func get_loops_left() -> int: pass

  ## Returns the total time in seconds the `Tween` has been animating (i.e. the time since it started, not counting pauses etc.). The time is affected by `set_speed_scale`, and `stop` will reset it to `0`.
  func get_total_elapsed_time() -> float: pass

  ## Returns `true` if any `Tweener` has been added to the `Tween` and the `Tween` is valid. Useful when tweeners are added dynamically and the tween can end up empty. Killing an empty tween before it starts will prevent errors.
  func has_tweeners() -> bool: pass

  ## This method can be used for manual interpolation of a value, when you don't want `Tween` to do animating for you. It's similar to [method @GlobalScope.lerp], but with support for custom transition and easing.
  static func interpolate_value(initial_value: Variant, delta_value: Variant, elapsed_time: float, duration: float, trans_type: int, ease_type: int) -> Variant: pass

  ## Returns whether the `Tween` is currently running, i.e. it wasn't paused and it's not finished.
  func is_running() -> bool: pass

  ## Returns whether the `Tween` is valid. A valid `Tween` is a `Tween` contained by the scene tree (i.e. the array from `SceneTree.get_processed_tweens` will contain this `Tween`). A `Tween` might become invalid when it has finished tweening, is killed, or when created with `Tween.new()`. Invalid `Tween`s can't have `Tweener`s appended.
  func is_valid() -> bool: pass

  ## Aborts all tweening operations and invalidates the `Tween`.
  func kill() -> void: pass

  ## Makes the next `Tweener` run parallelly to the previous one.
  func parallel() -> Tween: pass

  ## Pauses the tweening. The animation can be resumed by using `play`.
  func pause() -> void: pass

  ## Resumes a paused or stopped `Tween`.
  func play() -> void: pass

  ## Sets the default ease type for `PropertyTweener`s and `MethodTweener`s appended after this method.
  func set_ease(ease: int) -> Tween: pass

  ## If `ignore` is `true`, the tween will ignore `Engine.time_scale` and update with the real, elapsed time. This affects all `Tweener`s and their delays. Default value is `false`.
  func set_ignore_time_scale(ignore: bool = true) -> Tween: pass

  ## Sets the number of times the tweening sequence will be repeated, i.e. `set_loops(2)` will run the animation twice.
  func set_loops(loops: int = 0) -> Tween: pass

  ## If `parallel` is `true`, the `Tweener`s appended after this method will by default run simultaneously, as opposed to sequentially.
  func set_parallel(parallel: bool = true) -> Tween: pass

  ## Determines the behavior of the `Tween` when the `SceneTree` is paused.
  func set_pause_mode(mode: int) -> Tween: pass

  ## Determines whether the `Tween` should run after process frames (see `Node._process`) or physics frames (see `Node._physics_process`).
  func set_process_mode(mode: int) -> Tween: pass

  ## Scales the speed of tweening. This affects all `Tweener`s and their delays.
  func set_speed_scale(speed: float) -> Tween: pass

  ## Sets the default transition type for `PropertyTweener`s and `MethodTweener`s appended after this method.
  func set_trans(trans: int) -> Tween: pass

  ## Stops the tweening and resets the `Tween` to its initial state. This will not remove any appended `Tweener`s.
  func stop() -> void: pass

  ## Creates and appends an `AwaitTweener`. This method can be used to await a signal to be emitted and create asynchronous animations or cutscenes.
  func tween_await(signal: Signal) -> AwaitTweener: pass

  ## Creates and appends a `CallbackTweener`. This method can be used to call an arbitrary method in any object. Use `Callable.bind` to bind additional arguments for the call.
  func tween_callback(callback: Callable) -> CallbackTweener: pass

  ## Creates and appends an `IntervalTweener`. This method can be used to create delays in the tween animation, as an alternative to using the delay in other `Tweener`s, or when there's no animation (in which case the `Tween` acts as a timer). `time` is the length of the interval, in seconds.
  func tween_interval(time: float) -> IntervalTweener: pass

  ## Creates and appends a `MethodTweener`. This method is similar to a combination of `tween_callback` and `tween_property`. It calls a method over time with a tweened value provided as an argument. The value is tweened between `from` and `to` over the time specified by `duration`, in seconds. Use `Callable.bind` to bind additional arguments for the call. You can use `MethodTweener.set_ease` and `MethodTweener.set_trans` to tweak the easing and transition of the value or `MethodTweener.set_delay` to delay the tweening.
  func tween_method(method: Callable, from: Variant, to: Variant, duration: float) -> MethodTweener: pass

  ## Creates and appends a `PropertyTweener`. This method tweens a `property` of an `object` between an initial value and `final_val` in a span of time equal to `duration`, in seconds. The initial value by default is the property's value at the time the tweening of the `PropertyTweener` starts.
  func tween_property(object: Object, property: NodePath, final_val: Variant, duration: float) -> PropertyTweener: pass

  ## Creates and appends a `SubtweenTweener`. This method can be used to nest `subtween` within this `Tween`, allowing for the creation of more complex and composable sequences.
  func tween_subtween(subtween: Tween) -> SubtweenTweener: pass

  ## Emitted when the `Tween` has finished all tweening. Never emitted when the `Tween` is set to infinite looping (see `set_loops`).
  signal finished()

  ## Emitted when a full loop is complete (see `set_loops`), providing the loop index. This signal is not emitted after the final loop, use `finished` instead for this case.
  signal loop_finished(loop_count: int)

  ## Emitted when one step of the `Tween` is complete, providing the step index. One step is either a single `Tweener` or a group of `Tweener`s running in parallel.
  signal step_finished(idx: int)

  ## The `Tween` updates after each physics frame (see `Node._physics_process`).
  const TWEEN_PROCESS_PHYSICS = 0

  ## The `Tween` updates after each process frame (see `Node._process`).
  const TWEEN_PROCESS_IDLE = 1

  ## If the `Tween` has a bound node, it will process when that node can process (see `Node.process_mode`). Otherwise it's the same as `TWEEN_PAUSE_STOP`.
  const TWEEN_PAUSE_BOUND = 0

  ## If `SceneTree` is paused, the `Tween` will also pause.
  const TWEEN_PAUSE_STOP = 1

  ## The `Tween` will process regardless of whether `SceneTree` is paused.
  const TWEEN_PAUSE_PROCESS = 2

  ## The animation is interpolated linearly.
  const TRANS_LINEAR = 0

  ## The animation is interpolated using a sine function.
  const TRANS_SINE = 1

  ## The animation is interpolated with a quintic (to the power of 5) function.
  const TRANS_QUINT = 2

  ## The animation is interpolated with a quartic (to the power of 4) function.
  const TRANS_QUART = 3

  ## The animation is interpolated with a quadratic (to the power of 2) function.
  const TRANS_QUAD = 4

  ## The animation is interpolated with an exponential (to the power of x) function.
  const TRANS_EXPO = 5

  ## The animation is interpolated with elasticity, wiggling around the edges.
  const TRANS_ELASTIC = 6

  ## The animation is interpolated with a cubic (to the power of 3) function.
  const TRANS_CUBIC = 7

  ## The animation is interpolated with a function using square roots.
  const TRANS_CIRC = 8

  ## The animation is interpolated by bouncing at the end.
  const TRANS_BOUNCE = 9

  ## The animation is interpolated backing out at ends.
  const TRANS_BACK = 10

  ## The animation is interpolated like a spring towards the end.
  const TRANS_SPRING = 11

  ## The interpolation starts slowly and speeds up towards the end.
  const EASE_IN = 0

  ## The interpolation starts quickly and slows down towards the end.
  const EASE_OUT = 1

  ## A combination of `EASE_IN` and `EASE_OUT`. The interpolation is slowest at both ends.
  const EASE_IN_OUT = 2

  ## A combination of `EASE_IN` and `EASE_OUT`. The interpolation is fastest at both ends.
  const EASE_OUT_IN = 3
