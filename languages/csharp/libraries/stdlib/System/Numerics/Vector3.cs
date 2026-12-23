using System.Numerics;

/// <summary>Represents a vector with three single-precision floating-point values.</summary>
public struct Vector3 {

  /// <summary>The X component of the vector.</summary>
  public float X;

  /// <summary>The Y component of the vector.</summary>
  public float Y;

  /// <summary>The Z component of the vector.</summary>
  public float Z;

  /// <summary>Gets a vector where all bits are set to `1`.</summary>
  /// <returns>A vector where all bits are set to `1`.</returns>
  public static Vector3 AllBitsSet { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.E` (that is, it returns the vector `Create(float.E)`).</returns>
  public static Vector3 E { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Epsilon` (that is, it returns the vector `Create(float.Epsilon)`).</returns>
  public static Vector3 Epsilon { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NaN` (that is, it returns the vector `Create(float.NaN)`).</returns>
  public static Vector3 NaN { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NegativeInfinity` (that is, it returns the vector `Create(float.NegativeInfinity)`).</returns>
  public static Vector3 NegativeInfinity { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NegativeZero` (that is, it returns the vector `Create(float.NegativeZero)`).</returns>
  public static Vector3 NegativeZero { get; }

  /// <summary>Gets a vector whose 3 elements are equal to one.</summary>
  /// <returns>A vector whose three elements are equal to one (that is, it returns the vector `(1,1,1)`).</returns>
  public static Vector3 One { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Pi` (that is, it returns the vector `Create(float.Pi)`).</returns>
  public static Vector3 Pi { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.PositiveInfinity` (that is, it returns the vector `Create(float.PositiveInfinity)`).</returns>
  public static Vector3 PositiveInfinity { get; }

  /// <summary>Gets a vector whose elements are equal to ``.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Tau` (that is, it returns the vector `Create(float.Tau)`).</returns>
  public static Vector3 Tau { get; }

  /// <summary>Gets the vector (1,0,0).</summary>
  /// <returns>The vector `(1,0,0)`.</returns>
  public static Vector3 UnitX { get; }

  /// <summary>Gets the vector (0,1,0).</summary>
  /// <returns>The vector `(0,1,0)`.</returns>
  public static Vector3 UnitY { get; }

  /// <summary>Gets the vector (0,0,1).</summary>
  /// <returns>The vector `(0,0,1)`.</returns>
  public static Vector3 UnitZ { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The the element at `index`.</returns>
  public float Item { get; set; }

  /// <summary>Gets a vector whose 3 elements are equal to zero.</summary>
  /// <returns>A vector whose three elements are equal to zero (that is, it returns the vector `(0,0,0)`).</returns>
  public static Vector3 Zero { get; }

  /// <summary>Creates a new `System.Numerics.Vector3` object from the specified `System.Numerics.Vector2` object and the specified value.</summary>
  /// <param name="value">The vector with two elements.</param>
  /// <param name="z">The additional value to assign to the `System.Numerics.Vector3.Z` field.</param>
  public Vector3(Vector2 value, float z);

  /// <summary>Creates a new `System.Numerics.Vector3` object whose three elements have the same value.</summary>
  /// <param name="value">The value to assign to all three elements.</param>
  public Vector3(float value);

  /// <summary>Creates a vector whose elements have the specified values.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector3.X` field.</param>
  /// <param name="y">The value to assign to the `System.Numerics.Vector3.Y` field.</param>
  /// <param name="z">The value to assign to the `System.Numerics.Vector3.Z` field.</param>
  public Vector3(float x, float y, float z);

  /// <summary>Constructs a vector from the given `System.ReadOnlySpan`. The span must contain at least 3 elements.</summary>
  /// <param name="values">The span of elements to assign to the vector.</param>
  public Vector3(ReadOnlySpan<float> values);

  /// <summary>Returns a vector whose elements are the absolute values of each of the specified vector's elements.</summary>
  /// <param name="value">A vector.</param>
  /// <returns>The absolute value vector.</returns>
  public static Vector3 Abs(Vector3 value);

  /// <summary>Adds two vectors together.</summary>
  /// <param name="left">The first vector to add.</param>
  /// <param name="right">The second vector to add.</param>
  /// <returns>The summed vector.</returns>
  public static Vector3 Add(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.All(vector, value)` to obtain a `bool` value.</summary>
  public static bool All(Vector3 vector, float value);

  /// <summary>Call `Vector3.AllWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AllWhereAllBitsSet(Vector3 vector);

  /// <summary>Call `Vector3.AndNot(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 AndNot(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.Any(vector, value)` to obtain a `bool` value.</summary>
  public static bool Any(Vector3 vector, float value);

  /// <summary>Call `Vector3.AnyWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AnyWhereAllBitsSet(Vector3 vector);

  /// <summary>Call `Vector3.BitwiseAnd(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 BitwiseAnd(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.BitwiseOr(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 BitwiseOr(Vector3 left, Vector3 right);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value1">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector3 Clamp(Vector3 value1, Vector3 min, Vector3 max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector3 ClampNative(Vector3 value1, Vector3 min, Vector3 max);

  /// <summary>Call `Vector3.ConditionalSelect(condition, left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 ConditionalSelect(Vector3 condition, Vector3 left, Vector3 right);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector3 CopySign(Vector3 value, Vector3 sign);

  /// <summary>Call `Vector3.Count(vector, value)` to obtain a `int` value.</summary>
  public static int Count(Vector3 vector, float value);

  /// <summary>Call `Vector3.CountWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int CountWhereAllBitsSet(Vector3 vector);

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

  /// <summary>Copies the vector to the given `System.Span`. The length of the destination span must be at least 3.</summary>
  /// <param name="destination">The destination span into which the values are copied.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source vector is greater than the number of elements available in the destination span.</exception>
  public void CopyTo(Span<float> destination);

  /// <summary>Call `Vector3.Cos(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 Cos(Vector3 vector);

  /// <summary>Creates a new `System.Numerics.Vector3` object whose three elements have the same value.</summary>
  /// <param name="value">The value to assign to all three elements.</param>
  /// <returns>A new `System.Numerics.Vector3` whose three elements have the same value.</returns>
  public static Vector3 Create(float value);

  /// <summary>Creates a new `System.Numerics.Vector3` object from the specified `System.Numerics.Vector2` object and a Z component.</summary>
  /// <param name="vector">The vector to use for the X and Y components.</param>
  /// <param name="z">The Z component.</param>
  /// <returns>A new `System.Numerics.Vector3` from the specified `System.Numerics.Vector2` object and a Z component.</returns>
  public static Vector3 Create(Vector2 vector, float z);

  /// <summary>Creates a vector whose elements have the specified values.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector3.X` field.</param>
  /// <param name="y">The value to assign to the `System.Numerics.Vector3.Y` field.</param>
  /// <param name="z">The value to assign to the `System.Numerics.Vector3.Z` field.</param>
  /// <returns>A new `System.Numerics.Vector3` whose elements have the specified values.</returns>
  public static Vector3 Create(float x, float y, float z);

  /// <summary>Constructs a vector from the given `System.ReadOnlySpan`. The span must contain at least 3 elements.</summary>
  /// <param name="values">The span of elements to assign to the vector.</param>
  /// <returns>A new `System.Numerics.Vector3` whose elements have the specified values.</returns>
  public static Vector3 Create(ReadOnlySpan<float> values);

  /// <summary>Creates a vector with `System.Numerics.Vector3.X` initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector3.X` field.</param>
  /// <returns>A new `System.Numerics.Vector3` with `System.Numerics.Vector3.X` initialized `x` and the remaining elements initialized to zero.</returns>
  public static Vector3 CreateScalar(float x);

  /// <summary>Creates a vector with `System.Numerics.Vector3.X` initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector3.X` field.</param>
  /// <returns>A new `System.Numerics.Vector3` with `System.Numerics.Vector3.X` initialized `x` and the remaining elements left uninitialized.</returns>
  public static Vector3 CreateScalarUnsafe(float x);

  /// <summary>Attempts to copy the vector to the given `System.Span`. The length of the destination span must be at least 3.</summary>
  /// <param name="destination">The destination span into which the values are copied.</param>
  /// <returns>`true` if the source vector was successfully copied to `destination`. `false` if `destination` is not large enough to hold the source vector.</returns>
  public bool TryCopyTo(Span<float> destination);

  /// <summary>Computes the cross product of two vectors.</summary>
  /// <param name="vector1">The first vector.</param>
  /// <param name="vector2">The second vector.</param>
  /// <returns>The cross product.</returns>
  public static Vector3 Cross(Vector3 vector1, Vector3 vector2);

  /// <summary>Call `Vector3.DegreesToRadians(degrees)` to obtain a `Vector3` value.</summary>
  public static Vector3 DegreesToRadians(Vector3 degrees);

  /// <summary>Computes the Euclidean distance between the two given points.</summary>
  /// <param name="value1">The first point.</param>
  /// <param name="value2">The second point.</param>
  /// <returns>The distance.</returns>
  public static float Distance(Vector3 value1, Vector3 value2);

  /// <summary>Returns the Euclidean distance squared between two specified points.</summary>
  /// <param name="value1">The first point.</param>
  /// <param name="value2">The second point.</param>
  /// <returns>The distance squared.</returns>
  public static float DistanceSquared(Vector3 value1, Vector3 value2);

  /// <summary>Divides the first vector by the second.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The vector resulting from the division.</returns>
  public static Vector3 Divide(Vector3 left, Vector3 right);

  /// <summary>Divides the specified vector by a specified scalar value.</summary>
  /// <param name="left">The vector.</param>
  /// <param name="divisor">The scalar value.</param>
  /// <returns>The vector that results from the division.</returns>
  public static Vector3 Divide(Vector3 left, float divisor);

  /// <summary>Returns the dot product of two vectors.</summary>
  /// <param name="vector1">The first vector.</param>
  /// <param name="vector2">The second vector.</param>
  /// <returns>The dot product.</returns>
  public static float Dot(Vector3 vector1, Vector3 vector2);

  /// <summary>Returns a value that indicates whether this instance and another vector are equal.</summary>
  /// <param name="other">The other vector.</param>
  /// <returns>`true` if the two vectors are equal; otherwise, `false`.</returns>
  public bool Equals(Vector3 other);

  /// <summary>Returns a value that indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Call `Vector3.Equals(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 Equals(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.EqualsAll(left, right)` to obtain a `bool` value.</summary>
  public static bool EqualsAll(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.EqualsAny(left, right)` to obtain a `bool` value.</summary>
  public static bool EqualsAny(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.Exp(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 Exp(Vector3 vector);

  /// <summary>Call `Vector3.FusedMultiplyAdd(left, right, addend)` to obtain a `Vector3` value.</summary>
  public static Vector3 FusedMultiplyAdd(Vector3 left, Vector3 right, Vector3 addend);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Call `Vector3.GreaterThan(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 GreaterThan(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.GreaterThanAll(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanAll(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.GreaterThanAny(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanAny(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.GreaterThanOrEqual(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 GreaterThanOrEqual(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.GreaterThanOrEqualAll(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanOrEqualAll(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.GreaterThanOrEqualAny(left, right)` to obtain a `bool` value.</summary>
  public static bool GreaterThanOrEqualAny(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.Hypot(x, y)` to obtain a `Vector3` value.</summary>
  public static Vector3 Hypot(Vector3 x, Vector3 y);

  /// <summary>Call `Vector3.IndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int IndexOf(Vector3 vector, float value);

  /// <summary>Call `Vector3.IndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int IndexOfWhereAllBitsSet(Vector3 vector);

  /// <summary>Call `Vector3.IsEvenInteger(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsEvenInteger(Vector3 vector);

  /// <summary>Call `Vector3.IsFinite(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsFinite(Vector3 vector);

  /// <summary>Call `Vector3.IsInfinity(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsInfinity(Vector3 vector);

  /// <summary>Call `Vector3.IsInteger(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsInteger(Vector3 vector);

  /// <summary>Call `Vector3.IsNaN(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsNaN(Vector3 vector);

  /// <summary>Call `Vector3.IsNegative(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsNegative(Vector3 vector);

  /// <summary>Call `Vector3.IsNegativeInfinity(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsNegativeInfinity(Vector3 vector);

  /// <summary>Call `Vector3.IsNormal(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsNormal(Vector3 vector);

  /// <summary>Call `Vector3.IsOddInteger(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsOddInteger(Vector3 vector);

  /// <summary>Call `Vector3.IsPositive(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsPositive(Vector3 vector);

  /// <summary>Call `Vector3.IsPositiveInfinity(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsPositiveInfinity(Vector3 vector);

  /// <summary>Call `Vector3.IsSubnormal(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsSubnormal(Vector3 vector);

  /// <summary>Call `Vector3.IsZero(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 IsZero(Vector3 vector);

  /// <summary>Call `Vector3.LastIndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int LastIndexOf(Vector3 vector, float value);

  /// <summary>Call `Vector3.LastIndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int LastIndexOfWhereAllBitsSet(Vector3 vector);

  /// <summary>Returns the length of this vector object.</summary>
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
  public static Vector3 Lerp(Vector3 value1, Vector3 value2, float amount);

  /// <summary>Call `Vector3.Lerp(value1, value2, amount)` to obtain a `Vector3` value.</summary>
  public static Vector3 Lerp(Vector3 value1, Vector3 value2, Vector3 amount);

  /// <summary>Call `Vector3.LessThan(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 LessThan(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.LessThanAll(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanAll(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.LessThanAny(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanAny(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.LessThanOrEqual(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 LessThanOrEqual(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.LessThanOrEqualAll(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanOrEqualAll(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.LessThanOrEqualAny(left, right)` to obtain a `bool` value.</summary>
  public static bool LessThanOrEqualAny(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.Load(source)` to obtain a `Vector3` value.</summary>
  public static Vector3 Load(float* source);

  /// <summary>Call `Vector3.LoadAligned(source)` to obtain a `Vector3` value.</summary>
  public static Vector3 LoadAligned(float* source);

  /// <summary>Call `Vector3.LoadAlignedNonTemporal(source)` to obtain a `Vector3` value.</summary>
  public static Vector3 LoadAlignedNonTemporal(float* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector3 LoadUnsafe(in float source);

  /// <summary>Call `Vector3.LoadUnsafe(source, elementOffset)` to obtain a `Vector3` value.</summary>
  public static Vector3 LoadUnsafe(in float source, UIntPtr elementOffset);

  /// <summary>Call `Vector3.Log(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 Log(Vector3 vector);

  /// <summary>Call `Vector3.Log2(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 Log2(Vector3 vector);

  /// <summary>Returns a vector whose elements are the maximum of each of the pairs of elements in two specified vectors.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The maximized vector.</returns>
  public static Vector3 Max(Vector3 value1, Vector3 value2);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector3 MaxMagnitude(Vector3 value1, Vector3 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector3 MaxMagnitudeNumber(Vector3 value1, Vector3 value2);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector3 MaxNative(Vector3 value1, Vector3 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector3 MaxNumber(Vector3 value1, Vector3 value2);

  /// <summary>Returns a vector whose elements are the minimum of each of the pairs of elements in two specified vectors.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The minimized vector.</returns>
  public static Vector3 Min(Vector3 value1, Vector3 value2);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector3 MinMagnitude(Vector3 value1, Vector3 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector3 MinMagnitudeNumber(Vector3 value1, Vector3 value2);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector3 MinNative(Vector3 value1, Vector3 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector3 MinNumber(Vector3 value1, Vector3 value2);

  /// <summary>Returns a new vector whose values are the product of each pair of elements in two specified vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The element-wise product vector.</returns>
  public static Vector3 Multiply(Vector3 left, Vector3 right);

  /// <summary>Multiplies a vector by a specified scalar.</summary>
  /// <param name="left">The vector to multiply.</param>
  /// <param name="right">The scalar value.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector3 Multiply(Vector3 left, float right);

  /// <summary>Multiplies a scalar value by a specified vector.</summary>
  /// <param name="left">The scaled value.</param>
  /// <param name="right">The vector.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector3 Multiply(float left, Vector3 right);

  /// <summary>Call `Vector3.MultiplyAddEstimate(left, right, addend)` to obtain a `Vector3` value.</summary>
  public static Vector3 MultiplyAddEstimate(Vector3 left, Vector3 right, Vector3 addend);

  /// <summary>Negates a specified vector.</summary>
  /// <param name="value">The vector to negate.</param>
  /// <returns>The negated vector.</returns>
  public static Vector3 Negate(Vector3 value);

  /// <summary>Call `Vector3.None(vector, value)` to obtain a `bool` value.</summary>
  public static bool None(Vector3 vector, float value);

  /// <summary>Call `Vector3.NoneWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool NoneWhereAllBitsSet(Vector3 vector);

  /// <summary>Returns a vector with the same direction as the specified vector, but with a length of one.</summary>
  /// <param name="value">The vector to normalize.</param>
  /// <returns>The normalized vector.</returns>
  public static Vector3 Normalize(Vector3 value);

  /// <summary>Call `Vector3.OnesComplement(value)` to obtain a `Vector3` value.</summary>
  public static Vector3 OnesComplement(Vector3 value);

  /// <summary>Call `Vector3.RadiansToDegrees(radians)` to obtain a `Vector3` value.</summary>
  public static Vector3 RadiansToDegrees(Vector3 radians);

  /// <summary>Returns the reflection of a vector off a surface that has the specified normal.</summary>
  /// <param name="vector">The source vector.</param>
  /// <param name="normal">The normal of the surface being reflected off.</param>
  /// <returns>The reflected vector.</returns>
  public static Vector3 Reflect(Vector3 vector, Vector3 normal);

  /// <summary>Call `Vector3.Round(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 Round(Vector3 vector);

  /// <summary>Call `Vector3.Round(vector, mode)` to obtain a `Vector3` value.</summary>
  public static Vector3 Round(Vector3 vector, MidpointRounding mode);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="xIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector3.X` in the result.</param>
  /// <param name="yIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector3.Y` in the result</param>
  /// <param name="zIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector3.Z` in the result</param>
  /// <returns>A new vector containing the values from `vector` selected by the given indices.</returns>
  public static Vector3 Shuffle(Vector3 vector, byte xIndex, byte yIndex, byte zIndex);

  /// <summary>Call `Vector3.Sin(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 Sin(Vector3 vector);

  /// <summary>Call `Vector3.SinCos(vector)` to obtain a `ValueTuple&lt;Vector3,Vector3&gt;` value.</summary>
  public static ValueTuple<Vector3,Vector3> SinCos(Vector3 vector);

  /// <summary>Returns a vector whose elements are the square root of each of a specified vector's elements.</summary>
  /// <param name="value">A vector.</param>
  /// <returns>The square root vector.</returns>
  public static Vector3 SquareRoot(Vector3 value);

  /// <summary>Subtracts the second vector from the first.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The difference vector.</returns>
  public static Vector3 Subtract(Vector3 left, Vector3 right);

  /// <summary>Call `Vector3.Sum(value)` to obtain a `float` value.</summary>
  public static float Sum(Vector3 value);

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

  /// <summary>Transforms a vector by a specified 4x4 matrix.</summary>
  /// <param name="position">The vector to transform.</param>
  /// <param name="matrix">The transformation matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector3 Transform(Vector3 position, Matrix4x4 matrix);

  /// <summary>Transforms a vector by the specified Quaternion rotation value.</summary>
  /// <param name="value">The vector to rotate.</param>
  /// <param name="rotation">The rotation to apply.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector3 Transform(Vector3 value, Quaternion rotation);

  /// <summary>Transforms a vector normal by the given 4x4 matrix.</summary>
  /// <param name="normal">The source vector.</param>
  /// <param name="matrix">The matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector3 TransformNormal(Vector3 normal, Matrix4x4 matrix);

  /// <summary>Call `Vector3.Truncate(vector)` to obtain a `Vector3` value.</summary>
  public static Vector3 Truncate(Vector3 vector);

  /// <summary>Call `Vector3.Xor(left, right)` to obtain a `Vector3` value.</summary>
  public static Vector3 Xor(Vector3 left, Vector3 right);
}
