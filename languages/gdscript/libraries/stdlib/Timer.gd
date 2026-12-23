## A countdown timer.
class Timer extends Node:

  ## Returns `true` if the timer is stopped or has not started.
  func is_stopped() -> bool: pass

  ## Starts the timer, or resets the timer if it was started already. Fails if the timer is not inside the scene tree. If `time_sec` is greater than `0`, this value is used for the `wait_time`.
  func start(time_sec: float = -1) -> void: pass

  ## Stops the timer. See also `paused`. Unlike `start`, this can safely be called if the timer is not inside the scene tree.
  func stop() -> void: pass

  ## Emitted when the timer reaches the end.
  signal timeout()

  ## If `true`, the timer will start immediately when it enters the scene tree.
  var autostart: bool

  ## If `true`, the timer will ignore `Engine.time_scale` and update with the real, elapsed time.
  var ignore_time_scale: bool

  ## If `true`, the timer will stop after reaching the end. Otherwise, as by default, the timer will automatically restart.
  var one_shot: bool

  ## If `true`, the timer is paused. A paused timer does not process until this property is set back to `false`, even when `start` is called. See also `stop`.
  var paused: bool

  ## Specifies when the timer is updated during the main loop.
  var process_callback: int

  ## The timer's remaining time in seconds. This is always `0` if the timer is stopped.
  var time_left: float

  ## The time required for the timer to end, in seconds. This property can also be set every time `start` is called.
  var wait_time: float

  ## Update the timer every physics process frame (see `Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS`).
  const TIMER_PROCESS_PHYSICS = 0

  ## Update the timer every process (rendered) frame (see `Node.NOTIFICATION_INTERNAL_PROCESS`).
  const TIMER_PROCESS_IDLE = 1
