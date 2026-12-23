import java.math.BigInteger;

/**
 * Immutable arbitrary-precision integers.
 */
public class BigInteger extends Number, Comparable {

  /**
   * Translates a byte sub-array containing the two's-complement binary representation of a BigInteger into a BigInteger.
   * @param val byte array containing a sub-array which is the big-endian two's-complement binary representation of a BigInteger.
   * @param off the start offset of the binary representation.
   * @param len the number of bytes to use.
   * @throws NumberFormatException `val` is zero bytes long.
   * @throws IndexOutOfBoundsException if the provided array offset and length would cause an index into the byte array to be negative or greater than or equal to the array length.
   */
  public BigInteger(byte[] val, int off, int len);

  /**
   * Translates a byte array containing the two's-complement binary representation of a BigInteger into a BigInteger.
   * @param val big-endian two's-complement binary representation of a BigInteger.
   * @throws NumberFormatException `val` is zero bytes long.
   */
  public BigInteger(byte[] val);

  /**
   * Translates the sign-magnitude representation of a BigInteger into a BigInteger.
   * @param signum signum of the number (-1 for negative, 0 for zero, 1 for positive).
   * @param magnitude big-endian binary representation of the magnitude of the number.
   * @param off the start offset of the binary representation.
   * @param len the number of bytes to use.
   * @throws NumberFormatException `signum` is not one of the three legal values (-1, 0, and 1), or `signum` is 0 and `magnitude` contains one or more non-zero bytes.
   * @throws IndexOutOfBoundsException if the provided array offset and length would cause an index into the byte array to be negative or greater than or equal to the array length.
   */
  public BigInteger(int signum, byte[] magnitude, int off, int len);

  /**
   * Translates the sign-magnitude representation of a BigInteger into a BigInteger.
   * @param signum signum of the number (-1 for negative, 0 for zero, 1 for positive).
   * @param magnitude big-endian binary representation of the magnitude of the number.
   * @throws NumberFormatException `signum` is not one of the three legal values (-1, 0, and 1), or `signum` is 0 and `magnitude` contains one or more non-zero bytes.
   */
  public BigInteger(int signum, byte[] magnitude);

  /**
   * Translates the String representation of a BigInteger in the specified radix into a BigInteger.
   * @param val String representation of BigInteger.
   * @param radix radix to be used in interpreting `val`.
   * @throws NumberFormatException `val` is not a valid representation of a BigInteger in the specified radix, or `radix` is outside the range from `Character#MIN_RADIX` to `Character#MAX_RADIX`, inclusive.
   */
  public BigInteger(String val, int radix);

  /**
   * Translates the decimal String representation of a BigInteger into a BigInteger.
   * @param val decimal String representation of BigInteger.
   * @throws NumberFormatException `val` is not a valid representation of a BigInteger.
   */
  public BigInteger(String val);

  /**
   * Constructs a randomly generated BigInteger, uniformly distributed over the range 0 to (2^(`numBits`) - 1), inclusive.
   * @param numBits maximum bitLength of the new BigInteger.
   * @param rnd source of randomness to be used in computing the new BigInteger.
   * @throws IllegalArgumentException `numBits` is negative.
   */
  public BigInteger(int numBits, Random rnd);

  /**
   * Constructs a randomly generated positive BigInteger that is probably prime, with the specified bitLength.
   * @param bitLength bitLength of the returned BigInteger.
   * @param rnd source of random bits used to select candidates to be tested for primality.
   * @throws ArithmeticException `bitLength < 2` or `bitLength` is too large.
   */
  public BigInteger(int bitLength, int certainty, Random rnd);

  /**
   * Returns a positive BigInteger that is probably prime, with the specified bitLength.
   * @param bitLength bitLength of the returned BigInteger.
   * @param rnd source of random bits used to select candidates to be tested for primality.
   * @return a BigInteger of `bitLength` bits that is probably prime
   * @throws ArithmeticException `bitLength < 2` or `bitLength` is too large.
   */
  public static BigInteger probablePrime(int bitLength, Random rnd);

  /**
   * Returns the first integer greater than this `BigInteger` that is probably prime.
   * @return the first integer greater than this `BigInteger` that is probably prime.
   * @throws ArithmeticException `this < 0` or `this` is too large.
   */
  public BigInteger nextProbablePrime();

  /**
   * Returns a BigInteger whose value is equal to that of the specified `long`.
   * @param val value of the BigInteger to return.
   * @return a BigInteger with the specified value.
   */
  public static BigInteger valueOf(long val);

  /**
   * The BigInteger constant zero.
   */
  public static final BigInteger ZERO;

  /**
   * The BigInteger constant one.
   */
  public static final BigInteger ONE;

  /**
   * The BigInteger constant two.
   */
  public static final BigInteger TWO;

  /**
   * The BigInteger constant ten.
   */
  public static final BigInteger TEN;

  /**
   * Returns a BigInteger whose value is `(this + val)`.
   * @param val value to be added to this BigInteger.
   * @return `this + val`
   */
  public BigInteger add(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this - val)`.
   * @param val value to be subtracted from this BigInteger.
   * @return `this - val`
   */
  public BigInteger subtract(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this * val)`.
   * @param val value to be multiplied by this BigInteger.
   * @return `this * val`
   */
  public BigInteger multiply(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this * val)`.
   * @param val value to be multiplied by this BigInteger.
   * @return `this * val`
   */
  public BigInteger parallelMultiply(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this / val)`.
   * @param val value by which this BigInteger is to be divided.
   * @return `this / val`
   * @throws ArithmeticException if `val` is zero.
   */
  public BigInteger divide(BigInteger val);

  /**
   * Returns an array of two BigIntegers containing `(this / val)` followed by `(this % val)`.
   * @param val value by which this BigInteger is to be divided, and the remainder computed.
   * @return an array of two BigIntegers: the quotient `(this / val)` is the initial element, and the remainder `(this % val)` is the final element.
   * @throws ArithmeticException if `val` is zero.
   */
  public BigInteger[] divideAndRemainder(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this % val)`.
   * @param val value by which this BigInteger is to be divided, and the remainder computed.
   * @return `this % val`
   * @throws ArithmeticException if `val` is zero.
   */
  public BigInteger remainder(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this^(exponent))`.
   * @param exponent exponent to which this BigInteger is to be raised.
   * @return `this^(exponent)`
   * @throws ArithmeticException `exponent` is negative. (This would cause the operation to yield a non-integer value.)
   */
  public BigInteger pow(int exponent);

  /**
   * Returns the integer square root of this BigInteger.
   * @return the integer square root of `this`
   * @throws ArithmeticException if `this` is negative. (The square root of a negative integer `val` is `(i * sqrt(-val))` where i is the imaginary unit and is equal to `sqrt(-1)`.)
   */
  public BigInteger sqrt();

  /**
   * Returns an array of two BigIntegers containing the integer square root `s` of `this` and its remainder `this - s*s`, respectively.
   * @return an array of two BigIntegers with the integer square root at offset 0 and the remainder at offset 1
   * @throws ArithmeticException if `this` is negative. (The square root of a negative integer `val` is `(i * sqrt(-val))` where i is the imaginary unit and is equal to `sqrt(-1)`.)
   */
  public BigInteger[] sqrtAndRemainder();

  /**
   * Returns the integer `n`^(th) root of this BigInteger.
   * @param n the root degree
   * @return the integer `n`^(th) root of `this`
   * @throws ArithmeticException if `n <= 0`.
   * @throws ArithmeticException if `n` is even and `this` is negative.
   */
  public BigInteger rootn(int n);

  /**
   * Returns an array of two BigIntegers containing the integer `n`^(th) root `r` of `this` and its remainder `this - r`^(`n`), respectively.
   * @param n the root degree
   * @return an array of two BigIntegers with the integer `n`^(th) root at offset 0 and the remainder at offset 1
   * @throws ArithmeticException if `n <= 0`.
   * @throws ArithmeticException if `n` is even and `this` is negative.
   */
  public BigInteger[] rootnAndRemainder(int n);

  /**
   * Returns a BigInteger whose value is the greatest common divisor of `abs(this)` and `abs(val)`.
   * @param val value with which the GCD is to be computed.
   * @return `GCD(abs(this), abs(val))`
   */
  public BigInteger gcd(BigInteger val);

  /**
   * Returns a BigInteger whose value is the absolute value of this BigInteger.
   * @return `abs(this)`
   */
  public BigInteger abs();

  /**
   * Returns a BigInteger whose value is `(-this)`.
   * @return `-this`
   */
  public BigInteger negate();

  /**
   * Returns the signum function of this BigInteger.
   * @return -1, 0 or 1 as the value of this BigInteger is negative, zero or positive.
   */
  public int signum();

  /**
   * Returns a BigInteger whose value is `(this mod m`).
   * @param m the modulus.
   * @return `this mod m`
   * @throws ArithmeticException `m` ≤ 0
   */
  public BigInteger mod(BigInteger m);

  /**
   * Returns a BigInteger whose value is `(this^(exponent) mod m)`.
   * @param exponent the exponent.
   * @param m the modulus.
   * @return `this^(exponent) mod m`
   * @throws ArithmeticException `m` ≤ 0 or the exponent is negative and this BigInteger is not relatively prime to `m`.
   */
  public BigInteger modPow(BigInteger exponent, BigInteger m);

  /**
   * Returns a BigInteger whose value is `(this`^(-1) `mod m)`.
   * @param m the modulus.
   * @return `this`^(-1) `mod m`.
   * @throws ArithmeticException `m` ≤ 0, or this BigInteger has no multiplicative inverse mod m (that is, this BigInteger is not relatively prime to m).
   */
  public BigInteger modInverse(BigInteger m);

  /**
   * Returns a BigInteger whose value is `(this << n)`.
   * @param n shift distance, in bits.
   * @return `this << n`
   */
  public BigInteger shiftLeft(int n);

  /**
   * Returns a BigInteger whose value is `(this >> n)`.
   * @param n shift distance, in bits.
   * @return `this >> n`
   */
  public BigInteger shiftRight(int n);

  /**
   * Returns a BigInteger whose value is `(this & val)`.
   * @param val value to be AND'ed with this BigInteger.
   * @return `this & val`
   */
  public BigInteger and(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this | val)`.
   * @param val value to be OR'ed with this BigInteger.
   * @return `this | val`
   */
  public BigInteger or(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(this ^ val)`.
   * @param val value to be XOR'ed with this BigInteger.
   * @return `this ^ val`
   */
  public BigInteger xor(BigInteger val);

  /**
   * Returns a BigInteger whose value is `(~this)`.
   * @return `~this`
   */
  public BigInteger not();

  /**
   * Returns a BigInteger whose value is `(this & ~val)`.
   * @param val value to be complemented and AND'ed with this BigInteger.
   * @return `this & ~val`
   */
  public BigInteger andNot(BigInteger val);

  /**
   * Returns `true` if and only if the designated bit is set.
   * @param n index of bit to test.
   * @return `true` if and only if the designated bit is set.
   * @throws ArithmeticException `n` is negative.
   */
  public boolean testBit(int n);

  /**
   * Returns a BigInteger whose value is equivalent to this BigInteger with the designated bit set.
   * @param n index of bit to set.
   * @return `this | (1<<n)`
   * @throws ArithmeticException `n` is negative.
   */
  public BigInteger setBit(int n);

  /**
   * Returns a BigInteger whose value is equivalent to this BigInteger with the designated bit cleared.
   * @param n index of bit to clear.
   * @return `this & ~(1<<n)`
   * @throws ArithmeticException `n` is negative.
   */
  public BigInteger clearBit(int n);

  /**
   * Returns a BigInteger whose value is equivalent to this BigInteger with the designated bit flipped.
   * @param n index of bit to flip.
   * @return `this ^ (1<<n)`
   * @throws ArithmeticException `n` is negative.
   */
  public BigInteger flipBit(int n);

  /**
   * Returns the index of the rightmost (lowest-order) one bit in this BigInteger (the number of zero bits to the right of the rightmost one bit).
   * @return index of the rightmost one bit in this BigInteger.
   */
  public int getLowestSetBit();

  /**
   * Returns the number of bits in the minimal two's-complement representation of this BigInteger, excluding a sign bit.
   * @return number of bits in the minimal two's-complement representation of this BigInteger, excluding a sign bit.
   */
  public int bitLength();

  /**
   * Returns the number of bits in the two's complement representation of this BigInteger that differ from its sign bit.
   * @return number of bits in the two's complement representation of this BigInteger that differ from its sign bit.
   */
  public int bitCount();

  /**
   * Returns `true` if this BigInteger is probably prime, `false` if it's definitely composite.
   * @return `true` if this BigInteger is probably prime, `false` if it's definitely composite.
   * @throws ArithmeticException `this` is too large.
   */
  public boolean isProbablePrime(int certainty);

  /**
   * Compares this BigInteger with the specified BigInteger.
   * @param val BigInteger to which this BigInteger is to be compared.
   * @return -1, 0 or 1 as this BigInteger is numerically less than, equal to, or greater than `val`.
   */
  public int compareTo(BigInteger val);

  /**
   * Compares this BigInteger with the specified Object for equality.
   * @param x Object to which this BigInteger is to be compared.
   * @return `true` if and only if the specified Object is a BigInteger whose value is numerically equal to this BigInteger.
   */
  public boolean equals(Object x);

  /**
   * Returns the minimum of this BigInteger and `val`.
   * @param val value with which the minimum is to be computed.
   * @return the BigInteger whose value is the lesser of this BigInteger and `val`. If they are equal, either may be returned.
   */
  public BigInteger min(BigInteger val);

  /**
   * Returns the maximum of this BigInteger and `val`.
   * @param val value with which the maximum is to be computed.
   * @return the BigInteger whose value is the greater of this and `val`. If they are equal, either may be returned.
   */
  public BigInteger max(BigInteger val);

  /**
   * Returns the hash code for this BigInteger.
   */
  public int hashCode();

  /**
   * Returns the String representation of this BigInteger in the given radix.
   * @param radix radix of the String representation.
   * @return String representation of this BigInteger in the given radix.
   */
  public String toString(int radix);

  /**
   * Returns the decimal String representation of this BigInteger.
   * @return decimal String representation of this BigInteger.
   */
  public String toString();

  /**
   * Returns a byte array containing the two's-complement representation of this BigInteger.
   * @return a byte array containing the two's-complement representation of this BigInteger.
   */
  public byte[] toByteArray();

  /**
   * Converts this BigInteger to an `int`.
   * @return this BigInteger converted to an `int`.
   */
  public int intValue();

  /**
   * Converts this BigInteger to a `long`.
   * @return this BigInteger converted to a `long`.
   */
  public long longValue();

  /**
   * Converts this BigInteger to a `float`.
   * @return this BigInteger converted to a `float`.
   */
  public float floatValue();

  /**
   * Converts this BigInteger to a `double`.
   * @return this BigInteger converted to a `double`.
   */
  public double doubleValue();

  /**
   * Converts this `BigInteger` to a `long`, checking for lost information.
   * @return this `BigInteger` converted to a `long`.
   * @throws ArithmeticException if the value of `this` will not exactly fit in a `long`.
   */
  public long longValueExact();

  /**
   * Converts this `BigInteger` to an `int`, checking for lost information.
   * @return this `BigInteger` converted to an `int`.
   * @throws ArithmeticException if the value of `this` will not exactly fit in an `int`.
   */
  public int intValueExact();

  /**
   * Converts this `BigInteger` to a `short`, checking for lost information.
   * @return this `BigInteger` converted to a `short`.
   * @throws ArithmeticException if the value of `this` will not exactly fit in a `short`.
   */
  public short shortValueExact();

  /**
   * Converts this `BigInteger` to a `byte`, checking for lost information.
   * @return this `BigInteger` converted to a `byte`.
   * @throws ArithmeticException if the value of `this` will not exactly fit in a `byte`.
   */
  public byte byteValueExact();
}
