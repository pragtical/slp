import 'dart:typed_data';

/// Float64x2 immutable value type and operations.
///
/// Float64x2 stores 2 64-bit floating point values in "lanes". The lanes are "x" and "y" respectively.
class Float64x2 {

  /// Uses the "x" and "y" lanes from `v`.
  Float64x2.fromFloat32x4(Float32x4 v);

  /// Declared by `dart:typed_data`. Use `Float64x2(double x, double y);` on `Float64x2`.
  Float64x2(double x, double y);

  /// Declared by `dart:typed_data`. Use `Float64x2.splat(double v);` on `Float64x2`.
  Float64x2.splat(double v);

  /// Creates a `Float64x2` with all values being zero.
  ///
  /// The created value has the same x and y value, which is the 64-bit floating point zero value.
  Float64x2.zero();

  /// The lane-wise absolute value of this Float64x2.
  Float64x2 abs();

  /// Lane-wise clamp this Float64x2 to be in the range `lowerLimit`-`upperLimit`.
  Float64x2 clamp(Float64x2 lowerLimit, Float64x2 upperLimit);

  /// The lane-wise maximum value in this Float64x2 or `other`.
  Float64x2 max(Float64x2 other);

  /// The lane-wise minimum value in this Float64x2 or `other`.
  Float64x2 min(Float64x2 other);

  /// Multiplication operator.
  Float64x2 operator *(Float64x2 other);

  /// Addition operator.
  Float64x2 operator +(Float64x2 other);

  /// Subtraction operator.
  Float64x2 operator -(Float64x2 other);

  /// Division operator.
  Float64x2 operator /(Float64x2 other);

  /// Negate operator.
  Float64x2 operator unary-();

  /// Returns a copy of this Float64x2 each lane being scaled by `s`. Equivalent to this * new Float64x2.splat(s)
  Float64x2 scale(double s);

  /// Extract the sign bits from each lane return them in the first 2 bits. "x" lane is bit 0. "y" lane is bit 1.
  int signMask;

  /// The lane-wise square root of this Float64x2.
  Float64x2 sqrt();

  /// Returns a new Float64x2 copied from this Float64x2 with a new x value.
  Float64x2 withX(double x);

  /// Returns a new Float64x2 copied from this Float64x2 with a new y value.
  Float64x2 withY(double y);

  /// Extracted x value.
  double x;

  /// Extracted y value.
  double y;

}
