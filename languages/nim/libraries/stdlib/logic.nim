import std/logic

## This module provides further logic operators like 'forall' and 'exists' They are only supported in `.ensures` etc pragmas.
module logic
  ## Express that the predicate holds for every value in the supplied domain.
  proc forall*(args: varargs[untyped]): bool
  ## Refer to the value on entry when describing the postcondition of a routine.
  proc old*(x: T): T
