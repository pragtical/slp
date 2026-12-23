import std/isolation

## This module implements the `Isolated[T]` type for safe construction of isolated subgraphs that can be passed efficiently to different channels and threads.
module isolation

  ## Creates an isolated subgraph from the expression `value`. Isolation is checked at compile time.
  func isolate*(value: sink T): Isolated[T]

  ## Creates an isolated subgraph from the expression `value`.
  func unsafeIsolate*(value: sink T): Isolated[T]

  ## Returns the internal value of `src`. The value is moved from `src`.
  func extract*(src: var Isolated[T]): T
