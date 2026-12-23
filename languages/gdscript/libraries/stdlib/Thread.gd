## A unit of execution in a process.
class Thread extends RefCounted:

  ## Returns the current `Thread`'s ID, uniquely identifying it among all threads. If the `Thread` has not started running or if `wait_to_finish` has been called, this returns an empty string.
  func get_id() -> String: pass

  ## Returns `true` if this `Thread` is currently running the provided function. This is useful for determining if `wait_to_finish` can be called without blocking the calling thread.
  func is_alive() -> bool: pass

  ## Returns `true` if the thread this method was called from is the main thread.
  static func is_main_thread() -> bool: pass

  ## Returns `true` if this `Thread` has been started. Once started, this will return `true` until it is joined using `wait_to_finish`. For checking if a `Thread` is still executing its task, use `is_alive`.
  func is_started() -> bool: pass

  ## Sets whether the thread safety checks the engine normally performs in methods of certain classes (e.g., `Node`) should happen on the current thread.
  static func set_thread_safety_checks_enabled(enabled: bool) -> void: pass

  ## Starts a new `Thread` that calls `callable`.
  func start(callable: Callable, priority: int = 1) -> int: pass

  ## Joins the `Thread` and waits for it to finish. Returns the output of the `Callable` passed to `start`.
  func wait_to_finish() -> Variant: pass

  ## A thread running with lower priority than normally.
  const PRIORITY_LOW = 0

  ## A thread with a standard priority.
  const PRIORITY_NORMAL = 1

  ## A thread running with higher priority than normally.
  const PRIORITY_HIGH = 2
