using System.Numerics;

/// <summary>Represents a vector with two single-precision floating-point values.</summary>
public struct Vector2 {

  /// <summary>The X component of the vector.</summary>
  public float X;

  /// <summary>The Y component of the vector.</summary>
  public float Y;

  /// <summary>Gets a vector where all bits are set to `1`.</summary>
  /// <returns>A vector where all bits are set to `1`.</returns>
  public static Vector2 AllBitsSet { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.E`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.E` (that is, it returns the vector `Create(float.E)`).</returns>
  public static Vector2 E { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.Epsilon`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Epsilon` (that is, it returns the vector `Create(float.Epsilon)`).</returns>
  public static Vector2 Epsilon { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.NaN`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NaN` (that is, it returns the vector `Create(float.NaN)`).</returns>
  public static Vector2 NaN { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.NegativeInfinity`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NegativeInfinity` (that is, it returns the vector `Create(float.NegativeInfinity)`).</returns>
  public static Vector2 NegativeInfinity { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.NegativeZero`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NegativeZero` (that is, it returns the vector `Create(float.NegativeZero)`).</returns>
  public static Vector2 NegativeZero { get; }

  /// <summary>Gets a vector whose 2 elements are equal to one.</summary>
  /// <returns>A vector whose two elements are equal to one (that is, it returns the vector `(1,1)`).</returns>
  public static Vector2 One { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.Pi`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Pi` (that is, it returns the vector `Create(float.Pi)`).</returns>
  public static Vector2 Pi { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.PositiveInfinity`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.PositiveInfinity` (that is, it returns the vector `Create(float.PositiveInfinity)`).</returns>
  public static Vector2 PositiveInfinity { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.Tau`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Tau` (that is, it returns the vector `Create(float.Tau)`).</returns>
  public static Vector2 Tau { get; }

  /// <summary>Gets the vector (1,0).</summary>
  /// <returns>The vector `(1,0)`.</returns>
  public static Vector2 UnitX { get; }

  /// <summary>Gets the vector (0,1).</summary>
  /// <returns>The vector `(0,1)`.</returns>
  public static Vector2 UnitY { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The the element at `index`.</returns>
  public float Item { get; set; }

  /// <summary>Returns a vector whose 2 elements are equal to zero.</summary>
  /// <returns>A vector whose two elements are equal to zero (that is, it returns the vector `(0,0)`).</returns>
  public static Vector2 Zero { get; }

  /// <summary>Creates a new `System.Numerics.Vector2` object whose two elements have the same value.</summary>
  /// <param name="value">The value to assign to both elements.</param>
  public Vector2(float value);

  /// <summary>Creates a vector whose elements have the specified values.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector2.X` field.</param>
  /// <param name="y">The value to assign to the `System.Numerics.Vector2.Y` field.</param>
  public Vector2(float x, float y);

  /// <summary>Constructs a vector from the given `System.ReadOnlySpan`. The span must contain at least two elements.</summary>
  /// <param name="values">The span of elements to assign to the vector.</param>
  public Vector2(ReadOnlySpan<float> values);

  /// <summary>Returns a vector whose elements are the absolute values of each of the specified vector's elements.</summary>
  /// <param name="value">A vector.</param>
  /// <returns>The absolute value vector.</returns>
  public static Vector2 Abs(Vector2 value);

  /// <summary>Adds two vectors together.</summary>
  /// <param name="left">The first vector to add.</param>
  /// <param name="right">The second vector to add.</param>
  /// <returns>The summed vector.</returns>
  public static Vector2 Add(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.All(vector, value)` to obtain a `bool` value.</summary>
  public static bool All(Vector2 vector, float value);

  /// <summary>Call `Vector2.AllWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AllWhereAllBitsSet(Vector2 vector);

  /// <summary>Call `Vector2.AndNot(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 AndNot(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.Any(vector, value)` to obtain a `bool` value.</summary>
  public static bool Any(Vector2 vector, float value);

  /// <summary>Call `Vector2.AnyWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AnyWhereAllBitsSet(Vector2 vector);

  /// <summary>Call `Vector2.BitwiseAnd(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 BitwiseAnd(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.BitwiseOr(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 BitwiseOr(Vector2 left, Vector2 right);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value1">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector2 Clamp(Vector2 value1, Vector2 min, Vector2 max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector2 ClampNative(Vector2 value1, Vector2 min, Vector2 max);

  /// <summary>Call `Vector2.ConditionalSelect(condition, left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 ConditionalSelect(Vector2 condition, Vector2 left, Vector2 right);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector2 CopySign(Vector2 value, Vector2 sign);

  /// <summary>Call `Vector2.Count(vector, value)` to obtain a `int` value.</summary>
  public static int Count(Vector2 vector, float value);

  /// <summary>Call `Vector2.CountWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int CountWhereAllBitsSet(Vector2 vector);

  /// <summary>Copies the elements of the vector to a specified array.</summary>
  /// <param name="array">The destination array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the current instance is greater than in the array.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.NullReferenceException">`array` is `null`.</exception>
  public void CopyTo(float[] array);

  /// <summary>Copies the elements of the vector to a specified array starting at a specified index position.</summary>
  /// <param name="array">The destination array.</param>
  /// <param name="index">The index at which to copy the first element of the vector.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the current instance is greater than in the array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than or equal to the array length.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.NullReferenceException">`array` is `null`.</exception>
  public void CopyTo(float[] array, int index);

  /// <summary>Copies the vector to the given `System.Span`.The length of the destination span must be at least 2.</summary>
  /// <param name="destination">The destination span into which the values are copied.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source vector is greater than the number of elements available in destination span.</exception>
  public void CopyTo(Span<float> destination);

  /// <summary>Call `Vector2.Cos(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 Cos(Vector2 vector);

  /// <summary>Creates a new `System.Numerics.Vector2` object whose two elements have the same value.</summary>
  /// <param name="value">The value to assign to all two elements.</param>
  /// <returns>A new `System.Numerics.Vector2` whose two elements have the same value.</returns>
  public static Vector2 Create(float value);

  /// <summary>Creates a vector whose elements have the specified values.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector2.X` field.</param>
  /// <param name="y">The value to assign to the `System.Numerics.Vector2.Y` field.</param>
  /// <returns>A new `System.Numerics.Vector2` whose elements have the specified values.</returns>
  public static Vector2 Create(float x, float y);

  /// <summary>Constructs a vector from the given `System.ReadOnlySpan`. The span must contain at least 2 elements.</summary>
  /// <param name="values">The span of elements to assign to the vector.</param>
  /// <returns>A new `System.Numerics.Vector2` whose elements have the specified values.</returns>
  public static Vector2 Create(ReadOnlySpan<float> values);

  /// <summary>Creates a vector with `System.Numerics.Vector2.X` initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector2.X` field.</param>
  /// <returns>A new `System.Numerics.Vector2` with `System.Numerics.Vector2.X` initialized `x` and the remaining elements initialized to zero.</returns>
  public static Vector2 CreateScalar(float x);

  /// <summary>Creates a vector with `System.Numerics.Vector2.X` initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector2.X` field.</param>
  /// <returns>A new `System.Numerics.Vector2` with `System.Numerics.Vector2.X` initialized `x` and the remaining elements left uninitialized.</returns>
  public static Vector2 CreateScalarUnsafe(float x);

  /// <summary>Attempts to copy the vector to the given `System.Span`. The length of the destination span must be at least 2.</summary>
  /// <param name="destination">The destination span into which the values are copied.</param>
  /// <returns>`true` if the source vector was successfully copied to `destination`. `false` if `destination` is not large enough to hold the source vector.</returns>
  public bool TryCopyTo(Span<float> destination);

  /// <summary>Call `Vector2.DegreesToRadians(degrees)` to obtain a `Vector2` value.</summary>
  public static Vector2 DegreesToRadians(Vector2 degrees);

  /// <summary>Computes the Euclidean distance between the two given points.</summary>
  /// <param name="value1">The first point.</param>
  /// <param name="value2">The second point.</param>
  /// <returns>The distance.</returns>
  public static float Distance(Vector2 value1, Vector2 value2);

  /// <summary>Returns the Euclidean distance squared between two specified points.</summary>
  /// <param name="value1">The first point.</param>
  /// <param name="value2">The second point.</param>
  /// <returns>The distance squared.</returns>
  public static float DistanceSquared(Vector2 value1, Vector2 value2);

  /// <summary>Divides the first vector by the second.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The vector resulting from the division.</returns>
  public static Vector2 Divide(Vector2 left, Vector2 right);

  /// <summary>Divides the specified vector by a specified scalar value.</summary>
  /// <param name="left">The vector.</param>
  /// <param name="divisor">The scalar value.</param>
  /// <returns>The vector that results from the division.</returns>
  public static Vector2 Divide(Vector2 left, float divisor);

  /// <summary>Returns the dot product of two vectors.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The dot product.</returns>
  public static float Dot(Vector2 value1, Vector2 value2);

  /// <summary>Returns the z-value of the cross product of two vectors. Since the Vector2 is in the x-y plane, a 3D cross product only produces the z-value.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The value of the z-coordinate from the cross product.</returns>
  public static float Cross(Vector2 value1, Vector2 value2);

  /// <summary>Returns a value that indicates whether this instance and another vector are equal.</summary>
  /// <param name="other">The other vector.</param>
  /// <returns>`true` if the two vectors are equal; otherwise, `false`.</returns>
  public bool Equals(Vector2 other);

  /// <summary>Returns a value that indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Call `Vector2.Equals(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 Equals(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.EqualsAll(left, right)` to obtain a `bool` value.</summary>
  public static bool EqualsAll(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.EqualsAny(left, right)` to obtain a `bool` value.</summary>
  public static bool EqualsAny(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.Exp(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 Exp(Vector2 vector);

  /// <summary>Call `Vector2.FusedMultiplyAdd(left, right, addend)` to obtain a `Vector2` value.</summary>
  public static Vector2 FusedMultiplyAdd(Vector2 left, Vector2 right, Vector2 addend);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Call `Vector2.GreaterThan(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 GreaterThan(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.GreaterThanAll(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanAll(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.GreaterThanAny(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanAny(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.GreaterThanOrEqual(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 GreaterThanOrEqual(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.GreaterThanOrEqualAll(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanOrEqualAll(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.GreaterThanOrEqualAny(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanOrEqualAny(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.Hypot(x, y)` to obtain a `Vector2` value.</summary>
  public static Vector2 Hypot(Vector2 x, Vector2 y);

  /// <summary>Call `Vector2.IndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int IndexOf(Vector2 vector, float value);

  /// <summary>Call `Vector2.IndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int IndexOfWhereAllBitsSet(Vector2 vector);

  /// <summary>Call `Vector2.IsEvenInteger(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsEvenInteger(Vector2 vector);

  /// <summary>Call `Vector2.IsFinite(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsFinite(Vector2 vector);

  /// <summary>Call `Vector2.IsInfinity(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsInfinity(Vector2 vector);

  /// <summary>Call `Vector2.IsInteger(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsInteger(Vector2 vector);

  /// <summary>Call `Vector2.IsNaN(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsNaN(Vector2 vector);

  /// <summary>Call `Vector2.IsNegative(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsNegative(Vector2 vector);

  /// <summary>Call `Vector2.IsNegativeInfinity(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsNegativeInfinity(Vector2 vector);

  /// <summary>Call `Vector2.IsNormal(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsNormal(Vector2 vector);

  /// <summary>Call `Vector2.IsOddInteger(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsOddInteger(Vector2 vector);

  /// <summary>Call `Vector2.IsPositive(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsPositive(Vector2 vector);

  /// <summary>Call `Vector2.IsPositiveInfinity(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsPositiveInfinity(Vector2 vector);

  /// <summary>Call `Vector2.IsSubnormal(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsSubnormal(Vector2 vector);

  /// <summary>Call `Vector2.IsZero(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 IsZero(Vector2 vector);

  /// <summary>Call `Vector2.LastIndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int LastIndexOf(Vector2 vector, float value);

  /// <summary>Call `Vector2.LastIndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int LastIndexOfWhereAllBitsSet(Vector2 vector);

  /// <summary>Returns the length of the vector.</summary>
  /// <returns>The vector's length.</returns>
  public float Length();

  /// <summary>Returns the length of the vector squared.</summary>
  /// <returns>The vector's length squared.</returns>
  public float LengthSquared();

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `value2`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector2 Lerp(Vector2 value1, Vector2 value2, float amount);

  /// <summary>Call `Vector2.Lerp(value1, value2, amount)` to obtain a `Vector2` value.</summary>
  public static Vector2 Lerp(Vector2 value1, Vector2 value2, Vector2 amount);

  /// <summary>Call `Vector2.LessThan(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 LessThan(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.LessThanAll(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanAll(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.LessThanAny(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanAny(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.LessThanOrEqual(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 LessThanOrEqual(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.LessThanOrEqualAll(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanOrEqualAll(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.LessThanOrEqualAny(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanOrEqualAny(Vector2 left, Vector2 right);

  /// <summary>Call `Vector2.Load(source)` to obtain a `Vector2` value.</summary>
  public static Vector2 Load(float* source);

  /// <summary>Call `Vector2.LoadAligned(source)` to obtain a `Vector2` value.</summary>
  public static Vector2 LoadAligned(float* source);

  /// <summary>Call `Vector2.LoadAlignedNonTemporal(source)` to obtain a `Vector2` value.</summary>
  public static Vector2 LoadAlignedNonTemporal(float* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector2 LoadUnsafe(in float source);

  /// <summary>Call `Vector2.LoadUnsafe(source, elementOffset)` to obtain a `Vector2` value.</summary>
  public static Vector2 LoadUnsafe(in float source, UIntPtr elementOffset);

  /// <summary>Call `Vector2.Log(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 Log(Vector2 vector);

  /// <summary>Call `Vector2.Log2(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 Log2(Vector2 vector);

  /// <summary>Returns a vector whose elements are the maximum of each of the pairs of elements in two specified vectors.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The maximized vector.</returns>
  public static Vector2 Max(Vector2 value1, Vector2 value2);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector2 MaxMagnitude(Vector2 value1, Vector2 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector2 MaxMagnitudeNumber(Vector2 value1, Vector2 value2);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector2 MaxNative(Vector2 value1, Vector2 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector2 MaxNumber(Vector2 value1, Vector2 value2);

  /// <summary>Returns a vector whose elements are the minimum of each of the pairs of elements in two specified vectors.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The minimized vector.</returns>
  public static Vector2 Min(Vector2 value1, Vector2 value2);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector2 MinMagnitude(Vector2 value1, Vector2 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector2 MinMagnitudeNumber(Vector2 value1, Vector2 value2);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector2 MinNative(Vector2 value1, Vector2 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector2 MinNumber(Vector2 value1, Vector2 value2);

  /// <summary>Returns a new vector whose values are the product of each pair of elements in two specified vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The element-wise product vector.</returns>
  public static Vector2 Multiply(Vector2 left, Vector2 right);

  /// <summary>Multiplies a vector by a specified scalar.</summary>
  /// <param name="left">The vector to multiply.</param>
  /// <param name="right">The scalar value.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector2 Multiply(Vector2 left, float right);

  /// <summary>Multiplies a scalar value by a specified vector.</summary>
  /// <param name="left">The scaled value.</param>
  /// <param name="right">The vector.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector2 Multiply(float left, Vector2 right);

  /// <summary>Call `Vector2.MultiplyAddEstimate(left, right, addend)` to obtain a `Vector2` value.</summary>
  public static Vector2 MultiplyAddEstimate(Vector2 left, Vector2 right, Vector2 addend);

  /// <summary>Negates a specified vector.</summary>
  /// <param name="value">The vector to negate.</param>
  /// <returns>The negated vector.</returns>
  public static Vector2 Negate(Vector2 value);

  /// <summary>Call `Vector2.None(vector, value)` to obtain a `bool` value.</summary>
  public static bool None(Vector2 vector, float value);

  /// <summary>Call `Vector2.NoneWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool NoneWhereAllBitsSet(Vector2 vector);

  /// <summary>Returns a vector with the same direction as the specified vector, but with a length of one.</summary>
  /// <param name="value">The vector to normalize.</param>
  /// <returns>The normalized vector.</returns>
  public static Vector2 Normalize(Vector2 value);

  /// <summary>Call `Vector2.OnesComplement(value)` to obtain a `Vector2` value.</summary>
  public static Vector2 OnesComplement(Vector2 value);

  /// <summary>Call `Vector2.RadiansToDegrees(radians)` to obtain a `Vector2` value.</summary>
  public static Vector2 RadiansToDegrees(Vector2 radians);

  /// <summary>Call `Vector2.Round(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 Round(Vector2 vector);

  /// <summary>Call `Vector2.Round(vector, mode)` to obtain a `Vector2` value.</summary>
  public static Vector2 Round(Vector2 vector, MidpointRounding mode);

  /// <summary>Returns the reflection of a vector off a surface that has the specified normal.</summary>
  /// <param name="vector">The source vector.</param>
  /// <param name="normal">The normal of the surface being reflected off.</param>
  /// <returns>The reflected vector.</returns>
  public static Vector2 Reflect(Vector2 vector, Vector2 normal);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="xIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector2.X` in the result.</param>
  /// <param name="yIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector2.Y` in the result</param>
  /// <returns>A new vector containing the values from `vector` selected by the given indices.</returns>
  public static Vector2 Shuffle(Vector2 vector, byte xIndex, byte yIndex);

  /// <summary>Call `Vector2.Sin(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 Sin(Vector2 vector);

  /// <summary>Call `Vector2.SinCos(vector)` to obtain a `ValueTuple&lt;Vector2,Vector2&gt;` value.</summary>
  public static ValueTuple<Vector2,Vector2> SinCos(Vector2 vector);

  /// <summary>Returns a vector whose elements are the square root of each of a specified vector's elements.</summary>
  /// <param name="value">A vector.</param>
  /// <returns>The square root vector.</returns>
  public static Vector2 SquareRoot(Vector2 value);

  /// <summary>Call `Vector2.Sum(value)` to obtain a `float` value.</summary>
  public static float Sum(Vector2 value);

  /// <summary>Subtracts the second vector from the first.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The difference vector.</returns>
  public static Vector2 Subtract(Vector2 left, Vector2 right);

  /// <summary>Returns the string representation of the current instance using default formatting.</summary>
  /// <returns>The string representation of the current instance.</returns>
  public string ToString();

  /// <summary>Returns the string representation of the current instance using the specified format string to format individual elements.</summary>
  /// <param name="format">A standard or custom numeric format string that defines the format of individual elements.</param>
  /// <returns>The string representation of the current instance.</returns>
  public string ToString(string format);

  /// <summary>Returns the string representation of the current instance using the specified format string to format individual elements and the specified format provider to define culture-specific formatting.</summary>
  /// <param name="format">A standard or custom numeric format string that defines the format of individual elements.</param>
  /// <param name="formatProvider">A format provider that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the current instance.</returns>
  public string ToString(string format, IFormatProvider formatProvider);

  /// <summary>Transforms a vector by a specified 3x2 matrix.</summary>
  /// <param name="position">The vector to transform.</param>
  /// <param name="matrix">The transformation matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector2 Transform(Vector2 position, Matrix3x2 matrix);

  /// <summary>Transforms a vector by a specified 4x4 matrix.</summary>
  /// <param name="position">The vector to transform.</param>
  /// <param name="matrix">The transformation matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector2 Transform(Vector2 position, Matrix4x4 matrix);

  /// <summary>Transforms a vector by the specified Quaternion rotation value.</summary>
  /// <param name="value">The vector to rotate.</param>
  /// <param name="rotation">The rotation to apply.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector2 Transform(Vector2 value, Quaternion rotation);

  /// <summary>Transforms a vector normal by the given 3x2 matrix.</summary>
  /// <param name="normal">The source vector.</param>
  /// <param name="matrix">The matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector2 TransformNormal(Vector2 normal, Matrix3x2 matrix);

  /// <summary>Transforms a vector normal by the given 4x4 matrix.</summary>
  /// <param name="normal">The source vector.</param>
  /// <param name="matrix">The matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector2 TransformNormal(Vector2 normal, Matrix4x4 matrix);

  /// <summary>Call `Vector2.Truncate(vector)` to obtain a `Vector2` value.</summary>
  public static Vector2 Truncate(Vector2 vector);

  /// <summary>Call `Vector2.Xor(left, right)` to obtain a `Vector2` value.</summary>
  public static Vector2 Xor(Vector2 left, Vector2 right);
}
