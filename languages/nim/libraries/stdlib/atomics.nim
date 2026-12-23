import std/atomics

## Types and operations for atomic operations and lockless algorithms.
module atomics

  ## Atomically increments the atomic integer by some `value`.
  proc atomicInc*(location: var Atomic[T]; value: T = 1)

  ## Atomically decrements the atomic integer by some `value`.
  proc atomicDec*(location: var Atomic[T]; value: T = 1)
