using System;

/// <summary>Provides constants and static methods for trigonometric, logarithmic, and other common mathematical functions.</summary>
public class Math {

  /// <summary>Represents the natural logarithmic base, specified by the constant, `e`.</summary>
  public const double E;

  /// <summary>Represents the ratio of the circumference of a circle to its diameter, specified by the constant, π.</summary>
  public const double PI;

  /// <summary>Represents the number of radians in one turn, specified by the constant, τ.</summary>
  public const double Tau;

  /// <summary>Returns the absolute value of a `System.Decimal` number.</summary>
  /// <param name="value">A number that is greater than or equal to `System.Decimal.MinValue`, but less than or equal to `System.Decimal.MaxValue`.</param>
  /// <returns>A decimal number, x, such that 0 ≤ x ≤ `System.Decimal.MaxValue`.</returns>
  public static decimal Abs(decimal value);

  /// <summary>Returns the absolute value of a double-precision floating-point number.</summary>
  /// <param name="value">A number that is greater than or equal to `System.Double.MinValue`, but less than or equal to `System.Double.MaxValue`.</param>
  /// <returns>A double-precision floating-point number, x, such that 0 ≤ x ≤ `System.Double.MaxValue`.</returns>
  public static double Abs(double value);

  /// <summary>Returns the absolute value of a 16-bit signed integer.</summary>
  /// <param name="value">A number that is greater than `System.Int16.MinValue`, but less than or equal to `System.Int16.MaxValue`.</param>
  /// <exception cref="T:System.OverflowException">`value` equals `System.Int16.MinValue`.</exception>
  /// <returns>A 16-bit signed integer, x, such that 0 ≤ x ≤ `System.Int16.MaxValue`.</returns>
  public static short Abs(short value);

  /// <summary>Returns the absolute value of a 32-bit signed integer.</summary>
  /// <param name="value">A number that is greater than `System.Int32.MinValue`, but less than or equal to `System.Int32.MaxValue`.</param>
  /// <exception cref="T:System.OverflowException">`value` equals `System.Int32.MinValue`.</exception>
  /// <returns>A 32-bit signed integer, x, such that 0 ≤ x ≤ `System.Int32.MaxValue`.</returns>
  public static int Abs(int value);

  /// <summary>Returns the absolute value of a 64-bit signed integer.</summary>
  /// <param name="value">A number that is greater than `System.Int64.MinValue`, but less than or equal to `System.Int64.MaxValue`.</param>
  /// <exception cref="T:System.OverflowException">`value` equals `System.Int64.MinValue`.</exception>
  /// <returns>A 64-bit signed integer, x, such that 0 ≤ x ≤ `System.Int64.MaxValue`.</returns>
  public static long Abs(long value);

  /// <summary>Returns the absolute value of a native signed integer.</summary>
  /// <param name="value">A number that is greater than `System.IntPtr.MinValue`, but less than or equal to `System.IntPtr.MaxValue`.</param>
  /// <returns>A native signed integer, x, such that 0 ≤ x ≤ `System.IntPtr.MaxValue`.</returns>
  public static IntPtr Abs(IntPtr value);

  /// <summary>Returns the absolute value of an 8-bit signed integer.</summary>
  /// <param name="value">A number that is greater than `System.SByte.MinValue`, but less than or equal to `System.SByte.MaxValue`.</param>
  /// <exception cref="T:System.OverflowException">`value` equals `System.SByte.MinValue`.</exception>
  /// <returns>An 8-bit signed integer, x, such that 0 ≤ x ≤ `System.SByte.MaxValue`.</returns>
  public static sbyte Abs(sbyte value);

  /// <summary>Returns the absolute value of a single-precision floating-point number.</summary>
  /// <param name="value">A number that is greater than or equal to `System.Single.MinValue`, but less than or equal to `System.Single.MaxValue`.</param>
  /// <returns>A single-precision floating-point number, x, such that 0 ≤ x ≤ `System.Single.MaxValue`.</returns>
  public static float Abs(float value);

  /// <summary>Returns the angle whose cosine is the specified number.</summary>
  /// <param name="d">A number representing a cosine, where `d` must be greater than or equal to -1, but less than or equal to 1.</param>
  /// <returns>An angle, θ, measured in radians, such that 0 ≤ θ ≤ π. -or- `System.Double.NaN` if `d` &lt; -1 or `d` &gt; 1 or `d` equals `System.Double.NaN`.</returns>
  public static double Acos(double d);

  /// <summary>Returns the angle whose hyperbolic cosine is the specified number.</summary>
  /// <param name="d">A number representing a hyperbolic cosine, where `d` must be greater than or equal to 1, but less than or equal to `System.Double.PositiveInfinity`.</param>
  /// <returns>An angle, θ, measured in radians, such that 0 ≤ θ ≤ ∞. -or- `System.Double.NaN` if `d` &lt; 1 or `d` equals `System.Double.NaN`.</returns>
  public static double Acosh(double d);

  /// <summary>Returns the angle whose sine is the specified number.</summary>
  /// <param name="d">A number representing a sine, where `d` must be greater than or equal to -1, but less than or equal to 1.</param>
  /// <returns>An angle, θ, measured in radians, such that -π/2 ≤ θ ≤ π/2. -or- `System.Double.NaN` if `d` &lt; -1 or `d` &gt; 1 or `d` equals `System.Double.NaN`.</returns>
  public static double Asin(double d);

  /// <summary>Returns the angle whose hyperbolic sine is the specified number.</summary>
  /// <param name="d">A number representing a hyperbolic sine, where `d` must be greater than or equal to `System.Double.NegativeInfinity`, but less than or equal to `System.Double.PositiveInfinity`.</param>
  /// <returns>An angle, θ, measured in radians. -or- `System.Double.NaN` if `d` equals `System.Double.NaN`.</returns>
  public static double Asinh(double d);

  /// <summary>Returns the angle whose tangent is the specified number.</summary>
  /// <param name="d">A number representing a tangent.</param>
  /// <returns>An angle, θ, measured in radians, such that -π/2 ≤ θ ≤ π/2. -or- `System.Double.NaN` if `d` equals `System.Double.NaN`, -π/2 rounded to double precision (-1.5707963267949) if `d` equals `System.Double.NegativeInfinity`, or π/2 rounded to double precision (1.5707963267949) if `d` equals `System.Double.PositiveInfinity`.</returns>
  public static double Atan(double d);

  /// <summary>Returns the angle whose tangent is the quotient of two specified numbers.</summary>
  /// <param name="y">The y coordinate of a point.</param>
  /// <param name="x">The x coordinate of a point.</param>
  /// <returns>An angle, θ, measured in radians, such that tan(θ) = `y` / `x`, where (`x`, `y`) is a point in the Cartesian plane. Observe the following: - For (`x`, `y`) in quadrant 1, 0 &lt; θ &lt; π/2. - For (`x`, `y`) in quadrant 2, π/2 &lt; θ ≤ π. - For (`x`, `y`) in quadrant 3, -π ≤ θ &lt; -π/2. - For (`x`, `y`) in quadrant 4, -π/2 &lt; θ &lt; 0. For points on the boundaries of the quadrants, the return value is the following: - If y is 0 and x is not negative, θ = 0. - If y is 0 and x is negative, θ = π. - If y is positive and x is 0, θ = π/2. - If y is negative and x is 0, θ = -π/2. - If y is 0 and x is 0, θ = 0. If `x` or `y` is `System.Double.NaN`, or if `x` and `y` are either `System.Double.PositiveInfinity` or `System.Double.NegativeInfinity`, the method returns `System.Double.NaN`.</returns>
  public static double Atan2(double y, double x);

  /// <summary>Returns the angle whose hyperbolic tangent is the specified number.</summary>
  /// <param name="d">A number representing a hyperbolic tangent, where `d` must be greater than or equal to -1, but less than or equal to 1.</param>
  /// <returns>An angle, θ, measured in radians, such that -∞ &lt; θ &lt; -1, or 1 &lt; θ &lt; ∞. -or- `System.Double.NaN` if `d` &lt; -1 or `d` &gt; 1 or `d` equals `System.Double.NaN`.</returns>
  public static double Atanh(double d);

  /// <summary>Produces the full product of two 32-bit numbers.</summary>
  /// <param name="a">The first number to multiply.</param>
  /// <param name="b">The second number to multiply.</param>
  /// <returns>The number containing the product of the specified numbers.</returns>
  public static long BigMul(int a, int b);

  /// <summary>Produces the full product of two 64-bit numbers.</summary>
  /// <param name="a">The first number to multiply.</param>
  /// <param name="b">The second number to multiply.</param>
  /// <returns>The full product of the specified numbers.</returns>
  public static Int128 BigMul(long a, long b);

  /// <summary>Produces the full product of two 64-bit numbers.</summary>
  /// <param name="a">The first number to multiply.</param>
  /// <param name="b">The second number to multiply.</param>
  /// <param name="low">When this method returns, contains the low 64-bit of the product of the specified numbers.</param>
  /// <returns>The high 64-bit of the product of the specified numbers.</returns>
  public static long BigMul(long a, long b, out long low);

  /// <summary>Produces the full product of two unsigned 32-bit numbers.</summary>
  /// <param name="a">The first number to multiply.</param>
  /// <param name="b">The second number to multiply.</param>
  /// <returns>The number containing the product of the specified numbers.</returns>
  public static ulong BigMul(uint a, uint b);

  /// <summary>Produces the full product of two unsigned 64-bit numbers.</summary>
  /// <param name="a">The first number to multiply.</param>
  /// <param name="b">The second number to multiply.</param>
  /// <returns>The full product of the specified numbers.</returns>
  public static UInt128 BigMul(ulong a, ulong b);

  /// <summary>Produces the full product of two unsigned 64-bit numbers.</summary>
  /// <param name="a">The first number to multiply.</param>
  /// <param name="b">The second number to multiply.</param>
  /// <param name="low">When this method returns, contains the low 64-bit of the product of the specified numbers.</param>
  /// <returns>The high 64-bit of the product of the specified numbers.</returns>
  public static ulong BigMul(ulong a, ulong b, out ulong low);

  /// <summary>Returns the largest value that compares less than a specified value.</summary>
  /// <param name="x">The value to decrement.</param>
  /// <returns>The largest value that compares less than `x`. -or- `System.Double.NegativeInfinity` if `x` equals `System.Double.NegativeInfinity`. -or- `System.Double.NaN` if `x` equals `System.Double.NaN`.</returns>
  public static double BitDecrement(double x);

  /// <summary>Returns the smallest value that compares greater than a specified value.</summary>
  /// <param name="x">The value to increment.</param>
  /// <returns>The smallest value that compares greater than `x`. -or- `System.Double.PositiveInfinity` if `x` equals `System.Double.PositiveInfinity`. -or- `System.Double.NaN` if `x` equals `System.Double.NaN`.</returns>
  public static double BitIncrement(double x);

  /// <summary>Returns the cube root of a specified number.</summary>
  /// <param name="d">The number whose cube root is to be found.</param>
  /// <returns>The cube root of `d`. -or- `System.Double.NaN` if `d` equals `System.Double.NaN`.</returns>
  public static double Cbrt(double d);

  /// <summary>Returns the smallest integral value that is greater than or equal to the specified decimal number.</summary>
  /// <param name="d">A decimal number.</param>
  /// <returns>The smallest integral value that is greater than or equal to `d`. Note that this method returns a `System.Decimal` instead of an integral type.</returns>
  public static decimal Ceiling(decimal d);

  /// <summary>Returns the smallest integral value that is greater than or equal to the specified double-precision floating-point number.</summary>
  /// <param name="a">A double-precision floating-point number.</param>
  /// <returns>The smallest integral value that is greater than or equal to `a`. If `a` is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, that value is returned. Note that this method returns a `System.Double` instead of an integral type.</returns>
  public static double Ceiling(double a);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static byte Clamp(byte value, byte min, byte max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt;`min`. -or- `max` if `max` &lt; `value`.</returns>
  public static decimal Clamp(decimal value, decimal min, decimal max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`. -or- `System.Double.NaN` if `value` equals `System.Double.NaN`.</returns>
  public static double Clamp(double value, double min, double max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static short Clamp(short value, short min, short max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static int Clamp(int value, int min, int max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static long Clamp(long value, long min, long max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static IntPtr Clamp(IntPtr value, IntPtr min, IntPtr max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static sbyte Clamp(sbyte value, sbyte min, sbyte max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`. -or- `System.Single.NaN` if `value` equals `System.Single.NaN`.</returns>
  public static float Clamp(float value, float min, float max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static ushort Clamp(ushort value, ushort min, ushort max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static uint Clamp(uint value, uint min, uint max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static ulong Clamp(ulong value, ulong min, ulong max);

  /// <summary>Returns `value` clamped to the inclusive range of `min` and `max`.</summary>
  /// <param name="value">The value to be clamped.</param>
  /// <param name="min">The lower bound of the result.</param>
  /// <param name="max">The upper bound of the result.</param>
  /// <exception cref="T:System.ArgumentException">`max` is less than `min`.</exception>
  /// <returns>`value` if `min` ≤ `value` ≤ `max`. -or- `min` if `value` &lt; `min`. -or- `max` if `max` &lt; `value`.</returns>
  public static UIntPtr Clamp(UIntPtr value, UIntPtr min, UIntPtr max);

  /// <summary>Returns a value with the magnitude of `x` and the sign of `y`.</summary>
  /// <param name="x">A number whose magnitude is used in the result.</param>
  /// <param name="y">A number whose sign is the used in the result.</param>
  /// <returns>A value with the magnitude of `x` and the sign of `y`.</returns>
  public static double CopySign(double x, double y);

  /// <summary>Returns the cosine of the specified angle.</summary>
  /// <param name="d">An angle, measured in radians.</param>
  /// <returns>The cosine of `d`. If `d` is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, this method returns `System.Double.NaN`.</returns>
  public static double Cos(double d);

  /// <summary>Returns the hyperbolic cosine of the specified angle.</summary>
  /// <param name="value">An angle, measured in radians.</param>
  /// <returns>The hyperbolic cosine of `value`. If `value` is equal to `System.Double.NegativeInfinity` or `System.Double.PositiveInfinity`, `System.Double.PositiveInfinity` is returned. If `value` is equal to `System.Double.NaN`, `System.Double.NaN` is returned.</returns>
  public static double Cosh(double value);

  /// <summary>Produces the quotient and the remainder of two unsigned 8-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<byte,byte> DivRem(byte left, byte right);

  /// <summary>Produces the quotient and the remainder of two signed 16-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<short,short> DivRem(short left, short right);

  /// <summary>Produces the quotient and the remainder of two signed 32-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<int,int> DivRem(int left, int right);

  /// <summary>Calculates the quotient of two 32-bit signed integers and also returns the remainder in an output parameter.</summary>
  /// <param name="a">The dividend.</param>
  /// <param name="b">The divisor.</param>
  /// <param name="result">When this method returns, contains the remainder.</param>
  /// <exception cref="T:System.DivideByZeroException">`b` is zero.</exception>
  /// <returns>The quotient of the specified numbers.</returns>
  public static int DivRem(int a, int b, out int result);

  /// <summary>Produces the quotient and the remainder of two signed 64-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<long,long> DivRem(long left, long right);

  /// <summary>Calculates the quotient of two 64-bit signed integers and also returns the remainder in an output parameter.</summary>
  /// <param name="a">The dividend.</param>
  /// <param name="b">The divisor.</param>
  /// <param name="result">When this method returns, contains the remainder.</param>
  /// <exception cref="T:System.DivideByZeroException">`b` is zero.</exception>
  /// <returns>The quotient of the specified numbers.</returns>
  public static long DivRem(long a, long b, out long result);

  /// <summary>Produces the quotient and the remainder of two signed native-size numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<IntPtr,IntPtr> DivRem(IntPtr left, IntPtr right);

  /// <summary>Produces the quotient and the remainder of two signed 8-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<sbyte,sbyte> DivRem(sbyte left, sbyte right);

  /// <summary>Produces the quotient and the remainder of two unsigned 16-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<ushort,ushort> DivRem(ushort left, ushort right);

  /// <summary>Produces the quotient and the remainder of two unsigned 32-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<uint,uint> DivRem(uint left, uint right);

  /// <summary>Produces the quotient and the remainder of two unsigned 64-bit numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<ulong,ulong> DivRem(ulong left, ulong right);

  /// <summary>Produces the quotient and the remainder of two unsigned native-size numbers.</summary>
  /// <param name="left">The dividend.</param>
  /// <param name="right">The divisor.</param>
  /// <returns>The quotient and the remainder of the specified numbers.</returns>
  public static ValueTuple<UIntPtr,UIntPtr> DivRem(UIntPtr left, UIntPtr right);

  /// <summary>Returns `e` raised to the specified power.</summary>
  /// <param name="d">A number specifying a power.</param>
  /// <returns>The number `e` raised to the power `d`. If `d` equals `System.Double.NaN` or `System.Double.PositiveInfinity`, that value is returned. If `d` equals `System.Double.NegativeInfinity`, 0 is returned.</returns>
  public static double Exp(double d);

  /// <summary>Returns the largest integral value less than or equal to the specified decimal number.</summary>
  /// <param name="d">A decimal number.</param>
  /// <returns>The largest integral value less than or equal to `d`. Note that the method returns an integral value of type `System.Decimal`.</returns>
  public static decimal Floor(decimal d);

  /// <summary>Returns the largest integral value less than or equal to the specified double-precision floating-point number.</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>The largest integral value less than or equal to `d`. If `d` is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, that value is returned.</returns>
  public static double Floor(double d);

  /// <summary>Returns (x * y) + z, rounded as one ternary operation.</summary>
  /// <param name="x">The number to be multiplied with `y`.</param>
  /// <param name="y">The number to be multiplied with `x`.</param>
  /// <param name="z">The number to be added to the result of `x` multiplied by `y`.</param>
  /// <returns>(x * y) + z, rounded as one ternary operation.</returns>
  public static double FusedMultiplyAdd(double x, double y, double z);

  /// <summary>Returns the remainder resulting from the division of a specified number by another specified number.</summary>
  /// <param name="x">A dividend.</param>
  /// <param name="y">A divisor.</param>
  /// <returns>A number equal to `x` - (`y` Q), where Q is the quotient of `x` / `y` rounded to the nearest integer (if `x` / `y` falls halfway between two integers, the even integer is returned). If `x` - (`y` Q) is zero, the value +0 is returned if `x` is positive, or -0 if `x` is negative. If `y` = 0, `System.Double.NaN` is returned.</returns>
  public static double IEEERemainder(double x, double y);

  /// <summary>Returns the base 2 integer logarithm of a specified number.</summary>
  /// <param name="x">The number whose logarithm is to be found.</param>
  /// <returns>One of the values in the following table. ````x` parameter`` Return value```` Default`` The base 2 integer log of `x`; that is, (int)log2(`x`).```` Zero```System.Int32.MinValue````` Equal to `System.Double.NaN` or `System.Double.PositiveInfinity` or `System.Double.NegativeInfinity````System.Int32.MaxValue````</returns>
  public static int ILogB(double x);

  /// <summary>Returns the natural (base `e`) logarithm of a specified number.</summary>
  /// <param name="d">The number whose logarithm is to be found.</param>
  /// <returns>One of the values in the following table. ````d` parameter`` Return value```` Positive`` The natural logarithm of `d`; that is, ln `d`, or log e `d````` Zero```System.Double.NegativeInfinity````` Negative```System.Double.NaN````` Equal to `System.Double.NaN````System.Double.NaN````` Equal to `System.Double.PositiveInfinity````System.Double.PositiveInfinity````</returns>
  public static double Log(double d);

  /// <summary>Returns the logarithm of a specified number in a specified base.</summary>
  /// <param name="a">The number whose logarithm is to be found.</param>
  /// <param name="newBase">The base of the logarithm.</param>
  /// <returns>One of the values in the following table. (+Infinity denotes `System.Double.PositiveInfinity`, -Infinity denotes `System.Double.NegativeInfinity`, and NaN denotes `System.Double.NaN`.) ````a````newBase``` Return value`````a`&gt; 0`` (0 &lt;`newBase`&lt; 1) -or- (`newBase`&gt; 1)`` lognewBase(a)`````a`&lt; 0`` (any value)`` NaN```` (any value)```newBase`&lt; 0`` NaN`````a` != 1```newBase` = 0`` NaN`````a` != 1```newBase` = +Infinity`` NaN`````a` = NaN`` (any value)`` NaN```` (any value)```newBase` = NaN`` NaN```` (any value)```newBase` = 1`` NaN`````a` = 0`` 0 &lt;`newBase`&lt; 1`` +Infinity`````a` = 0```newBase`&gt; 1`` -Infinity`````a` = +Infinity`` 0 &lt;`newBase`&lt; 1`` -Infinity`````a` = +Infinity```newBase`&gt; 1`` +Infinity`````a` = 1```newBase` = 0`` 0`````a` = 1```newBase` = +Infinity`` 0```</returns>
  public static double Log(double a, double newBase);

  /// <summary>Returns the base 10 logarithm of a specified number.</summary>
  /// <param name="d">A number whose logarithm is to be found.</param>
  /// <returns>One of the values in the following table. ````d` parameter`` Return value```` Positive`` The base 10 log of `d`; that is, log 10`d`.```` Zero```System.Double.NegativeInfinity````` Negative```System.Double.NaN````` Equal to `System.Double.NaN````System.Double.NaN````` Equal to `System.Double.PositiveInfinity````System.Double.PositiveInfinity````</returns>
  public static double Log10(double d);

  /// <summary>Returns the base 2 logarithm of a specified number.</summary>
  /// <param name="x">A number whose logarithm is to be found.</param>
  /// <returns>One of the values in the following table. ````x` parameter`` Return value```` Positive`` The base 2 log of `x`; that is, log 2`x`.```` Zero```System.Double.NegativeInfinity````` Negative```System.Double.NaN````` Equal to `System.Double.NaN````System.Double.NaN````` Equal to `System.Double.PositiveInfinity````System.Double.PositiveInfinity````</returns>
  public static double Log2(double x);

  /// <summary>Returns the larger of two 8-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 8-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 8-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static byte Max(byte val1, byte val2);

  /// <summary>Returns the larger of two decimal numbers.</summary>
  /// <param name="val1">The first of two decimal numbers to compare.</param>
  /// <param name="val2">The second of two decimal numbers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static decimal Max(decimal val1, decimal val2);

  /// <summary>Returns the larger of two double-precision floating-point numbers.</summary>
  /// <param name="val1">The first of two double-precision floating-point numbers to compare.</param>
  /// <param name="val2">The second of two double-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger. If `val1`, `val2`, or both `val1` and `val2` are equal to `System.Double.NaN`, `System.Double.NaN` is returned.</returns>
  public static double Max(double val1, double val2);

  /// <summary>Returns the larger of two 16-bit signed integers.</summary>
  /// <param name="val1">The first of two 16-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 16-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static short Max(short val1, short val2);

  /// <summary>Returns the larger of two 32-bit signed integers.</summary>
  /// <param name="val1">The first of two 32-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 32-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static int Max(int val1, int val2);

  /// <summary>Returns the larger of two 64-bit signed integers.</summary>
  /// <param name="val1">The first of two 64-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 64-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static long Max(long val1, long val2);

  /// <summary>Returns the larger of two native signed integers.</summary>
  /// <param name="val1">The first of two native signed integers to compare.</param>
  /// <param name="val2">The second of two native signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static IntPtr Max(IntPtr val1, IntPtr val2);

  /// <summary>Returns the larger of two 8-bit signed integers.</summary>
  /// <param name="val1">The first of two 8-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 8-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static sbyte Max(sbyte val1, sbyte val2);

  /// <summary>Returns the larger of two single-precision floating-point numbers.</summary>
  /// <param name="val1">The first of two single-precision floating-point numbers to compare.</param>
  /// <param name="val2">The second of two single-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger. If `val1`, or `val2`, or both `val1` and `val2` are equal to `System.Single.NaN`, `System.Single.NaN` is returned.</returns>
  public static float Max(float val1, float val2);

  /// <summary>Returns the larger of two 16-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 16-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 16-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static ushort Max(ushort val1, ushort val2);

  /// <summary>Returns the larger of two 32-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 32-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 32-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static uint Max(uint val1, uint val2);

  /// <summary>Returns the larger of two 64-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 64-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 64-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static ulong Max(ulong val1, ulong val2);

  /// <summary>Returns the larger of two native unsigned integers.</summary>
  /// <param name="val1">The first of two native unsigned integers to compare.</param>
  /// <param name="val2">The second of two native unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is larger.</returns>
  public static UIntPtr Max(UIntPtr val1, UIntPtr val2);

  /// <summary>Returns the larger magnitude of two double-precision floating-point numbers.</summary>
  /// <param name="x">The first of two double-precision floating-point numbers to compare.</param>
  /// <param name="y">The second of two double-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `x` or `y`, whichever has the larger magnitude. If `x`, or `y`, or both `x` and `y` are equal to `System.Double.NaN`, `System.Double.NaN` is returned.</returns>
  public static double MaxMagnitude(double x, double y);

  /// <summary>Returns the smaller of two 8-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 8-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 8-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static byte Min(byte val1, byte val2);

  /// <summary>Returns the smaller of two decimal numbers.</summary>
  /// <param name="val1">The first of two decimal numbers to compare.</param>
  /// <param name="val2">The second of two decimal numbers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static decimal Min(decimal val1, decimal val2);

  /// <summary>Returns the smaller of two double-precision floating-point numbers.</summary>
  /// <param name="val1">The first of two double-precision floating-point numbers to compare.</param>
  /// <param name="val2">The second of two double-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller. If `val1`, `val2`, or both `val1` and `val2` are equal to `System.Double.NaN`, `System.Double.NaN` is returned.</returns>
  public static double Min(double val1, double val2);

  /// <summary>Returns the smaller of two 16-bit signed integers.</summary>
  /// <param name="val1">The first of two 16-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 16-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static short Min(short val1, short val2);

  /// <summary>Returns the smaller of two 32-bit signed integers.</summary>
  /// <param name="val1">The first of two 32-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 32-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static int Min(int val1, int val2);

  /// <summary>Returns the smaller of two 64-bit signed integers.</summary>
  /// <param name="val1">The first of two 64-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 64-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static long Min(long val1, long val2);

  /// <summary>Returns the smaller of two native signed integers.</summary>
  /// <param name="val1">The first of two native signed integers to compare.</param>
  /// <param name="val2">The second of two native signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static IntPtr Min(IntPtr val1, IntPtr val2);

  /// <summary>Returns the smaller of two 8-bit signed integers.</summary>
  /// <param name="val1">The first of two 8-bit signed integers to compare.</param>
  /// <param name="val2">The second of two 8-bit signed integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static sbyte Min(sbyte val1, sbyte val2);

  /// <summary>Returns the smaller of two single-precision floating-point numbers.</summary>
  /// <param name="val1">The first of two single-precision floating-point numbers to compare.</param>
  /// <param name="val2">The second of two single-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller. If `val1`, `val2`, or both `val1` and `val2` are equal to `System.Single.NaN`, `System.Single.NaN` is returned.</returns>
  public static float Min(float val1, float val2);

  /// <summary>Returns the smaller of two 16-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 16-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 16-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static ushort Min(ushort val1, ushort val2);

  /// <summary>Returns the smaller of two 32-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 32-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 32-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static uint Min(uint val1, uint val2);

  /// <summary>Returns the smaller of two 64-bit unsigned integers.</summary>
  /// <param name="val1">The first of two 64-bit unsigned integers to compare.</param>
  /// <param name="val2">The second of two 64-bit unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static ulong Min(ulong val1, ulong val2);

  /// <summary>Returns the smaller of two native unsigned integers.</summary>
  /// <param name="val1">The first of two native unsigned integers to compare.</param>
  /// <param name="val2">The second of two native unsigned integers to compare.</param>
  /// <returns>Parameter `val1` or `val2`, whichever is smaller.</returns>
  public static UIntPtr Min(UIntPtr val1, UIntPtr val2);

  /// <summary>Returns the smaller magnitude of two double-precision floating-point numbers.</summary>
  /// <param name="x">The first of two double-precision floating-point numbers to compare.</param>
  /// <param name="y">The second of two double-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `x` or `y`, whichever has the smaller magnitude. If `x`, or `y`, or both `x` and `y` are equal to `System.Double.NaN`, `System.Double.NaN` is returned.</returns>
  public static double MinMagnitude(double x, double y);

  /// <summary>Returns a specified number raised to the specified power.</summary>
  /// <param name="x">A double-precision floating-point number to be raised to a power.</param>
  /// <param name="y">A double-precision floating-point number that specifies a power.</param>
  /// <returns>The number `x` raised to the power `y`.</returns>
  public static double Pow(double x, double y);

  /// <summary>Returns an estimate of the reciprocal of a specified number.</summary>
  /// <param name="d">The number whose reciprocal is to be estimated.</param>
  /// <returns>An estimate of the reciprocal of `d`.</returns>
  public static double ReciprocalEstimate(double d);

  /// <summary>Returns an estimate of the reciprocal square root of a specified number.</summary>
  /// <param name="d">The number whose reciprocal square root is to be estimated.</param>
  /// <returns>An estimate of the reciprocal square root `d`.</returns>
  public static double ReciprocalSqrtEstimate(double d);

  /// <summary>Rounds a decimal value to the nearest integral value, and rounds midpoint values to the nearest even number.</summary>
  /// <param name="d">A decimal number to be rounded.</param>
  /// <exception cref="T:System.OverflowException">The result is outside the range of a `System.Decimal`.</exception>
  /// <returns>The integer nearest the `d` parameter. If the fractional component of `d` is halfway between two integers, one of which is even and the other odd, the even number is returned. Note that this method returns a `System.Decimal` instead of an integral type.</returns>
  public static decimal Round(decimal d);

  /// <summary>Rounds a decimal value to a specified number of fractional digits, and rounds midpoint values to the nearest even number.</summary>
  /// <param name="d">A decimal number to be rounded.</param>
  /// <param name="decimals">The number of decimal places in the return value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`decimals` is less than 0 or greater than 28.</exception>
  /// <exception cref="T:System.OverflowException">The result is outside the range of a `System.Decimal`.</exception>
  /// <returns>The number nearest to `d` that contains a number of fractional digits equal to `decimals`.</returns>
  public static decimal Round(decimal d, int decimals);

  /// <summary>Rounds a decimal value to a specified number of fractional digits using the specified rounding convention.</summary>
  /// <param name="d">A decimal number to be rounded.</param>
  /// <param name="decimals">The number of decimal places in the return value.</param>
  /// <param name="mode">One of the enumeration values that specifies which rounding strategy to use.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`decimals` is less than 0 or greater than 28.</exception>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid value of `System.MidpointRounding`.</exception>
  /// <exception cref="T:System.OverflowException">The result is outside the range of a `System.Decimal`.</exception>
  /// <returns>The number with `decimals` fractional digits that `d` is rounded to. If `d` has fewer fractional digits than `decimals`, `d` is returned unchanged.</returns>
  public static decimal Round(decimal d, int decimals, MidpointRounding mode);

  /// <summary>Rounds a decimal value an integer using the specified rounding convention.</summary>
  /// <param name="d">A decimal number to be rounded.</param>
  /// <param name="mode">One of the enumeration values that specifies which rounding strategy to use.</param>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid value of `System.MidpointRounding`.</exception>
  /// <exception cref="T:System.OverflowException">The result is outside the range of a `System.Decimal`.</exception>
  /// <returns>The integer that `d` is rounded to. This method returns a `System.Decimal` instead of an integral type.</returns>
  public static decimal Round(decimal d, MidpointRounding mode);

  /// <summary>Rounds a double-precision floating-point value to the nearest integral value, and rounds midpoint values to the nearest even number.</summary>
  /// <param name="a">A double-precision floating-point number to be rounded.</param>
  /// <returns>The integer nearest `a`. If the fractional component of `a` is halfway between two integers, one of which is even and the other odd, then the even number is returned. Note that this method returns a `System.Double` instead of an integral type.</returns>
  public static double Round(double a);

  /// <summary>Rounds a double-precision floating-point value to a specified number of fractional digits, and rounds midpoint values to the nearest even number.</summary>
  /// <param name="value">A double-precision floating-point number to be rounded.</param>
  /// <param name="digits">The number of fractional digits in the return value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`digits` is less than 0 or greater than 15.</exception>
  /// <returns>The number nearest to `value` that contains a number of fractional digits equal to `digits`.</returns>
  public static double Round(double value, int digits);

  /// <summary>Rounds a double-precision floating-point value to a specified number of fractional digits using the specified rounding convention.</summary>
  /// <param name="value">A double-precision floating-point number to be rounded.</param>
  /// <param name="digits">The number of fractional digits in the return value.</param>
  /// <param name="mode">One of the enumeration values that specifies which rounding strategy to use.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`digits` is less than 0 or greater than 15.</exception>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid value of `System.MidpointRounding`.</exception>
  /// <returns>The number that has `digits` fractional digits that `value` is rounded to. If `value` has fewer fractional digits than `digits`, `value` is returned unchanged.</returns>
  public static double Round(double value, int digits, MidpointRounding mode);

  /// <summary>Rounds a double-precision floating-point value to an integer using the specified rounding convention.</summary>
  /// <param name="value">A double-precision floating-point number to be rounded.</param>
  /// <param name="mode">One of the enumeration values that specifies which rounding strategy to use.</param>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid value of `System.MidpointRounding`.</exception>
  /// <returns>The integer that `value` is rounded to. This method returns a `System.Double` instead of an integral type.</returns>
  public static double Round(double value, MidpointRounding mode);

  /// <summary>Returns x * 2^n computed efficiently.</summary>
  /// <param name="x">A double-precision floating-point number that specifies the base value.</param>
  /// <param name="n">A 32-bit integer that specifies the power.</param>
  /// <returns>x * 2^n computed efficiently.</returns>
  public static double ScaleB(double x, int n);

  /// <summary>Returns an integer that indicates the sign of a decimal number.</summary>
  /// <param name="value">A signed decimal number.</param>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(decimal value);

  /// <summary>Returns an integer that indicates the sign of a double-precision floating-point number.</summary>
  /// <param name="value">A signed number.</param>
  /// <exception cref="T:System.ArithmeticException">`value` is equal to `System.Double.NaN`.</exception>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(double value);

  /// <summary>Returns an integer that indicates the sign of a 16-bit signed integer.</summary>
  /// <param name="value">A signed number.</param>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(short value);

  /// <summary>Returns an integer that indicates the sign of a 32-bit signed integer.</summary>
  /// <param name="value">A signed number.</param>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(int value);

  /// <summary>Returns an integer that indicates the sign of a 64-bit signed integer.</summary>
  /// <param name="value">A signed number.</param>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(long value);

  /// <summary>Returns an integer that indicates the sign of a native-sized signed integer.</summary>
  /// <param name="value">A signed number.</param>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(IntPtr value);

  /// <summary>Returns an integer that indicates the sign of an 8-bit signed integer.</summary>
  /// <param name="value">A signed number.</param>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(sbyte value);

  /// <summary>Returns an integer that indicates the sign of a single-precision floating-point number.</summary>
  /// <param name="value">A signed number.</param>
  /// <exception cref="T:System.ArithmeticException">`value` is equal to `System.Single.NaN`.</exception>
  /// <returns>A number that indicates the sign of `value`, as shown in the following table. ``` Return value`` Meaning```` -1```value` is less than zero.```` 0```value` is equal to zero.```` 1```value` is greater than zero.```</returns>
  public static int Sign(float value);

  /// <summary>Returns the sine of the specified angle.</summary>
  /// <param name="a">An angle, measured in radians.</param>
  /// <returns>The sine of `a`. If `a` is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, this method returns `System.Double.NaN`.</returns>
  public static double Sin(double a);

  /// <summary>Returns the sine and cosine of the specified angle.</summary>
  /// <param name="x">An angle, measured in radians.</param>
  /// <returns>The sine and cosine of `x`. If `x` is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, this method returns `System.Double.NaN`.</returns>
  public static ValueTuple<double,double> SinCos(double x);

  /// <summary>Returns the hyperbolic sine of the specified angle.</summary>
  /// <param name="value">An angle, measured in radians.</param>
  /// <returns>The hyperbolic sine of `value`. If `value` is equal to `System.Double.NegativeInfinity`, `System.Double.PositiveInfinity`, or `System.Double.NaN`, this method returns a `System.Double` equal to `value`.</returns>
  public static double Sinh(double value);

  /// <summary>Returns the square root of a specified number.</summary>
  /// <param name="d">The number whose square root is to be found.</param>
  /// <returns>One of the values in the following table. ````d` parameter`` Return value```` Zero or positive`` The positive square root of `d`.```` Negative```System.Double.NaN````` Equals `System.Double.NaN````System.Double.NaN````` Equals `System.Double.PositiveInfinity````System.Double.PositiveInfinity````</returns>
  public static double Sqrt(double d);

  /// <summary>Returns the tangent of the specified angle.</summary>
  /// <param name="a">An angle, measured in radians.</param>
  /// <returns>The tangent of `a`. If `a` is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, this method returns `System.Double.NaN`.</returns>
  public static double Tan(double a);

  /// <summary>Returns the hyperbolic tangent of the specified angle.</summary>
  /// <param name="value">An angle, measured in radians.</param>
  /// <returns>The hyperbolic tangent of `value`. If `value` is equal to `System.Double.NegativeInfinity`, this method returns -1. If value is equal to `System.Double.PositiveInfinity`, this method returns 1. If `value` is equal to `System.Double.NaN`, this method returns `System.Double.NaN`.</returns>
  public static double Tanh(double value);

  /// <summary>Calculates the integral part of a specified decimal number.</summary>
  /// <param name="d">A number to truncate.</param>
  /// <returns>The integral part of `d`; that is, the number that remains after any fractional digits have been discarded.</returns>
  public static decimal Truncate(decimal d);

  /// <summary>Calculates the integral part of a specified double-precision floating-point number.</summary>
  /// <param name="d">A number to truncate.</param>
  /// <returns>The integral part of `d`; that is, the number that remains after any fractional digits have been discarded, or one of the values listed in the following table. ````d``` Return value`````System.Double.NaN````System.Double.NaN``````System.Double.NegativeInfinity````System.Double.NegativeInfinity``````System.Double.PositiveInfinity````System.Double.PositiveInfinity````</returns>
  public static double Truncate(double d);
}
