## Provides methods for generating pseudo-random numbers.
class RandomNumberGenerator extends RefCounted:

  ## Returns a random integer between `0` and the size of the array that is passed as a parameter. Each value in the array should be a non-negative floating-point number that represents the relative likelihood that it will be returned as an index. A higher value means the value is more likely to be returned as an index, while a value of `0` means it will never be returned as an index.
  func rand_weighted(weights: PackedFloat32Array) -> int: pass

  ## Returns a pseudo-random float between `0.0` and `1.0` (inclusive).
  func randf() -> float: pass

  ## Returns a pseudo-random float between `from` and `to` (inclusive).
  func randf_range(from: float, to: float) -> float: pass

  ## Returns a [url=https://en.wikipedia.org/wiki/Normal_distribution]normally-distributed[/url], pseudo-random floating-point number from the specified `mean` and a standard `deviation`. This is also known as a Gaussian distribution.
  func randfn(mean: float = 0.0, deviation: float = 1.0) -> float: pass

  ## Returns a pseudo-random 32-bit unsigned integer between `0` and `4294967295` (inclusive).
  func randi() -> int: pass

  ## Returns a pseudo-random 32-bit signed integer between `from` and `to` (inclusive).
  func randi_range(from: int, to: int) -> int: pass

  ## Sets up a time-based seed for this `RandomNumberGenerator` instance. Unlike the [@GlobalScope] random number generation functions, different `RandomNumberGenerator` instances can use different seeds.
  func randomize() -> void: pass

  ## Initializes the random number generator state based on the given seed value. A given seed will give a reproducible sequence of pseudo-random numbers.
  var seed: int

  ## The current state of the random number generator. Save and restore this property to restore the generator to a previous state:
  var state: int
