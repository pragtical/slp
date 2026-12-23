/// An integer number.
///
/// The default implementation of `int` is 64-bit two's complement integers with operations that wrap to that range on overflow.
class int extends num {

  /// Returns the absolute value of this integer.
  ///
  /// For any integer `value`, the result is the same as `value < 0 ? -value : value`.
  int abs();

  /// Returns the minimum number of bits required to store this integer.
  ///
  /// The number of bits excludes the sign bit, which gives the natural length for non-negative (unsigned) values. Negative values are complemented to return the bit position of the first bit that differs from the sign bit.
  int bitLength;

  /// Returns `this`.
  int ceil();

  /// Returns `this.toDouble()`.
  double ceilToDouble();

  /// Returns `this`.
  int floor();

  /// Returns `this.toDouble()`.
  double floorToDouble();

  /// Returns the greatest common divisor of this integer and `other`.
  ///
  /// If either number is non-zero, the result is the numerically greatest integer dividing both `this` and `other`.
  int gcd(int other);

  /// Integer value for `name` in the compilation configuration environment.
  ///
  /// The compilation configuration environment is provided by the surrounding tools which are compiling or running the Dart program. The environment is a mapping from a set of string keys to their associated string value. The string value, or lack of a value, associated with a `name` must be consistent across all calls to String.fromEnvironment, `int.fromEnvironment`, bool.fromEnvironment and bool.hasEnvironment in a single program. The string values can be directly accessed using String.fromEnvironment.
  int.fromEnvironment(String name, { int defaultValue = 0, });

  /// Returns true if and only if this integer is even.
  bool isEven;

  /// Returns true if and only if this integer is odd.
  bool isOdd;

  /// Returns the modular multiplicative inverse of this integer modulo `modulus`.
  ///
  /// The `modulus` must be positive.
  int modInverse(int modulus);

  /// Returns this integer to the power of `exponent` modulo `modulus`.
  ///
  /// The `exponent` must be non-negative and `modulus` must be positive.
  int modPow(int exponent, int modulus);

  /// The number of `1` bits in the binary representation of this integer.
  ///
  /// On JavaScript platforms, only the least significant 32 bits are used. On native platforms, the 64-bit signed integer is used directly.
  ///
  /// Available since Dart 3.13.
  int oneBitCount;

  /// Bit-wise and operator.
  ///
  /// Treating both `this` and `other` as sufficiently large two's component integers, the result is a number with only the bits set that are set in both `this` and `other`
  int operator &(int other);

  /// Shift the bits of this integer to the left by `shiftAmount`.
  ///
  /// Shifting to the left makes the number larger, effectively multiplying the number by `pow(2, shiftAmount)`.
  int operator <<(int shiftAmount);

  /// Shift the bits of this integer to the right by `shiftAmount`.
  ///
  /// Shifting to the right makes the number smaller and drops the least significant bits, effectively doing an integer division by `pow(2, shiftAmount)`.
  int operator >>(>-param-shiftAmount">int shiftAmount);

  /// Bitwise unsigned right shift by `shiftAmount` bits.
  ///
  /// The least significant `shiftAmount` bits are dropped, the remaining bits (if any) are shifted down, and zero-bits are shifted in as the new most significant bits.
  int operator >>>(>>-param-shiftAmount">int shiftAmount);

  /// Bit-wise exclusive-or operator.
  ///
  /// Treating both `this` and `other` as sufficiently large two's component integers, the result is a number with the bits set that are set in one, but not both, of `this` and `other`
  int operator ^(int other);

  /// Return the negative value of this integer.
  ///
  /// The result of negating an integer always has the opposite sign, except for zero, which is its own negation.
  int operator unary-();

  /// Bit-wise or operator.
  ///
  /// Treating both `this` and `other` as sufficiently large two's component integers, the result is a number with the bits set that are set in either of `this` and `other`
  int operator |(int other);

  /// The bit-wise negate operator.
  ///
  /// Treating `this` as a sufficiently large two's component integer, the result is a number with the opposite bits set.
  int operator ~();

  /// Parse `source` as a, possibly signed, integer literal and return its value.
  ///
  /// The `source` must be a non-empty sequence of base-`radix` digits, optionally prefixed with a minus or plus sign ('-' or '+').
  static int parse(String source, { int? radix, });

  /// Returns `this`.
  int round();

  /// Returns `this.toDouble()`.
  double roundToDouble();

  /// Returns the sign of this integer.
  ///
  /// Returns 0 for zero, -1 for values less than zero and +1 for values greater than zero.
  int sign;

  /// Converts this int to a string representation in the given `radix`.
  ///
  /// In the string representation, lower-case letters are used for digits above '9', with 'a' being 10 and 'z' being 35.
  String toRadixString(int radix);

  /// Returns the least significant `width` bits of this integer, extending the highest retained bit to the sign. This is the same as truncating the value to fit in `width` bits using an signed 2-s complement representation. The returned value has the same bit value in all positions higher than `width`.
  ///
  /// This operation can be used to simulate arithmetic from low level languages. For example, to increment an 8 bit signed quantity:
  int toSigned(int width);

  /// Returns a string representation of this integer.
  ///
  /// The returned string is parsable by parse. For any `int` `i`, it is guaranteed that `i == int.parse(i.toString())`.
  String toString();

  /// Returns the least significant `width` bits of this integer as a non-negative number (i.e. unsigned representation). The returned value has zeros in all bit positions higher than `width`.
  ///
  /// This operation can be used to simulate arithmetic from low level languages. For example, to increment an 8 bit quantity:
  int toUnsigned(int width);

  /// The number of trailing (least significant) zero bits in the binary representation of this integer.
  ///
  /// On JavaScript platforms, only the least significant 32 bits are used. On native platforms, the 64-bit signed integer is used directly.
  ///
  /// Available since Dart 3.13.
  int trailingZeroBitCount;

  /// Returns `this`.
  int truncate();

  /// Returns `this.toDouble()`.
  double truncateToDouble();

  /// Parse `source` as a, possibly signed, integer literal.
  ///
  /// Like parse except that this function returns `null` where a similar call to parse would throw a FormatException.
  static int? tryParse(String source, { int? radix, });

}
