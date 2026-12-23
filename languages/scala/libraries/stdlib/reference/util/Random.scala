import scala.util.Random

/** Members of `scala.util.Random` from the Scala standard library. */
class Random {

  /** Returns the next pseudorandom, uniformly distributed boolean value from this random number generator's sequence. */
  def nextBoolean(): Boolean

  /** Generates random bytes and places them into a user-supplied byte array. */
  def nextBytes(bytes: Array[Byte]): Unit

  /** Generates `n` random bytes and returns them in a new array. */
  def nextBytes(n: Int): Array[Byte]

  /** Returns the next pseudorandom, uniformly distributed double value between 0.0 and 1.0 from this random number generator's sequence. */
  def nextDouble(): Double

  /** Returns the next pseudorandom, uniformly distributed double value between min (inclusive) and max (exclusive) from this random number generator's sequence. */
  def between(minInclusive: Double, maxExclusive: Double): Double

  /** Returns the next pseudorandom, uniformly distributed float value between 0.0 and 1.0 from this random number generator's sequence. */
  def nextFloat(): Float

  /** Returns the next pseudorandom, uniformly distributed float value between min (inclusive) and max (exclusive) from this random number generator's sequence. */
  def between(minInclusive: Float, maxExclusive: Float): Float

  /** Returns the next pseudorandom, Gaussian ("normally") distributed double value with mean 0.0 and standard deviation 1.0 from this random number generator's sequence. */
  def nextGaussian(): Double

  /** Returns the next pseudorandom, uniformly distributed int value from this random number generator's sequence. */
  def nextInt(): Int

  /** Returns a pseudorandom, uniformly distributed int value between 0 (inclusive) and the specified value (exclusive), drawn from this random number generator's sequence. */
  def nextInt(n: Int): Int

  /** Returns a pseudorandom, uniformly distributed int value between min (inclusive) and the specified value max (exclusive), drawn from this random number generator's sequence. */
  def between(minInclusive: Int, maxExclusive: Int): Int

  /** Returns the next pseudorandom, uniformly distributed long value from this random number generator's sequence. */
  def nextLong(): Long

  /** Returns a pseudorandom, uniformly distributed long value between 0 (inclusive) and the specified value (exclusive), drawn from this random number generator's sequence. */
  def nextLong(n: Long): Long

  /** Returns a pseudorandom, uniformly distributed long value between min (inclusive) and the specified value max (exclusive), drawn from this random number generator's sequence. */
  def between(minInclusive: Long, maxExclusive: Long): Long

  /** Returns a pseudorandomly generated String. This routine does not take any measures to preserve the randomness of the distribution in the face of factors like unicode's variable-length encoding, so please don't use this for anything important. It's primarily intended for generating test data. */
  def nextString(length: Int): String

  /** Returns the next pseudorandom, uniformly distributed value from the ASCII range 33-126. */
  def nextPrintableChar(): Char

  /** Returns a new collection of the same type in a randomly chosen order. */
  def shuffle(xs: IterableOnce[T])(implicit bf: BuildFrom[xs.type, T, C]): C

}
