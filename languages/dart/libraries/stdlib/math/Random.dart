import 'dart:math';

/// A generator of random bool, int, or double values.
///
/// The default implementation supplies a stream of pseudo-random bits that are not suitable for cryptographic purposes.
class Random {

  /// Creates a random number generator.
  ///
  /// The optional parameter `seed` is used to initialize the internal state of the generator. The implementation of the random stream can change between releases of the library.
  Random([ int? seed ]);

  /// Creates a cryptographically secure random number generator.
  ///
  /// If the program cannot provide a cryptographically secure source of random numbers, it throws an UnsupportedError.
  Random.secure();

  /// Generates a random boolean value.
  ///
  /// Example:
  bool nextBool();

  /// Generates a non-negative random floating point value uniformly distributed in the range from 0.0, inclusive, to 1.0, exclusive.
  ///
  /// Example:
  double nextDouble();

  /// Generates a non-negative random integer uniformly distributed in the range from 0, inclusive, to `max`, exclusive.
  ///
  /// Implementation note: The default implementation supports `max` values between 1 and (1<<32) inclusive.
  int nextInt(int max);

}
