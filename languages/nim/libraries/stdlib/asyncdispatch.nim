import std/asyncdispatch

## This module implements asynchronous IO. This includes a dispatcher, a `Future` type implementation, and an `async` macro which allows asynchronous code to be written in a synchronous style with the `await` keyword.
module asyncdispatch

  ## Schedule `cbproc` to be called as soon as possible. The callback is called when control returns to the event loop.
  proc callSoon*(cbproc: proc () {.gcsafe.})

  ## Waits for completion of **all** events and processes them. Raises `ValueError` if there are no pending operations. In contrast to `poll` this processes as many events as are available until the timeout has elapsed.
  proc drain*(timeout = 500)

  ## Waits for completion events and processes them. Raises `ValueError` if there are no pending operations. This runs the underlying OS `epoll`:idx: or `kqueue`:idx: primitive only once.
  proc poll*(timeout = 500)

  ## Suspends the execution of the current async procedure for the next `ms` milliseconds.
  proc sleepAsync*(ms: int | float): owned(Future[void])

  ## Returns a future which will complete once `fut` completes or after `timeout` milliseconds has elapsed.
  proc withTimeout*(fut: Future[T], timeout: int): owned(Future[bool])

  ## Returns a future that will complete when all the string data from the specified future stream is retrieved.
  proc readAll*(future: FutureStream[string]): owned(Future[string])

  ## Begins a never ending global dispatcher poll loop.
  proc runForever*()

  ## **Blocks** the current thread until the specified future completes.
  proc waitFor*(fut: Future[T]): T

  ## Returns the current number of active file descriptors for the current event loop. This is a cheap operation that does not involve a system call.
  proc activeDescriptors*(): int
