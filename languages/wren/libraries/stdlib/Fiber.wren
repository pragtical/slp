// Suspend and resume a computation. Use Fiber.new with a function and call the resulting fiber to start execution.
class Fiber {
  // Raises a runtime error with the provided message:
  static abort(message) {}

  // The currently executing fiber.
  // @return Fiber
  static current {}

  // Creates a new fiber that executes `function` in a separate coroutine when the fiber is run. Does not immediately start running the fiber.
  // @return Fiber
  static new(function) {}

  // Pauses the current fiber, and stops the interpreter. Control returns to the host application.
  static suspend() {}

  // Pauses the current fiber and transfers control to the parent fiber. "Parent" here means the last fiber that was started using `call` and not `transfer`.
  static yield() {}

  // Similar to `Fiber.yield` but provides a value to return to the parent fiber's `call`.
  static yield(value) {}

  // Starts or resumes the fiber if it is in a paused state. Equivalent to:
  call() {}

  // Start or resumes the fiber if it is in a paused state. If the fiber is being started for the first time, and its function takes a parameter, `value` is passed to it.
  call(value) {}

  // The error message that was passed when aborting the fiber, or `null` if the fiber has not been aborted.
  error {}

  // Whether the fiber's main function has completed and the fiber can no longer be run. This returns `false` if the fiber is currently running or has yielded.
  // @return Bool
  isDone {}

  // Tries to run the fiber. If a runtime error occurs in the called fiber, the error is captured and is returned as a string.
  try() {}

  // Tries to run the fiber. If a runtime error occurs in the called fiber, the error is captured and is returned as a string. If the fiber is being started for the first time, and its function takes a parameter, `value` is passed to it.
  try(value) {}

  // Pauses execution of the current running fiber, and transfers control to this fiber.
  transfer() {}

  // Pauses execution of the current running fiber, and transfers control to this fiber.
  transfer(value) {}

  // Transfer to this fiber, but set this fiber into an error state. The `fiber.error` value will be populated with the value in `error`.
  transferError(error) {}
}
