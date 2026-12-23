/// Operations declared on `RandomNumberGenerator` by the Swift standard library.
extension RandomNumberGenerator {

  /// Call `RandomNumberGenerator.next` for a value of type `UInt64`.
  func next() -> UInt64

  /// Returns a value from a uniform, independent distribution of binary data.
  func next() -> T

  /// Returns a random value that is less than the given upper bound.
  func next(upperBound: T) -> T

}
