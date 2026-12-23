import std/threadpool
## Use `import std/threadpool` for threadpool support. The module provides `blockUntil`, `awaitAndThen`, `unsafeRead` and `blockUntilAny`.
module threadpool

  ## Waits until the value for `fv` arrives.
  proc blockUntil*(fv: var FlowVarBaseObj)

  ## Blocks until `fv` is available and then passes its value to `action`.
  proc awaitAndThen*(fv: FlowVar[T]; action: proc (x: T) {.closure.})

  ## Blocks until the value is available and then returns this value.
  proc unsafeRead*(fv: FlowVar[ref T]): ptr T

  ## Awaits any of the given `flowVars`. Returns the index of one `flowVar` for which a value arrived.
  proc blockUntilAny*(flowVars: openArray[FlowVarBase]): int

  ## Determines whether the specified `FlowVarBase`'s value is available.
  proc isReady*(fv: FlowVarBase): bool

  ## Sets the minimum thread pool size. The default value of this is 4.
  proc setMinPoolSize*(size: range[1..MaxThreadPoolSize])

  ## Sets the maximum thread pool size. The default value of this is `MaxThreadPoolSize <#MaxThreadPoolSize>`_.
  proc setMaxPoolSize*(size: range[1..MaxThreadPoolSize])

  ## Use this proc to determine quickly if a `spawn` or a direct call is preferable.
  proc preferSpawn*(): bool

  ## Always spawns a new task, so that the `call` is never executed on the calling thread.
  proc spawn*(call: sink typed)

  ## Always spawns a new task on the worker thread with `id`, so that the `call` is **always** executed on the thread.
  proc pinnedSpawn*(id: ThreadId; call: sink typed)

  ## Spawns a new task if a CPU core is ready, otherwise executes the call in the calling thread.
  template spawnX*(call)

  ## A parallel section can be used to execute a block in parallel.
  proc parallel*(body: untyped)

  ## A simple barrier to wait for all `spawn`ed tasks.
  proc sync*()
