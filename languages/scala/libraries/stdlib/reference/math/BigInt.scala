import scala.math.BigInt

/** Members of `scala.math.BigInt` from the Scala standard library. */
class BigInt {

  /** Constructs a `BigInt` whose value is equal to that of the specified integer value. */
  def apply(i: Int): BigInt

  /** Constructs a `BigInt` whose value is equal to that of the specified long value. */
  def apply(l: Long): BigInt

  /** Translates a byte array containing the two's-complement binary representation of a `BigInt` into a `BigInt`. */
  def apply(x: Array[Byte]): BigInt

  /** Translates the sign-magnitude representation of a `BigInt` into a `BigInt`. */
  def apply(signum: Int, magnitude: Array[Byte]): BigInt

  /** Constructs a randomly generated positive `BigInt` that is probably prime, with the specified `bitLength`. */
  def apply(bitlength: Int, certainty: Int, rnd: scala.util.Random): BigInt

  /** Constructs a randomly generated `BigInt`, uniformly distributed over the range `0` to `(2 ^ numBits - 1)`, inclusive. */
  def apply(numbits: Int, rnd: scala.util.Random): BigInt

  /** Translates the decimal `String` representation of a `BigInt` into a `BigInt`. */
  def apply(x: String): BigInt

  /** Translates the string representation of a `BigInt` in the specified `radix` into a `BigInt`. */
  def apply(x: String, radix: Int): BigInt

  /** Translates a `java.math.BigInteger` into a `BigInt`. */
  def apply(x: BigInteger): BigInt

  /** Returns a positive `BigInt` that is probably prime, with the specified `bitLength`. */
  def probablePrime(bitLength: Int, rnd: scala.util.Random): BigInt

  /** Implicit conversion from `Int` to `BigInt`. */
  def int2bigInt(i: Int): BigInt

  /** Implicit conversion from `Long` to `BigInt`. */
  def long2bigInt(l: Long): BigInt

  /** Implicit conversion from `java.math.BigInteger` to `scala.BigInt`. */
  def javaBigInteger2bigInt(x: BigInteger): BigInt

  /** Returns the hash code for this `BigInt`. */
  def hashCode(): Int

  /** Returns `true` iff this can be represented exactly by `scala.Float`; otherwise returns `false`. */
  def isValidFloat(): Boolean

  /** Returns `true` iff this can be represented exactly by `scala.Double`; otherwise returns `false`. */
  def isValidDouble(): Boolean

  /** Compares this `BigInt` with the specified `BigInt` for equality. */
  def equals(that: BigInt): Boolean

  /** Compares this `BigInt` with the specified `BigInt`. */
  def compare(that: BigInt): Int

  /** Returns the greatest common divisor of abs(this) and abs(that) */
  def gcd(that: BigInt): BigInt

  /** Returns a `BigInt` whose value is (this mod that). This method differs from `%` in that it always returns a non-negative `BigInt`. @param that A positive number */
  def mod(that: BigInt): BigInt

  /** Returns the minimum of this and that */
  def min(that: BigInt): BigInt

  /** Returns the maximum of this and that */
  def max(that: BigInt): BigInt

  /** Returns a BigInt whose value is (<tt>this</tt> raised to the power of <tt>exp</tt>). */
  def pow(exp: Int): BigInt

  /** Returns a BigInt whose value is (<tt>this</tt> raised to the power of <tt>exp</tt> modulo <tt>m</tt>). */
  def modPow(exp: BigInt, m: BigInt): BigInt

  /** Returns a BigInt whose value is (the inverse of <tt>this</tt> modulo <tt>m</tt>). */
  def modInverse(m: BigInt): BigInt

  /** Returns the absolute value of this `BigInt`. */
  def abs(): BigInt

  /** Returns the sign of this `BigInt`; -1 if it is less than 0, +1 if it is greater than 0, 0 if it is equal to 0. */
  def signum(): Int

  /** Returns the sign of this `BigInt`; -1 if it is less than 0, +1 if it is greater than 0, 0 if it is equal to 0. */
  def sign(): BigInt

  /** Returns `true` if and only if the designated bit is set. */
  def testBit(n: Int): Boolean

  /** Returns a `BigInt` whose value is equivalent to this `BigInt` with the designated bit set. */
  def setBit(n: Int): BigInt

  /** Returns a `BigInt` whose value is equivalent to this `BigInt` with the designated bit cleared. */
  def clearBit(n: Int): BigInt

  /** Returns a `BigInt` whose value is equivalent to this `BigInt` with the designated bit flipped. */
  def flipBit(n: Int): BigInt

  /** Returns the index of the rightmost (lowest-order) one bit in this `BigInt` (the number of zero bits to the right of the rightmost one bit). */
  def lowestSetBit(): Int

  /** Returns the number of bits in the minimal two's-complement representation of this `BigInt`, excluding a sign bit. */
  def bitLength(): Int

  /** Returns the number of bits in the two's complement representation of this `BigInt` that differ from its sign bit. */
  def bitCount(): Int

  /** Returns `true` if this `BigInt` is probably prime, `false` if it's definitely composite. @param certainty a measure of the uncertainty that the caller is willing to tolerate: if the call returns `true` the probability that this `BigInt` is prime exceeds (1 - 1/2 ^ certainty). The execution time of this method is proportional to the value of this parameter. */
  def isProbablePrime(certainty: Int): Boolean

  /** Converts this `BigInt` to a `Byte`. If the `BigInt` is too big to fit in a `Byte`, only the low-order 8 bits are returned. Note that this conversion can lose information about the overall magnitude of the `BigInt` value as well as return a result with the opposite sign. */
  def byteValue(): Byte

  /** Converts this `BigInt` to a `Short`. If the `BigInt` is too big to fit in a `Short`, only the low-order 16 bits are returned. Note that this conversion can lose information about the overall magnitude of the `BigInt` value as well as return a result with the opposite sign. */
  def shortValue(): Short

  /** Converts this `BigInt` to a `Char`. If the `BigInt` is too big to fit in a `Char`, only the low-order 16 bits are returned. Note that this conversion can lose information about the overall magnitude of the `BigInt` value and that it always returns a positive result. */
  def charValue(): Char

  /** Converts this `BigInt` to an `Int`. If the `BigInt` is too big to fit in an `Int`, only the low-order 32 bits are returned. Note that this conversion can lose information about the overall magnitude of the `BigInt` value as well as return a result with the opposite sign. */
  def intValue(): Int

  /** Converts this `BigInt` to a `Long`. If the `BigInt` is too big to fit in a `Long`, only the low-order 64 bits are returned. Note that this conversion can lose information about the overall magnitude of the `BigInt` value as well as return a result with the opposite sign. */
  def longValue(): Long

  /** Converts this `BigInt` to a `Float`. If this `BigInt` has too great a magnitude to represent as a `Float`, it will be converted to `Float.NEGATIVE_INFINITY` or `Float.POSITIVE_INFINITY` as appropriate. */
  def floatValue(): Float

  /** Converts this `BigInt` to a `Double`. If this `BigInt` has too great a magnitude to represent as a `Double`, it will be converted to `Double.NEGATIVE_INFINITY` or `Double.POSITIVE_INFINITY` as appropriate. */
  def doubleValue(): Double

  /** Creates a `NumericRange[BigInt]` in range `[start;end)` with the specified step, where start is the target `BigInt`. */
  def until(end: BigInt, step: BigInt = BigInt(1)): NumericRange.Exclusive[BigInt]

  /** Like until, but inclusive of the end value. */
  def to(end: BigInt, step: BigInt = BigInt(1)): NumericRange.Inclusive[BigInt]

  /** Returns the decimal `String` representation of this `BigInt`. */
  def toString(): String

  /** Returns the `String` representation in the specified radix of this `BigInt`. */
  def toString(radix: Int): String

  /** Returns a byte array containing the two's-complement representation of this `BigInt`. The byte array will be in big-endian byte-order: the most significant byte is in the zeroth element. The array will contain the minimum number of bytes required to represent this `BigInt`, including at least one sign bit. */
  def toByteArray(): Array[Byte]

}
