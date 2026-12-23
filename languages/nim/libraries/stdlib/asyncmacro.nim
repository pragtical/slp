import std/asyncmacro

## Implements the `async` and `multisync` macros for `asyncdispatch`.
module asyncmacro
  ## Suspend the current asynchronous operation until the future completes, propagating its result or failure.
  template await*(f: typed): untyped
  ## Suspend the current asynchronous operation until the future completes, propagating its result or failure.
  template await*(f: Future[T]): auto

  ## Macro which processes async procedures into the appropriate iterators and yield statements.
  macro async*(prc: untyped): untyped

  ## Macro which processes async procedures into both asynchronous and synchronous procedures.
  macro multisync*(prc: untyped): untyped
