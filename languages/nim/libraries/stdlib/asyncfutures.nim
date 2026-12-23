import std/asyncfutures
## Use `import std/asyncfutures` for asyncfutures support. The module provides `getCallSoonProc`, `setCallSoonProc`, `callSoon` and `newFuture`.
module asyncfutures

  ## Get current implementation of `callSoon`.
  proc getCallSoonProc*(): (proc(cbproc: proc ())

  ## Change current implementation of `callSoon`. This is normally called when dispatcher from `asyncdispatcher` is initialized.
  proc setCallSoonProc*(p: (proc(cbproc: proc ()) {.gcsafe.}))

  ## Call `cbproc` "soon".
  proc callSoon*(cbproc: proc () {.gcsafe.})

  ## Creates a new future.
  proc newFuture*(fromProc: string = "unspecified"): owned(Future[T])

  ## Create a new `FutureVar`. This Future type is ideally suited for situations where you want to avoid unnecessary allocations of Futures.
  proc newFutureVar*(fromProc = "unspecified"): owned(FutureVar[T])

  ## Resets the `finished` status of `future`.
  proc clean*(future: FutureVar[T])

  ## Completes `future` with value `val`.
  proc complete*(future: Future[T], val: sink T)
  ## Completes `future` with value `val`.
  proc complete*(future: Future[void], val = Future[void].default)

  ## Completes a `FutureVar`.
  proc complete*(future: FutureVar[T])

  ## Completes a `FutureVar` with value `val`.
  proc complete*(future: FutureVar[T], val: sink T)

  ## Completes `future` with `error`.
  proc fail*(future: Future[T], error: ref Exception)
  ## Detach the completion callbacks registered on this future.
  proc clearCallbacks*(future: FutureBase)

  ## Adds the callbacks proc to be called when the future completes.
  proc addCallback*(future: FutureBase, cb: proc() {.closure, gcsafe.})

  ## Retrieves the value of `future`. Future must be finished otherwise this function will fail with a `ValueError` exception.
  proc read*(future: Future[T] | FutureVar[T]): lent T
  ## Retrieves the value of `future`. Future must be finished otherwise this function will fail with a `ValueError` exception.
  proc read*(future: Future[void] | FutureVar[void])

  ## Retrieves the exception stored in `future`.
  proc readError*(future: Future[T]): ref Exception

  ## Returns a mutable value stored in `future`.
  proc mget*(future: FutureVar[T]): var T

  ## Determines whether `future` has completed.
  proc finished*(future: FutureBase | FutureVar): bool

  ## Determines whether `future` completed with an error.
  proc failed*(future: FutureBase): bool

  ## Sets a callback on `future` which raises an exception if the future finished with an error.
  proc asyncCheck*(future: Future[T])

  ## Returns a future which will complete once all futures in `futs` complete. If the argument is empty, the returned future completes immediately.
  proc all*(futs: varargs[Future[T]]): auto
