import std/random

## Nim's standard random number generator (RNG).
module random

  ## Computes a random `uint64` number using the given state.
  proc next*(r: var Rand): uint64

  ## The jump function for the generator.
  proc skipRandomNumbers*(s: var Rand)

  ## Returns a random integer in the range `0..max` using the given state.
  proc rand*(r: var Rand; max: Natural): int

  ## Returns a random integer in the range `0..max`.
  proc rand*(max: int): int

  ## Returns a random floating point number in the range `0.0..max` using the given state.
  proc rand*(r: var Rand; max: range[0.0 .. high(float)]): float

  ## Returns a random floating point number in the range `0.0..max`.
  proc rand*(max: float): float

  ## For a slice `a..b`, returns a value in the range `a..b` using the given state.
  proc rand*(r: var Rand; x: HSlice[T, T]): T

  ## For a slice `a..b`, returns a value in the range `a..b`.
  proc rand*(x: HSlice[T, T]): T

  ## Returns a random Ordinal in the range `low(T)..high(T)`.
  proc rand*(r: var Rand; t: typedesc[T]): T

  ## Returns a random Ordinal in the range `low(T)..high(T)`.
  proc rand*(t: typedesc[T]): T

  ## Returns a random element from the set `s` using the given state.
  proc sample*(r: var Rand; s: set[T]): T

  ## Returns a random element from the set `s`.
  proc sample*(s: set[T]): T

  ## Returns a random element from `a` using the given state.
  proc sample*(r: var Rand; a: openArray[T]): T

  ## Returns a random element from `a`.
  proc sample*(a: openArray[T]): lent T

  ## Returns an element from `a` using a cumulative distribution function (CDF) and the given state.
  proc sample*(r: var Rand; a: openArray[T]; cdf: openArray[U]): T

  ## Returns an element from `a` using a cumulative distribution function (CDF).
  proc sample*(a: openArray[T]; cdf: openArray[U]): T

  ## Returns a Gaussian random variate, with mean `mu` and standard deviation `sigma` using the given state.
  proc gauss*(r: var Rand; mu = 0.0; sigma = 1.0): float

  ## Returns a Gaussian random variate, with mean `mu` and standard deviation `sigma`.
  proc gauss*(mu = 0.0, sigma = 1.0): float

  ## Initializes a new `Rand <#Rand>`_ state using the given seed.
  proc initRand*(seed: int64): Rand

  ## Initializes the default random number generator with the given seed.
  proc randomize*(seed: int64)

  ## Shuffles a sequence of elements in-place using the given state.
  proc shuffle*(r: var Rand; x: var openArray[T])

  ## Shuffles a sequence of elements in-place.
  proc shuffle*(x: var openArray[T])
