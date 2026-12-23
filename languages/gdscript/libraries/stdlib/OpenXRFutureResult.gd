## Result object tracking the asynchronous result of an OpenXR Future object.
class OpenXRFutureResult extends RefCounted:

  ## Cancel this future, this will interrupt and stop the asynchronous function.
  func cancel_future() -> void: pass

  ## Return the `XrFutureEXT` value this result relates to.
  func get_future() -> int: pass

  ## Returns the result value of our asynchronous function (if set by the extension). The type of this result value depends on the function being called. Consult the documentation of the relevant function.
  func get_result_value() -> Variant: pass

  ## Returns the status of this result.
  func get_status() -> int: pass

  ## Stores the result value we expose to the user.
  func set_result_value(result_value: Variant) -> void: pass

  ## Emitted when the asynchronous function is finished or has been cancelled.
  signal completed(result: OpenXRFutureResult)

  ## The asynchronous function is running.
  const RESULT_RUNNING = 0

  ## The asynchronous function has finished.
  const RESULT_FINISHED = 1

  ## The asynchronous function has been cancelled.
  const RESULT_CANCELLED = 2
