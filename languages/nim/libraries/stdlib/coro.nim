import std/coro

## Nim coroutines implementation, supports several context switching methods: ========  ============ ucontext  available on unix and alike (default) setjmp    available on unix and alike (x86/64 only) fibers    available and required on windows. ========  ============
module coro

  ## Stops coroutine execution and resumes no sooner than after `sleeptime` seconds. Until then other coroutines are executed.
  proc suspend*(sleepTime: float = 0)

  ## Schedule coroutine for execution. It does not run immediately.
  proc start*(c: proc(), stacksize: int = defaultStackSize): CoroutineRef

  ## Starts main coroutine scheduler loop which exits when all coroutines exit. Calling this proc starts execution of first coroutine.
  proc run*()

  ## Returns `true` if coroutine has not returned, `false` otherwise.
  proc alive*(c: CoroutineRef): bool

  ## Returns only after coroutine `c` has returned. `interval` is time in seconds how often.
  proc wait*(c: CoroutineRef, interval = 0.01)
