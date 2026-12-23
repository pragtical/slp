import std/typedthreads

## Thread support for Nim. Threads allow multiple functions to execute concurrently.
module typedthreads

  ## Returns true if `t` is running.
  proc running*(t: Thread[TArg]): bool

  ## Returns the thread handle of `t`.
  proc handle*(t: Thread[TArg]): SysThread
  ## Begin executing the supplied thread procedure. Join the thread before releasing state that it still references.
  proc createThread*(t: var Thread[void], tp: proc () {.thread, nimcall.})
