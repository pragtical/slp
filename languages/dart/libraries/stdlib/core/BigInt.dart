/// An arbitrarily large integer value.
///
/// Big integers are signed and can have an arbitrary number of significant digits, only limited by memory.
class BigInt implements Comparable {

  /// Creates a big integer from the provided `value` number.
  ///
  /// Examples:
  BigInt.from(num value);

  /// Returns the absolute value of this integer.
  ///
  /// For any integer `x`, the result is the same as `x < 0 ? -x : x`.
  BigInt abs();

  /// Returns the minimum number of bits required to store this big integer.
  ///
  /// The number of bits excludes the sign bit, which gives the natural length for non-negative (unsigned) values. Negative values are complemented to return the bit position of the first bit that differs from the sign bit.
  int bitLength;

  /// Compares this to `other`.
  ///
  /// Returns a negative number if `this` is less than `other`, zero if they are equal, and a positive number if `this` is greater than `other`.
  int compareTo(BigInt other);

  /// Returns the greatest common divisor of this big integer and `other`.
  ///
  /// If either number is non-zero, the result is the numerically greatest integer dividing both `this` and `other`.
  BigInt gcd(BigInt other);

  /// Whether this big integer is even.
  bool isEven;

  /// Whether this number is negative.
  bool isNegative;

  /// Whether this big integer is odd.
  bool isOdd;

  /// Whether this big integer can be represented as an `int` without losing precision.
  ///
  /// Warning: this function may give a different result on dart2js, dev compiler, and the VM, due to the differences in integer precision.
  bool isValidInt;

  /// Returns the modular multiplicative inverse of this big integer modulo `modulus`.
  ///
  /// The `modulus` must be positive.
  BigInt modInverse(BigInt modulus);

  /// Returns this integer to the power of `exponent` modulo `modulus`.
  ///
  /// The `exponent` must be non-negative and `modulus` must be positive.
  BigInt modPow(BigInt exponent, BigInt modulus);

  /// A big integer with the numerical value 1.
  BigInt one;

  /// Euclidean modulo operator.
  ///
  /// Returns the remainder of the Euclidean division. The Euclidean division of two integers `a` and `b` yields two integers `q` and `r` such that `a == b * q + r` and `0 <= r < b.abs()`.
  BigInt operator %(BigInt other);

  /// Bit-wise and operator.
  ///
  /// Treating both `this` and `other` as sufficiently large two's component integers, the result is a number with only the bits set that are set in both `this` and `other`
  BigInt operator &(BigInt other);

  /// Multiplies `other` by this big integer.
  ///
  /// The result is again a big integer.
  BigInt operator *(BigInt other);

  /// Adds `other` to this big integer.
  ///
  /// The result is again a big integer.
  BigInt operator +(BigInt other);

  /// Subtracts `other` from this big integer.
  ///
  /// The result is again a big integer.
  BigInt operator -(BigInt other);

  /// Double division operator.
  ///
  /// Matching the similar operator on int, this operation first performs toDouble on both this big integer and `other`, then does double.operator/ on those values and returns the result.
  double operator /(BigInt other);

  /// Whether this big integer is numerically smaller than `other`.
  bool operator <(BigInt other);

  /// Shift the bits of this integer to the left by `shiftAmount`.
  ///
  /// Shifting to the left makes the number larger, effectively multiplying the number by `pow(2, shiftIndex)`.
  BigInt operator <<(int shiftAmount);

  /// Whether `other` is numerically greater than this big integer.
  bool operator <=(BigInt other);

  /// Whether this big integer is numerically greater than `other`.
  bool operator >(-param-other">BigInt other);

  /// Whether `other` is numerically smaller than this big integer.
  bool operator >=(=-param-other">BigInt other);

  /// Shift the bits of this integer to the right by `shiftAmount`.
  ///
  /// Shifting to the right makes the number smaller and drops the least significant bits, effectively doing an integer division by `pow(2, shiftIndex)`.
  BigInt operator >>(>-param-shiftAmount">int shiftAmount);

  /// Bit-wise exclusive-or operator.
  ///
  /// Treating both `this` and `other` as sufficiently large two's component integers, the result is a number with the bits set that are set in one, but not both, of `this` and `other`
  BigInt operator ^(BigInt other);

  /// Return the negative value of this integer.
  ///
  /// The result of negating an integer always has the opposite sign, except for zero, which is its own negation.
  BigInt operator unary-();

  /// Bit-wise or operator.
  ///
  /// Treating both `this` and `other` as sufficiently large two's component integers, the result is a number with the bits set that are set in either of `this` and `other`
  BigInt operator |(BigInt other);

  /// The bit-wise negate operator.
  ///
  /// Treating `this` as a sufficiently large two's component integer, the result is a number with the opposite bits set.
  BigInt operator ~();

  /// Truncating integer division operator.
  ///
  /// Performs a truncating integer division, where the remainder is discarded.
  BigInt operator ~/(BigInt other);

  /// Parses `source` as a, possibly signed, integer literal and returns its value.
  ///
  /// The `source` must be a non-empty sequence of base-`radix` digits, optionally prefixed with a minus or plus sign ('-' or '+').
  static BigInt parse(String source, { int? radix, });

  /// Returns `this` to the power of `exponent`.
  ///
  /// Returns one if the `exponent` equals 0.
  BigInt pow(int exponent);

  /// Returns the remainder of the truncating division of `this` by `other`.
  ///
  /// The result `r` of this operation satisfies: `this == (this ~/ other) * other + r`. As a consequence the remainder `r` has the same sign as the divider `this`.
  BigInt remainder(BigInt other);

  /// Returns the sign of this big integer.
  ///
  /// Returns 0 for zero, -1 for values less than zero and +1 for values greater than zero.
  int sign;

  /// Returns this BigInt as a double.
  ///
  /// If the number is not representable as a double, an approximation is returned. For numerically large integers, the approximation may be infinite.
  double toDouble();

  /// Returns this BigInt as an int.
  ///
  /// If the number does not fit, clamps to the max (or min) integer.
  int toInt();

  /// Converts this BigInt to a string representation in the given `radix`.
  ///
  /// In the string representation, lower-case letters are used for digits above '9', with 'a' being 10 an 'z' being 35.
  String toRadixString(int radix);

  /// Returns the least significant `width` bits of this integer, extending the highest retained bit to the sign. This is the same as truncating the value to fit in `width` bits using an signed 2-s complement representation. The returned value has the same bit value in all positions higher than `width`.
  ///
  /// This operation can be used to simulate arithmetic from low level languages. For example, to increment an 8 bit signed quantity:
  BigInt toSigned(int width);

  /// Returns a String-representation of this integer.
  ///
  /// The returned string is parsable by parse. For any `BigInt` `i`, it is guaranteed that `i == BigInt.parse(i.toString())`.
  String toString();

  /// Returns the least significant `width` bits of this big integer as a non-negative number (i.e. unsigned representation). The returned value has zeros in all bit positions higher than `width`.
  ///
  /// This operation can be used to simulate arithmetic from low level languages. For example, to increment an 8 bit quantity:
  BigInt toUnsigned(int width);

  /// Parses `source` as a, possibly signed, integer literal and returns its value.
  ///
  /// As parse except that this method returns `null` if the input is not valid
  static BigInt? tryParse(String source, { int? radix, });

  /// A big integer with the numerical value 2.
  BigInt two;

  /// A big integer with the numerical value 0.
  BigInt zero;

}
