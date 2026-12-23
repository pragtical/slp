// `-use-coroutines` enables V's experimental native coroutine scheduler for the C backend on macOS and Linux. A detached `go work()` queues work on the main OS thread. Call `coroutines.sleep()` to run queued work from the main function or suspend a coroutine. A zero duration gives the current ready tasks one turn. Blocking calls, including socket operations, block the scheduler's thread. An active `closure.Lifetime.frame()` tracks callbacks created on its own coroutine stack while other coroutines run.
module coroutines

  // sleep yields to the local coroutine scheduler, or sleeps the calling OS thread.
  pub fn sleep(duration time.Duration)
