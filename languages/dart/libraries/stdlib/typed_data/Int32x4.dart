import 'dart:typed_data';

/// Four 32-bit integer values.
///
/// Int32x4 stores four 32-bit integer values in "lanes". The lanes are named x, y, z, and w respectively.
class Int32x4 {

  /// Declared by `dart:typed_data`. Use `Int32x4.bool(bool x, bool y, bool z, bool w,);` on `Int32x4`.
  Int32x4.bool(bool x, bool y, bool z, bool w,);

  /// Declared by `dart:typed_data`. Use `Int32x4.fromFloat32x4Bits(Float32x4 x);` on `Int32x4`.
  Int32x4.fromFloat32x4Bits(Float32x4 x);

  /// Declared by `dart:typed_data`. Use `Int32x4(int x, int y, int z, int w,);` on `Int32x4`.
  Int32x4(int x, int y, int z, int w,);

  /// Creates an Int32x4 with the same 32-bit integer value in all four lanes.
  ///
  /// The created value has the same x, y, z and w value, which is the low 32 bits of `value`.
  ///
  /// Available since Dart 3.14.
  Int32x4.splat(int value);

  /// Creates an `Int32x4` with all values being zero.
  ///
  /// The created value has the same x, y, z and w value, which is the 32-bit integer zero value.
  ///
  /// Available since Dart 3.14.
  Int32x4.zero();

  /// Returns a new Int32x4 where each lane's value is the int.abs() of the corresponding lane in this value, converted to 32-bits as by `.toSigned(32)` (int.toSigned). That makes the `abs` of the minimal 32-bit signed value, -0x80000000, be the same negative value again.
  ///
  /// Available since Dart 3.14.
  Int32x4 abs();

  /// Whether all four lanes have a non-zero value.
  ///
  /// Is `true` only when every one of the x, y, z and w lanes has at least one bit set, and `false` if any lane is zero.
  ///
  /// Available since Dart 3.14.
  bool allTrue;

  /// The bit-wise and-not operator.
  ///
  /// Returns a new Int32x4 where each lane is the bit-wise and of the corresponding lane of this value and the inverted corresponding lane of `other`, as if by `this & ~other`.
  ///
  /// Available since Dart 3.14.
  Int32x4 andNot(Int32x4 other);

  /// Whether any of the four lanes has a non-zero value.
  ///
  /// Is `true` if at least one of the x, y, z or w lanes has any bit set, and `false` only when all four lanes are zero.
  ///
  /// Available since Dart 3.14.
  bool anyTrue;

  /// Lane-wise integer equality comparison.
  ///
  /// The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is equal to the value from `other`, and the result is 0 (all bits cleared) if not.
  ///
  /// Available since Dart 3.14.
  Int32x4 equal(Int32x4 other);

  /// Extracted w value. Returns false for 0, true for any other value.
  bool flagW;

  /// Extracted x value. Returns false for 0, true for any other value.
  bool flagX;

  /// Extracted y value. Returns false for 0, true for any other value.
  bool flagY;

  /// Extracted z value. Returns false for 0, true for any other value.
  bool flagZ;

  /// Lane-wise signed integer greater-than comparison.
  ///
  /// The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is greater than the value from `other`, using signed comparison, and 0 (all bits cleared) otherwise.
  ///
  /// Available since Dart 3.14.
  Int32x4 greaterThan(Int32x4 other);

  /// Lane-wise signed integer greater-than-or-equal comparison.
  ///
  /// The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is greater than or equal to the value from `other`, using signed comparison, and 0 (all bits cleared) otherwise.
  ///
  /// Available since Dart 3.14.
  Int32x4 greaterThanOrEqual(Int32x4 other);

  /// Lane-wise signed integer less-than comparison.
  ///
  /// The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is less than the value from `other`, using signed comparison, and 0 (all bits cleared) otherwise.
  ///
  /// Available since Dart 3.14.
  Int32x4 lessThan(Int32x4 other);

  /// Lane-wise signed integer less-than-or-equal comparison.
  ///
  /// The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is less than or equal to the value from `other`, using signed comparison, and 0 (all bits cleared) otherwise.
  ///
  /// Available since Dart 3.14.
  Int32x4 lessThanOrEqual(Int32x4 other);

  /// Lane-wise signed integer maximum.
  ///
  /// Returns a new Int32x4 where each lane is the larger of the corresponding lanes of this object and `other`, compared as signed 32-bit integers.
  ///
  /// Available since Dart 3.14.
  Int32x4 max(Int32x4 other);

  /// Lane-wise signed integer minimum.
  ///
  /// Returns a new Int32x4 where each lane is the smaller of the corresponding lanes of this object and `other`, compared as signed 32-bit integers.
  ///
  /// Available since Dart 3.14.
  Int32x4 min(Int32x4 other);

  /// Lane-wise integer inequality comparison.
  ///
  /// The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is not equal to the value from `other`, and the result is 0 (all bits cleared) if it is.
  ///
  /// Available since Dart 3.14.
  Int32x4 notEqual(Int32x4 other);

  /// The bit-wise and operator.
  Int32x4 operator &(Int32x4 other);

  /// Addition operator.
  Int32x4 operator +(Int32x4 other);

  /// Subtraction operator.
  Int32x4 operator -(Int32x4 other);

  /// Lane-wise left shift by `shiftAmount` bits.
  ///
  /// Returns a new Int32x4 where each 32-bit lane is shifted left by `shiftAmount % 32` bits, shifting in zero bits from the low end. A negative `shiftAmount` is also taken modulo 32, so it is a valid shift rather than an error.
  ///
  /// Available since Dart 3.14.
  Int32x4 operator <<(int shiftAmount);

  /// Lane-wise arithmetic (sign-extending) right shift by `shiftAmount` bits.
  ///
  /// Returns a new Int32x4 where each 32-bit lane is shifted right by `shiftAmount % 32` bits, shifting in copies of the sign bit from the high end. A negative `shiftAmount` is also taken modulo 32, so it is a valid shift rather than an error.
  ///
  /// Available since Dart 3.14.
  Int32x4 operator >>(>-param-shiftAmount">int shiftAmount);

  /// Lane-wise logical (zero-filling) right shift by `shiftAmount` bits.
  ///
  /// Returns a new Int32x4 where each 32-bit lane is shifted right by `shiftAmount % 32` bits, shifting in zero bits from the high end. A negative `shiftAmount` is also taken modulo 32, so it is a valid shift rather than an error.
  ///
  /// Available since Dart 3.14.
  Int32x4 operator >>>(>>-param-shiftAmount">int shiftAmount);

  /// The bit-wise xor operator.
  Int32x4 operator ^(Int32x4 other);

  /// Returns a new Int32x4 value where each lane is the negation of the value of the corresponding lane of this `Int32x4`.
  ///
  /// Negating a value is equivalent to subtracting it from zero, which leaves the zero value unchanged and changes the sign of all other values if the negated value can be represented in the result.
  ///
  /// Available since Dart 3.14.
  Int32x4 operator unary-();

  /// The bit-wise or operator.
  Int32x4 operator |(Int32x4 other);

  /// Negation of each lane.
  ///
  /// Returns a new Int32x4 with every bit of every lane inverted.
  ///
  /// Available since Dart 3.14.
  Int32x4 operator ~();

  /// Merge `trueValue` and `falseValue` based on this Int32x4 bit mask: Select bit from `trueValue` when bit in this Int32x4 is on. Select bit from `falseValue` when bit in this Int32x4 is off.
  Float32x4 select(Float32x4 trueValue, Float32x4 falseValue);

  /// Shuffle the lane values. `mask` must be one of the 256 shuffle constants.
  Int32x4 shuffle(int mask);

  /// Shuffle the lane values in this Int32x4 and `other`. The returned Int32x4 will have XY lanes from this Int32x4 and ZW lanes from `other`. Uses the same `mask` as shuffle.
  Int32x4 shuffleMix(Int32x4 other, int mask);

  /// Extract the top bit from each lane return them in the first 4 bits. "x" lane is bit 0. "y" lane is bit 1. "z" lane is bit 2. "w" lane is bit 3.
  int signMask;

  /// Extract 32-bit mask from w lane.
  int w;

  /// Returns a new Int32x4 copied from this Int32x4 with a new w value.
  Int32x4 withFlagW(bool w);

  /// Returns a new Int32x4 copied from this Int32x4 with a new x value.
  Int32x4 withFlagX(bool x);

  /// Returns a new Int32x4 copied from this Int32x4 with a new y value.
  Int32x4 withFlagY(bool y);

  /// Returns a new Int32x4 copied from this Int32x4 with a new z value.
  Int32x4 withFlagZ(bool z);

  /// Returns a new Int32x4 copied from this Int32x4 with a new w value.
  Int32x4 withW(int w);

  /// Returns a new Int32x4 copied from this Int32x4 with a new x value.
  Int32x4 withX(int x);

  /// Returns a new Int32x4 copied from this Int32x4 with a new y value.
  Int32x4 withY(int y);

  /// Returns a new Int32x4 copied from this Int32x4 with a new z value.
  Int32x4 withZ(int z);

  /// Declared by `dart:typed_data`. Use `static const int wwww;` on `Int32x4`.
  static const int wwww;

  /// Declared by `dart:typed_data`. Use `static const int wwwx;` on `Int32x4`.
  static const int wwwx;

  /// Declared by `dart:typed_data`. Use `static const int wwwy;` on `Int32x4`.
  static const int wwwy;

  /// Declared by `dart:typed_data`. Use `static const int wwwz;` on `Int32x4`.
  static const int wwwz;

  /// Declared by `dart:typed_data`. Use `static const int wwxw;` on `Int32x4`.
  static const int wwxw;

  /// Declared by `dart:typed_data`. Use `static const int wwxx;` on `Int32x4`.
  static const int wwxx;

  /// Declared by `dart:typed_data`. Use `static const int wwxy;` on `Int32x4`.
  static const int wwxy;

  /// Declared by `dart:typed_data`. Use `static const int wwxz;` on `Int32x4`.
  static const int wwxz;

  /// Declared by `dart:typed_data`. Use `static const int wwyw;` on `Int32x4`.
  static const int wwyw;

  /// Declared by `dart:typed_data`. Use `static const int wwyx;` on `Int32x4`.
  static const int wwyx;

  /// Declared by `dart:typed_data`. Use `static const int wwyy;` on `Int32x4`.
  static const int wwyy;

  /// Declared by `dart:typed_data`. Use `static const int wwyz;` on `Int32x4`.
  static const int wwyz;

  /// Declared by `dart:typed_data`. Use `static const int wwzw;` on `Int32x4`.
  static const int wwzw;

  /// Declared by `dart:typed_data`. Use `static const int wwzx;` on `Int32x4`.
  static const int wwzx;

  /// Declared by `dart:typed_data`. Use `static const int wwzy;` on `Int32x4`.
  static const int wwzy;

  /// Declared by `dart:typed_data`. Use `static const int wwzz;` on `Int32x4`.
  static const int wwzz;

  /// Declared by `dart:typed_data`. Use `static const int wxww;` on `Int32x4`.
  static const int wxww;

  /// Declared by `dart:typed_data`. Use `static const int wxwx;` on `Int32x4`.
  static const int wxwx;

  /// Declared by `dart:typed_data`. Use `static const int wxwy;` on `Int32x4`.
  static const int wxwy;

  /// Declared by `dart:typed_data`. Use `static const int wxwz;` on `Int32x4`.
  static const int wxwz;

  /// Declared by `dart:typed_data`. Use `static const int wxxw;` on `Int32x4`.
  static const int wxxw;

  /// Declared by `dart:typed_data`. Use `static const int wxxx;` on `Int32x4`.
  static const int wxxx;

  /// Declared by `dart:typed_data`. Use `static const int wxxy;` on `Int32x4`.
  static const int wxxy;

  /// Declared by `dart:typed_data`. Use `static const int wxxz;` on `Int32x4`.
  static const int wxxz;

  /// Declared by `dart:typed_data`. Use `static const int wxyw;` on `Int32x4`.
  static const int wxyw;

  /// Declared by `dart:typed_data`. Use `static const int wxyx;` on `Int32x4`.
  static const int wxyx;

  /// Declared by `dart:typed_data`. Use `static const int wxyy;` on `Int32x4`.
  static const int wxyy;

  /// Declared by `dart:typed_data`. Use `static const int wxyz;` on `Int32x4`.
  static const int wxyz;

  /// Declared by `dart:typed_data`. Use `static const int wxzw;` on `Int32x4`.
  static const int wxzw;

  /// Declared by `dart:typed_data`. Use `static const int wxzx;` on `Int32x4`.
  static const int wxzx;

  /// Declared by `dart:typed_data`. Use `static const int wxzy;` on `Int32x4`.
  static const int wxzy;

  /// Declared by `dart:typed_data`. Use `static const int wxzz;` on `Int32x4`.
  static const int wxzz;

  /// Declared by `dart:typed_data`. Use `static const int wyww;` on `Int32x4`.
  static const int wyww;

  /// Declared by `dart:typed_data`. Use `static const int wywx;` on `Int32x4`.
  static const int wywx;

  /// Declared by `dart:typed_data`. Use `static const int wywy;` on `Int32x4`.
  static const int wywy;

  /// Declared by `dart:typed_data`. Use `static const int wywz;` on `Int32x4`.
  static const int wywz;

  /// Declared by `dart:typed_data`. Use `static const int wyxw;` on `Int32x4`.
  static const int wyxw;

  /// Declared by `dart:typed_data`. Use `static const int wyxx;` on `Int32x4`.
  static const int wyxx;

  /// Declared by `dart:typed_data`. Use `static const int wyxy;` on `Int32x4`.
  static const int wyxy;

  /// Declared by `dart:typed_data`. Use `static const int wyxz;` on `Int32x4`.
  static const int wyxz;

  /// Declared by `dart:typed_data`. Use `static const int wyyw;` on `Int32x4`.
  static const int wyyw;

  /// Declared by `dart:typed_data`. Use `static const int wyyx;` on `Int32x4`.
  static const int wyyx;

  /// Declared by `dart:typed_data`. Use `static const int wyyy;` on `Int32x4`.
  static const int wyyy;

  /// Declared by `dart:typed_data`. Use `static const int wyyz;` on `Int32x4`.
  static const int wyyz;

  /// Declared by `dart:typed_data`. Use `static const int wyzw;` on `Int32x4`.
  static const int wyzw;

  /// Declared by `dart:typed_data`. Use `static const int wyzx;` on `Int32x4`.
  static const int wyzx;

  /// Declared by `dart:typed_data`. Use `static const int wyzy;` on `Int32x4`.
  static const int wyzy;

  /// Declared by `dart:typed_data`. Use `static const int wyzz;` on `Int32x4`.
  static const int wyzz;

  /// Declared by `dart:typed_data`. Use `static const int wzww;` on `Int32x4`.
  static const int wzww;

  /// Declared by `dart:typed_data`. Use `static const int wzwx;` on `Int32x4`.
  static const int wzwx;

  /// Declared by `dart:typed_data`. Use `static const int wzwy;` on `Int32x4`.
  static const int wzwy;

  /// Declared by `dart:typed_data`. Use `static const int wzwz;` on `Int32x4`.
  static const int wzwz;

  /// Declared by `dart:typed_data`. Use `static const int wzxw;` on `Int32x4`.
  static const int wzxw;

  /// Declared by `dart:typed_data`. Use `static const int wzxx;` on `Int32x4`.
  static const int wzxx;

  /// Declared by `dart:typed_data`. Use `static const int wzxy;` on `Int32x4`.
  static const int wzxy;

  /// Declared by `dart:typed_data`. Use `static const int wzxz;` on `Int32x4`.
  static const int wzxz;

  /// Declared by `dart:typed_data`. Use `static const int wzyw;` on `Int32x4`.
  static const int wzyw;

  /// Declared by `dart:typed_data`. Use `static const int wzyx;` on `Int32x4`.
  static const int wzyx;

  /// Declared by `dart:typed_data`. Use `static const int wzyy;` on `Int32x4`.
  static const int wzyy;

  /// Declared by `dart:typed_data`. Use `static const int wzyz;` on `Int32x4`.
  static const int wzyz;

  /// Declared by `dart:typed_data`. Use `static const int wzzw;` on `Int32x4`.
  static const int wzzw;

  /// Declared by `dart:typed_data`. Use `static const int wzzx;` on `Int32x4`.
  static const int wzzx;

  /// Declared by `dart:typed_data`. Use `static const int wzzy;` on `Int32x4`.
  static const int wzzy;

  /// Declared by `dart:typed_data`. Use `static const int wzzz;` on `Int32x4`.
  static const int wzzz;

  /// Extract 32-bit mask from x lane.
  int x;

  /// Declared by `dart:typed_data`. Use `static const int xwww;` on `Int32x4`.
  static const int xwww;

  /// Declared by `dart:typed_data`. Use `static const int xwwx;` on `Int32x4`.
  static const int xwwx;

  /// Declared by `dart:typed_data`. Use `static const int xwwy;` on `Int32x4`.
  static const int xwwy;

  /// Declared by `dart:typed_data`. Use `static const int xwwz;` on `Int32x4`.
  static const int xwwz;

  /// Declared by `dart:typed_data`. Use `static const int xwxw;` on `Int32x4`.
  static const int xwxw;

  /// Declared by `dart:typed_data`. Use `static const int xwxx;` on `Int32x4`.
  static const int xwxx;

  /// Declared by `dart:typed_data`. Use `static const int xwxy;` on `Int32x4`.
  static const int xwxy;

  /// Declared by `dart:typed_data`. Use `static const int xwxz;` on `Int32x4`.
  static const int xwxz;

  /// Declared by `dart:typed_data`. Use `static const int xwyw;` on `Int32x4`.
  static const int xwyw;

  /// Declared by `dart:typed_data`. Use `static const int xwyx;` on `Int32x4`.
  static const int xwyx;

  /// Declared by `dart:typed_data`. Use `static const int xwyy;` on `Int32x4`.
  static const int xwyy;

  /// Declared by `dart:typed_data`. Use `static const int xwyz;` on `Int32x4`.
  static const int xwyz;

  /// Declared by `dart:typed_data`. Use `static const int xwzw;` on `Int32x4`.
  static const int xwzw;

  /// Declared by `dart:typed_data`. Use `static const int xwzx;` on `Int32x4`.
  static const int xwzx;

  /// Declared by `dart:typed_data`. Use `static const int xwzy;` on `Int32x4`.
  static const int xwzy;

  /// Declared by `dart:typed_data`. Use `static const int xwzz;` on `Int32x4`.
  static const int xwzz;

  /// Declared by `dart:typed_data`. Use `static const int xxww;` on `Int32x4`.
  static const int xxww;

  /// Declared by `dart:typed_data`. Use `static const int xxwx;` on `Int32x4`.
  static const int xxwx;

  /// Declared by `dart:typed_data`. Use `static const int xxwy;` on `Int32x4`.
  static const int xxwy;

  /// Declared by `dart:typed_data`. Use `static const int xxwz;` on `Int32x4`.
  static const int xxwz;

  /// Declared by `dart:typed_data`. Use `static const int xxxw;` on `Int32x4`.
  static const int xxxw;

  /// Mask passed to shuffle or shuffleMix.
  static const int xxxx;

  /// Declared by `dart:typed_data`. Use `static const int xxxy;` on `Int32x4`.
  static const int xxxy;

  /// Declared by `dart:typed_data`. Use `static const int xxxz;` on `Int32x4`.
  static const int xxxz;

  /// Declared by `dart:typed_data`. Use `static const int xxyw;` on `Int32x4`.
  static const int xxyw;

  /// Declared by `dart:typed_data`. Use `static const int xxyx;` on `Int32x4`.
  static const int xxyx;

  /// Declared by `dart:typed_data`. Use `static const int xxyy;` on `Int32x4`.
  static const int xxyy;

  /// Declared by `dart:typed_data`. Use `static const int xxyz;` on `Int32x4`.
  static const int xxyz;

  /// Declared by `dart:typed_data`. Use `static const int xxzw;` on `Int32x4`.
  static const int xxzw;

  /// Declared by `dart:typed_data`. Use `static const int xxzx;` on `Int32x4`.
  static const int xxzx;

  /// Declared by `dart:typed_data`. Use `static const int xxzy;` on `Int32x4`.
  static const int xxzy;

  /// Declared by `dart:typed_data`. Use `static const int xxzz;` on `Int32x4`.
  static const int xxzz;

  /// Declared by `dart:typed_data`. Use `static const int xyww;` on `Int32x4`.
  static const int xyww;

  /// Declared by `dart:typed_data`. Use `static const int xywx;` on `Int32x4`.
  static const int xywx;

  /// Declared by `dart:typed_data`. Use `static const int xywy;` on `Int32x4`.
  static const int xywy;

  /// Declared by `dart:typed_data`. Use `static const int xywz;` on `Int32x4`.
  static const int xywz;

  /// Declared by `dart:typed_data`. Use `static const int xyxw;` on `Int32x4`.
  static const int xyxw;

  /// Declared by `dart:typed_data`. Use `static const int xyxx;` on `Int32x4`.
  static const int xyxx;

  /// Declared by `dart:typed_data`. Use `static const int xyxy;` on `Int32x4`.
  static const int xyxy;

  /// Declared by `dart:typed_data`. Use `static const int xyxz;` on `Int32x4`.
  static const int xyxz;

  /// Declared by `dart:typed_data`. Use `static const int xyyw;` on `Int32x4`.
  static const int xyyw;

  /// Declared by `dart:typed_data`. Use `static const int xyyx;` on `Int32x4`.
  static const int xyyx;

  /// Declared by `dart:typed_data`. Use `static const int xyyy;` on `Int32x4`.
  static const int xyyy;

  /// Declared by `dart:typed_data`. Use `static const int xyyz;` on `Int32x4`.
  static const int xyyz;

  /// Declared by `dart:typed_data`. Use `static const int xyzw;` on `Int32x4`.
  static const int xyzw;

  /// Declared by `dart:typed_data`. Use `static const int xyzx;` on `Int32x4`.
  static const int xyzx;

  /// Declared by `dart:typed_data`. Use `static const int xyzy;` on `Int32x4`.
  static const int xyzy;

  /// Declared by `dart:typed_data`. Use `static const int xyzz;` on `Int32x4`.
  static const int xyzz;

  /// Declared by `dart:typed_data`. Use `static const int xzww;` on `Int32x4`.
  static const int xzww;

  /// Declared by `dart:typed_data`. Use `static const int xzwx;` on `Int32x4`.
  static const int xzwx;

  /// Declared by `dart:typed_data`. Use `static const int xzwy;` on `Int32x4`.
  static const int xzwy;

  /// Declared by `dart:typed_data`. Use `static const int xzwz;` on `Int32x4`.
  static const int xzwz;

  /// Declared by `dart:typed_data`. Use `static const int xzxw;` on `Int32x4`.
  static const int xzxw;

  /// Declared by `dart:typed_data`. Use `static const int xzxx;` on `Int32x4`.
  static const int xzxx;

  /// Declared by `dart:typed_data`. Use `static const int xzxy;` on `Int32x4`.
  static const int xzxy;

  /// Declared by `dart:typed_data`. Use `static const int xzxz;` on `Int32x4`.
  static const int xzxz;

  /// Declared by `dart:typed_data`. Use `static const int xzyw;` on `Int32x4`.
  static const int xzyw;

  /// Declared by `dart:typed_data`. Use `static const int xzyx;` on `Int32x4`.
  static const int xzyx;

  /// Declared by `dart:typed_data`. Use `static const int xzyy;` on `Int32x4`.
  static const int xzyy;

  /// Declared by `dart:typed_data`. Use `static const int xzyz;` on `Int32x4`.
  static const int xzyz;

  /// Declared by `dart:typed_data`. Use `static const int xzzw;` on `Int32x4`.
  static const int xzzw;

  /// Declared by `dart:typed_data`. Use `static const int xzzx;` on `Int32x4`.
  static const int xzzx;

  /// Declared by `dart:typed_data`. Use `static const int xzzy;` on `Int32x4`.
  static const int xzzy;

  /// Declared by `dart:typed_data`. Use `static const int xzzz;` on `Int32x4`.
  static const int xzzz;

  /// Extract 32-bit mask from y lane.
  int y;

  /// Declared by `dart:typed_data`. Use `static const int ywww;` on `Int32x4`.
  static const int ywww;

  /// Declared by `dart:typed_data`. Use `static const int ywwx;` on `Int32x4`.
  static const int ywwx;

  /// Declared by `dart:typed_data`. Use `static const int ywwy;` on `Int32x4`.
  static const int ywwy;

  /// Declared by `dart:typed_data`. Use `static const int ywwz;` on `Int32x4`.
  static const int ywwz;

  /// Declared by `dart:typed_data`. Use `static const int ywxw;` on `Int32x4`.
  static const int ywxw;

  /// Declared by `dart:typed_data`. Use `static const int ywxx;` on `Int32x4`.
  static const int ywxx;

  /// Declared by `dart:typed_data`. Use `static const int ywxy;` on `Int32x4`.
  static const int ywxy;

  /// Declared by `dart:typed_data`. Use `static const int ywxz;` on `Int32x4`.
  static const int ywxz;

  /// Declared by `dart:typed_data`. Use `static const int ywyw;` on `Int32x4`.
  static const int ywyw;

  /// Declared by `dart:typed_data`. Use `static const int ywyx;` on `Int32x4`.
  static const int ywyx;

  /// Declared by `dart:typed_data`. Use `static const int ywyy;` on `Int32x4`.
  static const int ywyy;

  /// Declared by `dart:typed_data`. Use `static const int ywyz;` on `Int32x4`.
  static const int ywyz;

  /// Declared by `dart:typed_data`. Use `static const int ywzw;` on `Int32x4`.
  static const int ywzw;

  /// Declared by `dart:typed_data`. Use `static const int ywzx;` on `Int32x4`.
  static const int ywzx;

  /// Declared by `dart:typed_data`. Use `static const int ywzy;` on `Int32x4`.
  static const int ywzy;

  /// Declared by `dart:typed_data`. Use `static const int ywzz;` on `Int32x4`.
  static const int ywzz;

  /// Declared by `dart:typed_data`. Use `static const int yxww;` on `Int32x4`.
  static const int yxww;

  /// Declared by `dart:typed_data`. Use `static const int yxwx;` on `Int32x4`.
  static const int yxwx;

  /// Declared by `dart:typed_data`. Use `static const int yxwy;` on `Int32x4`.
  static const int yxwy;

  /// Declared by `dart:typed_data`. Use `static const int yxwz;` on `Int32x4`.
  static const int yxwz;

  /// Declared by `dart:typed_data`. Use `static const int yxxw;` on `Int32x4`.
  static const int yxxw;

  /// Declared by `dart:typed_data`. Use `static const int yxxx;` on `Int32x4`.
  static const int yxxx;

  /// Declared by `dart:typed_data`. Use `static const int yxxy;` on `Int32x4`.
  static const int yxxy;

  /// Declared by `dart:typed_data`. Use `static const int yxxz;` on `Int32x4`.
  static const int yxxz;

  /// Declared by `dart:typed_data`. Use `static const int yxyw;` on `Int32x4`.
  static const int yxyw;

  /// Declared by `dart:typed_data`. Use `static const int yxyx;` on `Int32x4`.
  static const int yxyx;

  /// Declared by `dart:typed_data`. Use `static const int yxyy;` on `Int32x4`.
  static const int yxyy;

  /// Declared by `dart:typed_data`. Use `static const int yxyz;` on `Int32x4`.
  static const int yxyz;

  /// Declared by `dart:typed_data`. Use `static const int yxzw;` on `Int32x4`.
  static const int yxzw;

  /// Declared by `dart:typed_data`. Use `static const int yxzx;` on `Int32x4`.
  static const int yxzx;

  /// Declared by `dart:typed_data`. Use `static const int yxzy;` on `Int32x4`.
  static const int yxzy;

  /// Declared by `dart:typed_data`. Use `static const int yxzz;` on `Int32x4`.
  static const int yxzz;

  /// Declared by `dart:typed_data`. Use `static const int yyww;` on `Int32x4`.
  static const int yyww;

  /// Declared by `dart:typed_data`. Use `static const int yywx;` on `Int32x4`.
  static const int yywx;

  /// Declared by `dart:typed_data`. Use `static const int yywy;` on `Int32x4`.
  static const int yywy;

  /// Declared by `dart:typed_data`. Use `static const int yywz;` on `Int32x4`.
  static const int yywz;

  /// Declared by `dart:typed_data`. Use `static const int yyxw;` on `Int32x4`.
  static const int yyxw;

  /// Declared by `dart:typed_data`. Use `static const int yyxx;` on `Int32x4`.
  static const int yyxx;

  /// Declared by `dart:typed_data`. Use `static const int yyxy;` on `Int32x4`.
  static const int yyxy;

  /// Declared by `dart:typed_data`. Use `static const int yyxz;` on `Int32x4`.
  static const int yyxz;

  /// Declared by `dart:typed_data`. Use `static const int yyyw;` on `Int32x4`.
  static const int yyyw;

  /// Declared by `dart:typed_data`. Use `static const int yyyx;` on `Int32x4`.
  static const int yyyx;

  /// Declared by `dart:typed_data`. Use `static const int yyyy;` on `Int32x4`.
  static const int yyyy;

  /// Declared by `dart:typed_data`. Use `static const int yyyz;` on `Int32x4`.
  static const int yyyz;

  /// Declared by `dart:typed_data`. Use `static const int yyzw;` on `Int32x4`.
  static const int yyzw;

  /// Declared by `dart:typed_data`. Use `static const int yyzx;` on `Int32x4`.
  static const int yyzx;

  /// Declared by `dart:typed_data`. Use `static const int yyzy;` on `Int32x4`.
  static const int yyzy;

  /// Declared by `dart:typed_data`. Use `static const int yyzz;` on `Int32x4`.
  static const int yyzz;

  /// Declared by `dart:typed_data`. Use `static const int yzww;` on `Int32x4`.
  static const int yzww;

  /// Declared by `dart:typed_data`. Use `static const int yzwx;` on `Int32x4`.
  static const int yzwx;

  /// Declared by `dart:typed_data`. Use `static const int yzwy;` on `Int32x4`.
  static const int yzwy;

  /// Declared by `dart:typed_data`. Use `static const int yzwz;` on `Int32x4`.
  static const int yzwz;

  /// Declared by `dart:typed_data`. Use `static const int yzxw;` on `Int32x4`.
  static const int yzxw;

  /// Declared by `dart:typed_data`. Use `static const int yzxx;` on `Int32x4`.
  static const int yzxx;

  /// Declared by `dart:typed_data`. Use `static const int yzxy;` on `Int32x4`.
  static const int yzxy;

  /// Declared by `dart:typed_data`. Use `static const int yzxz;` on `Int32x4`.
  static const int yzxz;

  /// Declared by `dart:typed_data`. Use `static const int yzyw;` on `Int32x4`.
  static const int yzyw;

  /// Declared by `dart:typed_data`. Use `static const int yzyx;` on `Int32x4`.
  static const int yzyx;

  /// Declared by `dart:typed_data`. Use `static const int yzyy;` on `Int32x4`.
  static const int yzyy;

  /// Declared by `dart:typed_data`. Use `static const int yzyz;` on `Int32x4`.
  static const int yzyz;

  /// Declared by `dart:typed_data`. Use `static const int yzzw;` on `Int32x4`.
  static const int yzzw;

  /// Declared by `dart:typed_data`. Use `static const int yzzx;` on `Int32x4`.
  static const int yzzx;

  /// Declared by `dart:typed_data`. Use `static const int yzzy;` on `Int32x4`.
  static const int yzzy;

  /// Declared by `dart:typed_data`. Use `static const int yzzz;` on `Int32x4`.
  static const int yzzz;

  /// Extract 32-bit mask from z lane.
  int z;

  /// Declared by `dart:typed_data`. Use `static const int zwww;` on `Int32x4`.
  static const int zwww;

  /// Declared by `dart:typed_data`. Use `static const int zwwx;` on `Int32x4`.
  static const int zwwx;

  /// Declared by `dart:typed_data`. Use `static const int zwwy;` on `Int32x4`.
  static const int zwwy;

  /// Declared by `dart:typed_data`. Use `static const int zwwz;` on `Int32x4`.
  static const int zwwz;

  /// Declared by `dart:typed_data`. Use `static const int zwxw;` on `Int32x4`.
  static const int zwxw;

  /// Declared by `dart:typed_data`. Use `static const int zwxx;` on `Int32x4`.
  static const int zwxx;

  /// Declared by `dart:typed_data`. Use `static const int zwxy;` on `Int32x4`.
  static const int zwxy;

  /// Declared by `dart:typed_data`. Use `static const int zwxz;` on `Int32x4`.
  static const int zwxz;

  /// Declared by `dart:typed_data`. Use `static const int zwyw;` on `Int32x4`.
  static const int zwyw;

  /// Declared by `dart:typed_data`. Use `static const int zwyx;` on `Int32x4`.
  static const int zwyx;

  /// Declared by `dart:typed_data`. Use `static const int zwyy;` on `Int32x4`.
  static const int zwyy;

  /// Declared by `dart:typed_data`. Use `static const int zwyz;` on `Int32x4`.
  static const int zwyz;

  /// Declared by `dart:typed_data`. Use `static const int zwzw;` on `Int32x4`.
  static const int zwzw;

  /// Declared by `dart:typed_data`. Use `static const int zwzx;` on `Int32x4`.
  static const int zwzx;

  /// Declared by `dart:typed_data`. Use `static const int zwzy;` on `Int32x4`.
  static const int zwzy;

  /// Declared by `dart:typed_data`. Use `static const int zwzz;` on `Int32x4`.
  static const int zwzz;

  /// Declared by `dart:typed_data`. Use `static const int zxww;` on `Int32x4`.
  static const int zxww;

  /// Declared by `dart:typed_data`. Use `static const int zxwx;` on `Int32x4`.
  static const int zxwx;

  /// Declared by `dart:typed_data`. Use `static const int zxwy;` on `Int32x4`.
  static const int zxwy;

  /// Declared by `dart:typed_data`. Use `static const int zxwz;` on `Int32x4`.
  static const int zxwz;

  /// Declared by `dart:typed_data`. Use `static const int zxxw;` on `Int32x4`.
  static const int zxxw;

  /// Declared by `dart:typed_data`. Use `static const int zxxx;` on `Int32x4`.
  static const int zxxx;

  /// Declared by `dart:typed_data`. Use `static const int zxxy;` on `Int32x4`.
  static const int zxxy;

  /// Declared by `dart:typed_data`. Use `static const int zxxz;` on `Int32x4`.
  static const int zxxz;

  /// Declared by `dart:typed_data`. Use `static const int zxyw;` on `Int32x4`.
  static const int zxyw;

  /// Declared by `dart:typed_data`. Use `static const int zxyx;` on `Int32x4`.
  static const int zxyx;

  /// Declared by `dart:typed_data`. Use `static const int zxyy;` on `Int32x4`.
  static const int zxyy;

  /// Declared by `dart:typed_data`. Use `static const int zxyz;` on `Int32x4`.
  static const int zxyz;

  /// Declared by `dart:typed_data`. Use `static const int zxzw;` on `Int32x4`.
  static const int zxzw;

  /// Declared by `dart:typed_data`. Use `static const int zxzx;` on `Int32x4`.
  static const int zxzx;

  /// Declared by `dart:typed_data`. Use `static const int zxzy;` on `Int32x4`.
  static const int zxzy;

  /// Declared by `dart:typed_data`. Use `static const int zxzz;` on `Int32x4`.
  static const int zxzz;

  /// Declared by `dart:typed_data`. Use `static const int zyww;` on `Int32x4`.
  static const int zyww;

  /// Declared by `dart:typed_data`. Use `static const int zywx;` on `Int32x4`.
  static const int zywx;

  /// Declared by `dart:typed_data`. Use `static const int zywy;` on `Int32x4`.
  static const int zywy;

  /// Declared by `dart:typed_data`. Use `static const int zywz;` on `Int32x4`.
  static const int zywz;

  /// Declared by `dart:typed_data`. Use `static const int zyxw;` on `Int32x4`.
  static const int zyxw;

  /// Declared by `dart:typed_data`. Use `static const int zyxx;` on `Int32x4`.
  static const int zyxx;

  /// Declared by `dart:typed_data`. Use `static const int zyxy;` on `Int32x4`.
  static const int zyxy;

  /// Declared by `dart:typed_data`. Use `static const int zyxz;` on `Int32x4`.
  static const int zyxz;

  /// Declared by `dart:typed_data`. Use `static const int zyyw;` on `Int32x4`.
  static const int zyyw;

  /// Declared by `dart:typed_data`. Use `static const int zyyx;` on `Int32x4`.
  static const int zyyx;

  /// Declared by `dart:typed_data`. Use `static const int zyyy;` on `Int32x4`.
  static const int zyyy;

  /// Declared by `dart:typed_data`. Use `static const int zyyz;` on `Int32x4`.
  static const int zyyz;

  /// Declared by `dart:typed_data`. Use `static const int zyzw;` on `Int32x4`.
  static const int zyzw;

  /// Declared by `dart:typed_data`. Use `static const int zyzx;` on `Int32x4`.
  static const int zyzx;

  /// Declared by `dart:typed_data`. Use `static const int zyzy;` on `Int32x4`.
  static const int zyzy;

  /// Declared by `dart:typed_data`. Use `static const int zyzz;` on `Int32x4`.
  static const int zyzz;

  /// Declared by `dart:typed_data`. Use `static const int zzww;` on `Int32x4`.
  static const int zzww;

  /// Declared by `dart:typed_data`. Use `static const int zzwx;` on `Int32x4`.
  static const int zzwx;

  /// Declared by `dart:typed_data`. Use `static const int zzwy;` on `Int32x4`.
  static const int zzwy;

  /// Declared by `dart:typed_data`. Use `static const int zzwz;` on `Int32x4`.
  static const int zzwz;

  /// Declared by `dart:typed_data`. Use `static const int zzxw;` on `Int32x4`.
  static const int zzxw;

  /// Declared by `dart:typed_data`. Use `static const int zzxx;` on `Int32x4`.
  static const int zzxx;

  /// Declared by `dart:typed_data`. Use `static const int zzxy;` on `Int32x4`.
  static const int zzxy;

  /// Declared by `dart:typed_data`. Use `static const int zzxz;` on `Int32x4`.
  static const int zzxz;

  /// Declared by `dart:typed_data`. Use `static const int zzyw;` on `Int32x4`.
  static const int zzyw;

  /// Declared by `dart:typed_data`. Use `static const int zzyx;` on `Int32x4`.
  static const int zzyx;

  /// Declared by `dart:typed_data`. Use `static const int zzyy;` on `Int32x4`.
  static const int zzyy;

  /// Declared by `dart:typed_data`. Use `static const int zzyz;` on `Int32x4`.
  static const int zzyz;

  /// Declared by `dart:typed_data`. Use `static const int zzzw;` on `Int32x4`.
  static const int zzzw;

  /// Declared by `dart:typed_data`. Use `static const int zzzx;` on `Int32x4`.
  static const int zzzx;

  /// Declared by `dart:typed_data`. Use `static const int zzzy;` on `Int32x4`.
  static const int zzzy;

  /// Declared by `dart:typed_data`. Use `static const int zzzz;` on `Int32x4`.
  static const int zzzz;

}
