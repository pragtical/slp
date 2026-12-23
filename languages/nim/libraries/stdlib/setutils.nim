import std/setutils

## This module adds functionality for the built-in `set` type.
module setutils

  ## Returns a built-in set from the elements of the iterable `iter`.
  template toSet*(iter: untyped): untyped

  ## Returns a set containing all elements in `U`.
  func fullSet*(U: typedesc[T]): set[T]

  ## Returns the set complement of `a`.
  func complement*(s: set[T]): set[T]

  ## Toggles the existence of each value of `y` in `x`. If any element in `y` is also in `x`, it is excluded from `x`; otherwise it is included. Equivalent to `x = symmetricDifference(x, y)`.
  proc toggle*(x: var set[T], y: set[T])
