import 'dart:typed_data';

/// Four 32-bit floating point values.
///
/// Float32x4 stores four 32-bit floating point values in "lanes". The lanes are named x, y, z, and w respectively.
class Float32x4 {

  /// Creates a `Float32x4` with its x and y lanes set to values from `xy`.
  ///
  /// The created value has Float32x4.x and Float32x4.y values which are the conversions of the Float64x2.x and Float64x2.y lanes of `xy` to 32-bit floating point values. The Float32x4.z and Float32x4.w lanes are set to the zero value.
  Float32x4.fromFloat64x2(Float64x2 xy);

  /// Creates a `Float32x4` with 32-bit float values from the provided bits.
  ///
  /// The created value has Float32x4.x, Float32x4.y, Float32x4.z and Float32x4.w values, which are the 32-bit floating point values of the bit-representations of the corresponding lanes of `bits`.
  Float32x4.fromInt32x4Bits(Int32x4 bits);

  /// Creates a `Float32x4` containing the 32-bit float values of the arguments.
  ///
  /// The created value has Float32x4.x, Float32x4.y, Float32x4.z and Float32x4.w values that are the 32-bit floating point values created from the `x`, `y`, `z` and `w` arguments by conversion from 64-bit floating point to 32-bit floating point values.
  Float32x4(double x, double y, double z, double w,);

  /// Creates a `Float32x4` with the same 32-bit float value four times.
  ///
  /// The created value has the same Float32x4.x, Float32x4.y, Float32x4.z and Float32x4.w value, which is the 32-bit floating point value created by converting the 64-bit floating point `value` to a 32-bit floating point value.
  Float32x4.splat(double value);

  /// Creates a `Float32x4` with all values being zero.
  ///
  /// The created value has the same x, y, z and w value, which is the 32-bit floating point zero value.
  Float32x4.zero();

  /// Lane-wise conversion to absolute value.
  ///
  /// Converts each lane's value to a non-negative value by negating the value if it is negative, and keeping the original value if it is not negative.
  Float32x4 abs();

  /// Lane-wise clamp to a range.
  ///
  /// Clamps the value of each lane to a minimum value of the corresponding lane of `lowerLimit` and a maximum value of the corresponding lane of `upperLimit`. If the original value is lower than the minimum value, the result is the minimum value, and if original value is greater than the maximum value, the result is the maximum value. The result is unspecified if the maximum value is lower than the minimum value, or if any of the three values is a NaN value, other than that the result will be one of those three values, or possibly a different NaN value if any value is a NaN value.
  Float32x4 clamp(Float32x4 lowerLimit, Float32x4 upperLimit);

  /// Lane-wise equals comparison.
  ///
  /// Compares the 32-bit floating point value of each lane of this to the value of the corresponding lane of `other`, using 32-bit floating point comparison. For floating point comparisons, a comparison with a NaN value is always false, and -0.0 (negative zero) is considered equal to 0.0 (positive zero), and not less strictly than it. The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is equal to the value from `other`, and the result is 0 (all bits cleared) if not, including if either value is a NaN value.
  Int32x4 equal(Float32x4 other);

  /// Lane-wise greater-than comparison.
  ///
  /// Compares the 32-bit floating point value of each lane of this to the value of the corresponding lane of `other`, using 32-bit floating point comparison. For floating point comparisons, a comparison with a NaN value is always false, and -0.0 (negative zero) is considered equal to 0.0 (positive zero), and not less strictly than it. The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is greater than the value from `other`, and the result is 0 (all bits cleared) if not, including if either value is a NaN value.
  Int32x4 greaterThan(Float32x4 other);

  /// Lane-wise greater-than-or-equal comparison.
  ///
  /// Compares the 32-bit floating point value of each lane of this to the value of the corresponding lane of `other`, using 32-bit floating point comparison. For floating point comparisons, a comparison with a NaN value is always false, and -0.0 (negative zero) is considered equal to 0.0 (positive zero), and not less strictly than it. The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is greater than or equal to the value from `other`, and the result is 0 (all bits cleared) if not, including if either value is a NaN value.
  Int32x4 greaterThanOrEqual(Float32x4 other);

  /// Lane-wise less-than comparison.
  ///
  /// Compares the 32-bit floating point value of each lane of this to the value of the corresponding lane of `other`, using 32-bit floating point comparison. For floating point comparisons, a comparison with a NaN value is always false, and -0.0 (negative zero) is considered equal to 0.0 (positive zero), and not less strictly than it. The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is less than the value from `other`, and the result is 0 (all bits cleared) if not, including if either value is a NaN value.
  Int32x4 lessThan(Float32x4 other);

  /// Lane-wise less-than-or-equal comparison.
  ///
  /// Compares the 32-bit floating point value of each lane of this to the value of the corresponding lane of `other`, using 32-bit floating point comparison. For floating point comparisons, a comparison with a NaN value is always false, and -0.0 (negative zero) is considered equal to 0.0 (positive zero), and not less strictly than it. The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is less than or equal to the value from `other`, and the result is 0 (all bits cleared) if not, including if either value is a NaN value.
  Int32x4 lessThanOrEqual(Float32x4 other);

  /// Lane-wise maximum.
  ///
  /// For each lane select the greater of the lane value of this and `other`.
  Float32x4 max(Float32x4 other);

  /// Lane-wise minimum.
  ///
  /// For each lane select the lesser of the lane value of this and `other`.
  Float32x4 min(Float32x4 other);

  /// Lane-wise not-equals comparison.
  ///
  /// Compares the 32-bit floating point value of each lane of this to the value of the corresponding lane of `other`, using 32-bit floating point comparison. For floating point comparisons, a comparison with a NaN value is always false, and -0.0 (negative zero) is considered equal to 0.0 (positive zero), and not less strictly than it. The result for a lane is a 32-bit signed integer which is -1 (all bits set) if the value from this object is not equal to the value from `other`, and the result is 0 (all bits cleared) if not, including if either value is a NaN value.
  Int32x4 notEqual(Float32x4 other);

  /// Lane-wise multiplication.
  ///
  /// Multiplies the value of each lane of this value with the value of the corresponding lane of `other`.
  Float32x4 operator *(Float32x4 other);

  /// Lane-wise addition.
  ///
  /// Adds the value of each lane of this value to the value of the corresponding lane of `other`.
  Float32x4 operator +(Float32x4 other);

  /// Lane-wise subtraction.
  ///
  /// Subtracts the value of each lane of `other` from the value of the corresponding lane of this value.
  Float32x4 operator -(Float32x4 other);

  /// Lane-wise division.
  ///
  /// Divides the value of each lane of this value with the value of the corresponding lane of `other`.
  Float32x4 operator /(Float32x4 other);

  /// Lane-wise negation.
  ///
  /// Returns a result where each lane is the negation of the corresponding lane of this value.
  Float32x4 operator unary-();

  /// Lane-wise reciprocal.
  ///
  /// For each lane compute the result of dividing 1.0 by the lane's value.
  Float32x4 reciprocal();

  /// Lane-wise approximation of reciprocal square root.
  ///
  /// Approximates the same result as reciprocal followed by sqrt, or sqrt followed by reciprocal, but may be more precise and/or efficient due to computing the result directly, rather than not creating a an intermediate result, and possibly by working entirely at a reduced precision.
  Float32x4 reciprocalSqrt();

  /// Lane-wise multiplication by `scale`.
  ///
  /// Returns a result where each lane is the result of multiplying the corresponding lane of this value with `scale`. This can happen either by converting the lane value to a 64-bit floating point value, multiplying it with `scale` and converting the result back to a 32-bit floating point value, or by converting `scale` to a 32-bit floating point value and performing a 32-bit floating point multiplication.
  Float32x4 scale(double scale);

  /// Shuffle the lane values based on the `mask`.
  ///
  /// The `mask` must be one of the 256 shuffle masks from xxxx to wwww.
  Float32x4 shuffle(int mask);

  /// Mixes lanes chosen from two Float32x4 values using a `mask`.
  ///
  /// Creates a new Float32x4 where the x and y lanes are chosen from the lanes of this value selected by the first two letters of the `mask`'s name, and the z and w lanes are the lanes of `other` selected by the last two letters of the `mask`'s name.
  Float32x4 shuffleMix(Float32x4 other, int mask);

  /// The sign bits of each lane as single bits.
  ///
  /// The sign bits of each lane's 32-bit floating point value are stored in the low four bits of this value:
  int signMask;

  /// Lane-wise square root.
  ///
  /// For each lane compute the 32-bit floating point square root of the lane's value.
  Float32x4 sqrt();

  /// The value of the "w" lane.
  double w;

  /// This value, but with the value of the Float32x4.w lane set to `w`.
  ///
  /// Returns a new Float32x4 with the same values for the x, y and z lanes as this value, and with a Float32x4.w lane having the value `w` converted to a 32-bit floating point number.
  Float32x4 withW(double w);

  /// This value, but with the value of the Float32x4.x lane set to `x`.
  ///
  /// Returns a new Float32x4 with the same values for the y, z and w lanes as this value, and with a Float32x4.x lane having the value `x` converted to a 32-bit floating point number.
  Float32x4 withX(double x);

  /// This value, but with the value of the Float32x4.y lane set to `y`.
  ///
  /// Returns a new Float32x4 with the same values for the x, z and w lanes as this value, and with a Float32x4.y lane having the value `y` converted to a 32-bit floating point number.
  Float32x4 withY(double y);

  /// This value, but with the value of the Float32x4.z lane set to `z`.
  ///
  /// Returns a new Float32x4 with the same values for the x, y and w lanes as this value, and with a Float32x4.z lane having the value `z` converted to a 32-bit floating point number.
  Float32x4 withZ(double z);

  /// Shuffle mask "wwww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwww;

  /// Shuffle mask "wwwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwwx;

  /// Shuffle mask "wwwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwwy;

  /// Shuffle mask "wwwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwwz;

  /// Shuffle mask "wwxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwxw;

  /// Shuffle mask "wwxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwxx;

  /// Shuffle mask "wwxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwxy;

  /// Shuffle mask "wwxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwxz;

  /// Shuffle mask "wwyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwyw;

  /// Shuffle mask "wwyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwyx;

  /// Shuffle mask "wwyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwyy;

  /// Shuffle mask "wwyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwyz;

  /// Shuffle mask "wwzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwzw;

  /// Shuffle mask "wwzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwzx;

  /// Shuffle mask "wwzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwzy;

  /// Shuffle mask "wwzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wwzz;

  /// Shuffle mask "wxww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxww;

  /// Shuffle mask "wxwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxwx;

  /// Shuffle mask "wxwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxwy;

  /// Shuffle mask "wxwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxwz;

  /// Shuffle mask "wxxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxxw;

  /// Shuffle mask "wxxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxxx;

  /// Shuffle mask "wxxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxxy;

  /// Shuffle mask "wxxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxxz;

  /// Shuffle mask "wxyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxyw;

  /// Shuffle mask "wxyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxyx;

  /// Shuffle mask "wxyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxyy;

  /// Shuffle mask "wxyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxyz;

  /// Shuffle mask "wxzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxzw;

  /// Shuffle mask "wxzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxzx;

  /// Shuffle mask "wxzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxzy;

  /// Shuffle mask "wxzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wxzz;

  /// Shuffle mask "wyww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyww;

  /// Shuffle mask "wywx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wywx;

  /// Shuffle mask "wywy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wywy;

  /// Shuffle mask "wywz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wywz;

  /// Shuffle mask "wyxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyxw;

  /// Shuffle mask "wyxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyxx;

  /// Shuffle mask "wyxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyxy;

  /// Shuffle mask "wyxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyxz;

  /// Shuffle mask "wyyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyyw;

  /// Shuffle mask "wyyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyyx;

  /// Shuffle mask "wyyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyyy;

  /// Shuffle mask "wyyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyyz;

  /// Shuffle mask "wyzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyzw;

  /// Shuffle mask "wyzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyzx;

  /// Shuffle mask "wyzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyzy;

  /// Shuffle mask "wyzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wyzz;

  /// Shuffle mask "wzww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzww;

  /// Shuffle mask "wzwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzwx;

  /// Shuffle mask "wzwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzwy;

  /// Shuffle mask "wzwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzwz;

  /// Shuffle mask "wzxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzxw;

  /// Shuffle mask "wzxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzxx;

  /// Shuffle mask "wzxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzxy;

  /// Shuffle mask "wzxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzxz;

  /// Shuffle mask "wzyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzyw;

  /// Shuffle mask "wzyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzyx;

  /// Shuffle mask "wzyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzyy;

  /// Shuffle mask "wzyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzyz;

  /// Shuffle mask "wzzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzzw;

  /// Shuffle mask "wzzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzzx;

  /// Shuffle mask "wzzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzzy;

  /// Shuffle mask "wzzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int wzzz;

  /// The value of the "x" lane.
  double x;

  /// Shuffle mask "xwww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwww;

  /// Shuffle mask "xwwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwwx;

  /// Shuffle mask "xwwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwwy;

  /// Shuffle mask "xwwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwwz;

  /// Shuffle mask "xwxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwxw;

  /// Shuffle mask "xwxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwxx;

  /// Shuffle mask "xwxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwxy;

  /// Shuffle mask "xwxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwxz;

  /// Shuffle mask "xwyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwyw;

  /// Shuffle mask "xwyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwyx;

  /// Shuffle mask "xwyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwyy;

  /// Shuffle mask "xwyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwyz;

  /// Shuffle mask "xwzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwzw;

  /// Shuffle mask "xwzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwzx;

  /// Shuffle mask "xwzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwzy;

  /// Shuffle mask "xwzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xwzz;

  /// Shuffle mask "xxww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxww;

  /// Shuffle mask "xxwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxwx;

  /// Shuffle mask "xxwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxwy;

  /// Shuffle mask "xxwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxwz;

  /// Shuffle mask "xxxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxxw;

  /// Shuffle mask "xxxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxxx;

  /// Shuffle mask "xxxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxxy;

  /// Shuffle mask "xxxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxxz;

  /// Shuffle mask "xxyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxyw;

  /// Shuffle mask "xxyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxyx;

  /// Shuffle mask "xxyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxyy;

  /// Shuffle mask "xxyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxyz;

  /// Shuffle mask "xxzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxzw;

  /// Shuffle mask "xxzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxzx;

  /// Shuffle mask "xxzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxzy;

  /// Shuffle mask "xxzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xxzz;

  /// Shuffle mask "xyww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyww;

  /// Shuffle mask "xywx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xywx;

  /// Shuffle mask "xywy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xywy;

  /// Shuffle mask "xywz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xywz;

  /// Shuffle mask "xyxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyxw;

  /// Shuffle mask "xyxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyxx;

  /// Shuffle mask "xyxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyxy;

  /// Shuffle mask "xyxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyxz;

  /// Shuffle mask "xyyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyyw;

  /// Shuffle mask "xyyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyyx;

  /// Shuffle mask "xyyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyyy;

  /// Shuffle mask "xyyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyyz;

  /// Shuffle mask "xyzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyzw;

  /// Shuffle mask "xyzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyzx;

  /// Shuffle mask "xyzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyzy;

  /// Shuffle mask "xyzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xyzz;

  /// Shuffle mask "xzww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzww;

  /// Shuffle mask "xzwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzwx;

  /// Shuffle mask "xzwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzwy;

  /// Shuffle mask "xzwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzwz;

  /// Shuffle mask "xzxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzxw;

  /// Shuffle mask "xzxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzxx;

  /// Shuffle mask "xzxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzxy;

  /// Shuffle mask "xzxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzxz;

  /// Shuffle mask "xzyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzyw;

  /// Shuffle mask "xzyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzyx;

  /// Shuffle mask "xzyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzyy;

  /// Shuffle mask "xzyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzyz;

  /// Shuffle mask "xzzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzzw;

  /// Shuffle mask "xzzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzzx;

  /// Shuffle mask "xzzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzzy;

  /// Shuffle mask "xzzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int xzzz;

  /// The value of the "y" lane.
  double y;

  /// Shuffle mask "ywww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywww;

  /// Shuffle mask "ywwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywwx;

  /// Shuffle mask "ywwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywwy;

  /// Shuffle mask "ywwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywwz;

  /// Shuffle mask "ywxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywxw;

  /// Shuffle mask "ywxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywxx;

  /// Shuffle mask "ywxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywxy;

  /// Shuffle mask "ywxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywxz;

  /// Shuffle mask "ywyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywyw;

  /// Shuffle mask "ywyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywyx;

  /// Shuffle mask "ywyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywyy;

  /// Shuffle mask "ywyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywyz;

  /// Shuffle mask "ywzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywzw;

  /// Shuffle mask "ywzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywzx;

  /// Shuffle mask "ywzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywzy;

  /// Shuffle mask "ywzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int ywzz;

  /// Shuffle mask "yxww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxww;

  /// Shuffle mask "yxwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxwx;

  /// Shuffle mask "yxwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxwy;

  /// Shuffle mask "yxwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxwz;

  /// Shuffle mask "yxxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxxw;

  /// Shuffle mask "yxxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxxx;

  /// Shuffle mask "yxxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxxy;

  /// Shuffle mask "yxxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxxz;

  /// Shuffle mask "yxyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxyw;

  /// Shuffle mask "yxyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxyx;

  /// Shuffle mask "yxyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxyy;

  /// Shuffle mask "yxyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxyz;

  /// Shuffle mask "yxzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxzw;

  /// Shuffle mask "yxzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxzx;

  /// Shuffle mask "yxzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxzy;

  /// Shuffle mask "yxzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yxzz;

  /// Shuffle mask "yyww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyww;

  /// Shuffle mask "yywx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yywx;

  /// Shuffle mask "yywy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yywy;

  /// Shuffle mask "yywz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yywz;

  /// Shuffle mask "yyxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyxw;

  /// Shuffle mask "yyxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyxx;

  /// Shuffle mask "yyxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyxy;

  /// Shuffle mask "yyxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyxz;

  /// Shuffle mask "yyyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyyw;

  /// Shuffle mask "yyyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyyx;

  /// Shuffle mask "yyyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyyy;

  /// Shuffle mask "yyyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyyz;

  /// Shuffle mask "yyzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyzw;

  /// Shuffle mask "yyzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyzx;

  /// Shuffle mask "yyzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyzy;

  /// Shuffle mask "yyzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yyzz;

  /// Shuffle mask "yzww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzww;

  /// Shuffle mask "yzwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzwx;

  /// Shuffle mask "yzwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzwy;

  /// Shuffle mask "yzwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzwz;

  /// Shuffle mask "yzxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzxw;

  /// Shuffle mask "yzxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzxx;

  /// Shuffle mask "yzxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzxy;

  /// Shuffle mask "yzxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzxz;

  /// Shuffle mask "yzyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzyw;

  /// Shuffle mask "yzyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzyx;

  /// Shuffle mask "yzyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzyy;

  /// Shuffle mask "yzyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzyz;

  /// Shuffle mask "yzzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzzw;

  /// Shuffle mask "yzzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzzx;

  /// Shuffle mask "yzzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzzy;

  /// Shuffle mask "yzzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int yzzz;

  /// The value of the "z" lane.
  double z;

  /// Shuffle mask "zwww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwww;

  /// Shuffle mask "zwwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwwx;

  /// Shuffle mask "zwwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwwy;

  /// Shuffle mask "zwwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwwz;

  /// Shuffle mask "zwxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwxw;

  /// Shuffle mask "zwxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwxx;

  /// Shuffle mask "zwxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwxy;

  /// Shuffle mask "zwxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwxz;

  /// Shuffle mask "zwyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwyw;

  /// Shuffle mask "zwyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwyx;

  /// Shuffle mask "zwyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwyy;

  /// Shuffle mask "zwyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwyz;

  /// Shuffle mask "zwzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwzw;

  /// Shuffle mask "zwzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwzx;

  /// Shuffle mask "zwzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwzy;

  /// Shuffle mask "zwzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zwzz;

  /// Shuffle mask "zxww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxww;

  /// Shuffle mask "zxwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxwx;

  /// Shuffle mask "zxwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxwy;

  /// Shuffle mask "zxwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxwz;

  /// Shuffle mask "zxxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxxw;

  /// Shuffle mask "zxxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxxx;

  /// Shuffle mask "zxxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxxy;

  /// Shuffle mask "zxxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxxz;

  /// Shuffle mask "zxyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxyw;

  /// Shuffle mask "zxyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxyx;

  /// Shuffle mask "zxyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxyy;

  /// Shuffle mask "zxyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxyz;

  /// Shuffle mask "zxzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxzw;

  /// Shuffle mask "zxzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxzx;

  /// Shuffle mask "zxzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxzy;

  /// Shuffle mask "zxzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zxzz;

  /// Shuffle mask "zyww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyww;

  /// Shuffle mask "zywx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zywx;

  /// Shuffle mask "zywy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zywy;

  /// Shuffle mask "zywz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zywz;

  /// Shuffle mask "zyxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyxw;

  /// Shuffle mask "zyxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyxx;

  /// Shuffle mask "zyxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyxy;

  /// Shuffle mask "zyxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyxz;

  /// Shuffle mask "zyyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyyw;

  /// Shuffle mask "zyyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyyx;

  /// Shuffle mask "zyyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyyy;

  /// Shuffle mask "zyyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyyz;

  /// Shuffle mask "zyzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyzw;

  /// Shuffle mask "zyzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyzx;

  /// Shuffle mask "zyzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyzy;

  /// Shuffle mask "zyzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zyzz;

  /// Shuffle mask "zzww".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzww;

  /// Shuffle mask "zzwx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzwx;

  /// Shuffle mask "zzwy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzwy;

  /// Shuffle mask "zzwz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzwz;

  /// Shuffle mask "zzxw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzxw;

  /// Shuffle mask "zzxx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzxx;

  /// Shuffle mask "zzxy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzxy;

  /// Shuffle mask "zzxz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzxz;

  /// Shuffle mask "zzyw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzyw;

  /// Shuffle mask "zzyx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzyx;

  /// Shuffle mask "zzyy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzyy;

  /// Shuffle mask "zzyz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzyz;

  /// Shuffle mask "zzzw".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzzw;

  /// Shuffle mask "zzzx".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzzx;

  /// Shuffle mask "zzzy".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzzy;

  /// Shuffle mask "zzzz".
  ///
  /// Used by shuffle and shuffleMix.
  static const int zzzz;

}
