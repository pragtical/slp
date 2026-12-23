using System.Numerics;

/// <summary>Represents a vector with four single-precision floating-point values.</summary>
public struct Vector4 {

  /// <summary>The X component of the vector.</summary>
  public float X;

  /// <summary>The Y component of the vector.</summary>
  public float Y;

  /// <summary>The Z component of the vector.</summary>
  public float Z;

  /// <summary>The W component of the vector.</summary>
  public float W;

  /// <summary>Gets a vector where all bits are set to `1`.</summary>
  /// <returns>A vector where all bits are set to `1`.</returns>
  public static Vector4 AllBitsSet { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.E`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.E` (that is, it returns the vector `Create(float.E)`).</returns>
  public static Vector4 E { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.Epsilon`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Epsilon` (that is, it returns the vector `Create(float.Epsilon)`).</returns>
  public static Vector4 Epsilon { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.NaN`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NaN` (that is, it returns the vector `Create(float.NaN)`).</returns>
  public static Vector4 NaN { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.NegativeInfinity`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NegativeInfinity` (that is, it returns the vector `Create(float.NegativeInfinity)`).</returns>
  public static Vector4 NegativeInfinity { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.NegativeZero`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.NegativeZero` (that is, it returns the vector `Create(float.NegativeZero)`).</returns>
  public static Vector4 NegativeZero { get; }

  /// <summary>Gets a vector whose 4 elements are equal to one.</summary>
  /// <returns>Returns `System.Numerics.Vector4`.</returns>
  public static Vector4 One { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.Pi`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Pi` (that is, it returns the vector `Create(float.Pi)`).</returns>
  public static Vector4 Pi { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.PositiveInfinity`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.PositiveInfinity` (that is, it returns the vector `Create(float.PositiveInfinity)`).</returns>
  public static Vector4 PositiveInfinity { get; }

  /// <summary>Gets a vector whose elements are equal to `System.Single.Tau`.</summary>
  /// <returns>A vector whose elements are equal to `System.Single.Tau` (that is, it returns the vector `Create(float.Tau)`).</returns>
  public static Vector4 Tau { get; }

  /// <summary>Gets the vector (0,0,0,1).</summary>
  /// <returns>The vector `(0,0,0,1)`.</returns>
  public static Vector4 UnitW { get; }

  /// <summary>Gets the vector (1,0,0,0).</summary>
  /// <returns>The vector `(1,0,0,0)`.</returns>
  public static Vector4 UnitX { get; }

  /// <summary>Gets the vector (0,1,0,0).</summary>
  /// <returns>The vector `(0,1,0,0)`.</returns>
  public static Vector4 UnitY { get; }

  /// <summary>Gets the vector (0,0,1,0).</summary>
  /// <returns>The vector `(0,0,1,0)`.</returns>
  public static Vector4 UnitZ { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The the element at `index`.</returns>
  public float Item { get; set; }

  /// <summary>Gets a vector whose 4 elements are equal to zero.</summary>
  /// <returns>A vector whose four elements are equal to zero (that is, it returns the vector `(0,0,0,0)`).</returns>
  public static Vector4 Zero { get; }

  /// <summary>Creates a new `System.Numerics.Vector4` object from the specified `System.Numerics.Vector2` object and a Z and a W component.</summary>
  /// <param name="value">The vector to use for the X and Y components.</param>
  /// <param name="z">The Z component.</param>
  /// <param name="w">The W component.</param>
  public Vector4(Vector2 value, float z, float w);

  /// <summary>Constructs a new `System.Numerics.Vector4` object from the specified `System.Numerics.Vector3` object and a W component.</summary>
  /// <param name="value">The vector to use for the X, Y, and Z components.</param>
  /// <param name="w">The W component.</param>
  public Vector4(Vector3 value, float w);

  /// <summary>Creates a new `System.Numerics.Vector4` object whose four elements have the same value.</summary>
  /// <param name="value">The value to assign to all four elements.</param>
  public Vector4(float value);

  /// <summary>Creates a vector whose elements have the specified values.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector4.X` field.</param>
  /// <param name="y">The value to assign to the `System.Numerics.Vector4.Y` field.</param>
  /// <param name="z">The value to assign to the `System.Numerics.Vector4.Z` field.</param>
  /// <param name="w">The value to assign to the `System.Numerics.Vector4.W` field.</param>
  public Vector4(float x, float y, float z, float w);

  /// <summary>Constructs a vector from the given `System.ReadOnlySpan`. The span must contain at least 4 elements.</summary>
  /// <param name="values">The span of elements to assign to the vector.</param>
  public Vector4(ReadOnlySpan<float> values);

  /// <summary>Returns a vector whose elements are the absolute values of each of the specified vector's elements.</summary>
  /// <param name="value">A vector.</param>
  /// <returns>The absolute value vector.</returns>
  public static Vector4 Abs(Vector4 value);

  /// <summary>Adds two vectors together.</summary>
  /// <param name="left">The first vector to add.</param>
  /// <param name="right">The second vector to add.</param>
  /// <returns>The summed vector.</returns>
  public static Vector4 Add(Vector4 left, Vector4 right);

  /// <summary>Call `Vector4.All(vector, value)` to obtain a `bool` value.</summary>
  public static bool All(Vector4 vector, float value);

  /// <summary>Call `Vector4.AllWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AllWhereAllBitsSet(Vector4 vector);

  /// <summary>Computes the bitwise-and of a given vector and the ones complement of another vector.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to that is ones-complemented before being bitwise-and with `left`.</param>
  /// <returns>The bitwise-and of `left` and the ones-complement of `right`.</returns>
  public static Vector4 AndNot(Vector4 left, Vector4 right);

  /// <summary>Call `Vector4.Any(vector, value)` to obtain a `bool` value.</summary>
  public static bool Any(Vector4 vector, float value);

  /// <summary>Call `Vector4.AnyWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AnyWhereAllBitsSet(Vector4 vector);

  /// <summary>Computes the bitwise-and of two vectors.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to bitwise-and with `left`.</param>
  /// <returns>The bitwise-and of `left` and `right`.</returns>
  public static Vector4 BitwiseAnd(Vector4 left, Vector4 right);

  /// <summary>Computes the bitwise-or of two vectors.</summary>
  /// <param name="left">The vector to bitwise-or with `right`.</param>
  /// <param name="right">The vector to bitwise-or with `left`.</param>
  /// <returns>The bitwise-or of `left` and `right`.</returns>
  public static Vector4 BitwiseOr(Vector4 left, Vector4 right);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value1">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector4 Clamp(Vector4 value1, Vector4 min, Vector4 max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector4 ClampNative(Vector4 value1, Vector4 min, Vector4 max);

  /// <summary>Conditionally selects a value from two vectors on a bitwise basis.</summary>
  /// <param name="condition">The mask that is used to select a value from `left` or `right`.</param>
  /// <param name="left">The vector that is selected when the corresponding bit in `condition` is one.</param>
  /// <param name="right">The vector that is selected when the corresponding bit in `condition` is zero.</param>
  /// <returns>A vector whose bits come from `left` or `right` based on the value of `condition`.</returns>
  public static Vector4 ConditionalSelect(Vector4 condition, Vector4 left, Vector4 right);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector4 CopySign(Vector4 value, Vector4 sign);

  /// <summary>Call `Vector4.Count(vector, value)` to obtain a `int` value.</summary>
  public static int Count(Vector4 vector, float value);

  /// <summary>Call `Vector4.CountWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int CountWhereAllBitsSet(Vector4 vector);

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

  /// <summary>Copies the vector to the given `System.Span`. The length of the destination span must be at least 4.</summary>
  /// <param name="destination">The destination span which the values are copied into.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source vector is greater than the number of elements available in the destination span.</exception>
  public void CopyTo(Span<float> destination);

  /// <summary>Call `Vector4.Cos(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 Cos(Vector4 vector);

  /// <summary>Creates a new `System.Numerics.Vector4` object whose four elements have the same value.</summary>
  /// <param name="value">The value to assign to all four elements.</param>
  /// <returns>A new `System.Numerics.Vector4` whose four elements have the same value.</returns>
  public static Vector4 Create(float value);

  /// <summary>Creates a new `System.Numerics.Vector4` object from the specified `System.Numerics.Vector2` object and a Z and a W component.</summary>
  /// <param name="vector">The vector to use for the X and Y components.</param>
  /// <param name="z">The Z component.</param>
  /// <param name="w">The W component.</param>
  /// <returns>A new `System.Numerics.Vector4` from the specified `System.Numerics.Vector2` object and a Z and a W component.</returns>
  public static Vector4 Create(Vector2 vector, float z, float w);

  /// <summary>Constructs a new `System.Numerics.Vector4` object from the specified `System.Numerics.Vector3` object and a W component.</summary>
  /// <param name="vector">The vector to use for the X, Y, and Z components.</param>
  /// <param name="w">The W component.</param>
  /// <returns>A new `System.Numerics.Vector4` from the specified `System.Numerics.Vector3` object and a W component.</returns>
  public static Vector4 Create(Vector3 vector, float w);

  /// <summary>Creates a vector whose elements have the specified values.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector4.X` field.</param>
  /// <param name="y">The value to assign to the `System.Numerics.Vector4.Y` field.</param>
  /// <param name="z">The value to assign to the `System.Numerics.Vector4.Z` field.</param>
  /// <param name="w">The value to assign to the `System.Numerics.Vector4.W` field.</param>
  /// <returns>A new `System.Numerics.Vector4` whose elements have the specified values.</returns>
  public static Vector4 Create(float x, float y, float z, float w);

  /// <summary>Constructs a vector from the given `System.ReadOnlySpan`. The span must contain at least 4 elements.</summary>
  /// <param name="values">The span of elements to assign to the vector.</param>
  /// <returns>A new `System.Numerics.Vector4` whose elements have the specified values.</returns>
  public static Vector4 Create(ReadOnlySpan<float> values);

  /// <summary>Creates a vector with `System.Numerics.Vector4.X` initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector4.X` field.</param>
  /// <returns>A `System.Numerics.Vector4` with `System.Numerics.Vector4.X` initialized `x` and the remaining elements initialized to zero.</returns>
  public static Vector4 CreateScalar(float x);

  /// <summary>Creates a vector with `System.Numerics.Vector4.X` initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="x">The value to assign to the `System.Numerics.Vector4.X` field.</param>
  /// <returns>A `System.Numerics.Vector4` with `System.Numerics.Vector4.X` initialized `x` and the remaining elements left uninitialized.</returns>
  public static Vector4 CreateScalarUnsafe(float x);

  /// <summary>Attempts to copy the vector to the given `System.Span`. The length of the destination span must be at least 4.</summary>
  /// <param name="destination">The destination span which the values are copied into.</param>
  /// <returns>`true` if the source vector was successfully copied to `destination`. `false` if `destination` is not large enough to hold the source vector.</returns>
  public bool TryCopyTo(Span<float> destination);

  /// <summary>Call `Vector4.DegreesToRadians(degrees)` to obtain a `Vector4` value.</summary>
  public static Vector4 DegreesToRadians(Vector4 degrees);

  /// <summary>Computes the Euclidean distance between the two given points.</summary>
  /// <param name="value1">The first point.</param>
  /// <param name="value2">The second point.</param>
  /// <returns>The distance.</returns>
  public static float Distance(Vector4 value1, Vector4 value2);

  /// <summary>Returns the Euclidean distance squared between two specified points.</summary>
  /// <param name="value1">The first point.</param>
  /// <param name="value2">The second point.</param>
  /// <returns>The distance squared.</returns>
  public static float DistanceSquared(Vector4 value1, Vector4 value2);

  /// <summary>Divides the first vector by the second.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The vector resulting from the division.</returns>
  public static Vector4 Divide(Vector4 left, Vector4 right);

  /// <summary>Divides the specified vector by a specified scalar value.</summary>
  /// <param name="left">The vector.</param>
  /// <param name="divisor">The scalar value.</param>
  /// <returns>The vector that results from the division.</returns>
  public static Vector4 Divide(Vector4 left, float divisor);

  /// <summary>Returns the dot product of two vectors.</summary>
  /// <param name="vector1">The first vector.</param>
  /// <param name="vector2">The second vector.</param>
  /// <returns>The dot product.</returns>
  public static float Dot(Vector4 vector1, Vector4 vector2);

  /// <summary>Computes the cross product of two vectors. For homogeneous coordinates, the product of the weights is the new weight for the resulting product.</summary>
  /// <param name="vector1">The first vector.</param>
  /// <param name="vector2">The second vector.</param>
  /// <returns>The cross product.</returns>
  public static Vector4 Cross(Vector4 vector1, Vector4 vector2);

  /// <summary>Returns a value that indicates whether this instance and another vector are equal.</summary>
  /// <param name="other">The other vector.</param>
  /// <returns>`true` if the two vectors are equal; otherwise, `false`.</returns>
  public bool Equals(Vector4 other);

  /// <summary>Returns a value that indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares two vectors to determine if they are equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `left` and `right` were equal.</returns>
  public static Vector4 Equals(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if all elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if all elements in `left` were equal to the corresponding element in `right`.</returns>
  public static bool EqualsAll(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if any elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if any elements in `left` was equal to the corresponding element in `right`.</returns>
  public static bool EqualsAny(Vector4 left, Vector4 right);

  /// <summary>Call `Vector4.Exp(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 Exp(Vector4 vector);

  /// <summary>Call `Vector4.FusedMultiplyAdd(left, right, addend)` to obtain a `Vector4` value.</summary>
  public static Vector4 FusedMultiplyAdd(Vector4 left, Vector4 right, Vector4 addend);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Compares two vectors to determine which is greater on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater.</returns>
  public static Vector4 GreaterThan(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if all elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if all elements in `left` were greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAll(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if any elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if any elements in `left` was greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAny(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine which is greater or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater or equal.</returns>
  public static Vector4 GreaterThanOrEqual(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if all elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if all elements in `left` were greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAll(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if any elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if any elements in `left` was greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAny(Vector4 left, Vector4 right);

  /// <summary>Call `Vector4.Hypot(x, y)` to obtain a `Vector4` value.</summary>
  public static Vector4 Hypot(Vector4 x, Vector4 y);

  /// <summary>Call `Vector4.IndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int IndexOf(Vector4 vector, float value);

  /// <summary>Call `Vector4.IndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int IndexOfWhereAllBitsSet(Vector4 vector);

  /// <summary>Call `Vector4.IsEvenInteger(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsEvenInteger(Vector4 vector);

  /// <summary>Call `Vector4.IsFinite(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsFinite(Vector4 vector);

  /// <summary>Call `Vector4.IsInfinity(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsInfinity(Vector4 vector);

  /// <summary>Call `Vector4.IsInteger(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsInteger(Vector4 vector);

  /// <summary>Determines which elements in a vector are NaN.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were NaN.</returns>
  public static Vector4 IsNaN(Vector4 vector);

  /// <summary>Determines which elements in a vector represents negative real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were negative.</returns>
  public static Vector4 IsNegative(Vector4 vector);

  /// <summary>Call `Vector4.IsNegativeInfinity(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsNegativeInfinity(Vector4 vector);

  /// <summary>Call `Vector4.IsNormal(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsNormal(Vector4 vector);

  /// <summary>Call `Vector4.IsOddInteger(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsOddInteger(Vector4 vector);

  /// <summary>Determines which elements in a vector represents positive real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive.</returns>
  public static Vector4 IsPositive(Vector4 vector);

  /// <summary>Determines which elements in a vector are positive infinity.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive infinity.</returns>
  public static Vector4 IsPositiveInfinity(Vector4 vector);

  /// <summary>Call `Vector4.IsSubnormal(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 IsSubnormal(Vector4 vector);

  /// <summary>Determines which elements in a vector are zero.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were zero.</returns>
  public static Vector4 IsZero(Vector4 vector);

  /// <summary>Call `Vector4.LastIndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int LastIndexOf(Vector4 vector, float value);

  /// <summary>Call `Vector4.LastIndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int LastIndexOfWhereAllBitsSet(Vector4 vector);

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
  public static Vector4 Lerp(Vector4 value1, Vector4 value2, float amount);

  /// <summary>Call `Vector4.Lerp(value1, value2, amount)` to obtain a `Vector4` value.</summary>
  public static Vector4 Lerp(Vector4 value1, Vector4 value2, Vector4 amount);

  /// <summary>Compares two vectors to determine which is less on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less.</returns>
  public static Vector4 LessThan(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if all elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if all elements in `left` were less than the corresponding element in `right`.</returns>
  public static bool LessThanAll(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if any elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if any elements in `left` was less than the corresponding element in `right`.</returns>
  public static bool LessThanAny(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine which is less or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less or equal.</returns>
  public static Vector4 LessThanOrEqual(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if all elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if all elements in `left` were less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAll(Vector4 left, Vector4 right);

  /// <summary>Compares two vectors to determine if any elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>`true` if any elements in `left` was less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAny(Vector4 left, Vector4 right);

  /// <summary>Call `Vector4.Log(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 Log(Vector4 vector);

  /// <summary>Call `Vector4.Log2(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 Log2(Vector4 vector);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector4 Load(float* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector4 LoadAligned(float* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector4 LoadAlignedNonTemporal(float* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector4 LoadUnsafe(in float source);

  /// <summary>Loads a vector from the given source and element offset.</summary>
  /// <param name="source">The source to which `elementOffset` will be added before loading the vector.</param>
  /// <param name="elementOffset">The element offset from `source` from which the vector will be loaded.</param>
  /// <returns>The vector loaded from `source` plus `elementOffset`.</returns>
  public static Vector4 LoadUnsafe(in float source, UIntPtr elementOffset);

  /// <summary>Returns a vector whose elements are the maximum of each of the pairs of elements in two specified vectors.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The maximized vector.</returns>
  public static Vector4 Max(Vector4 value1, Vector4 value2);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector4 MaxMagnitude(Vector4 value1, Vector4 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector4 MaxMagnitudeNumber(Vector4 value1, Vector4 value2);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector4 MaxNative(Vector4 value1, Vector4 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector4 MaxNumber(Vector4 value1, Vector4 value2);

  /// <summary>Returns a vector whose elements are the minimum of each of the pairs of elements in two specified vectors.</summary>
  /// <param name="value1">The first vector.</param>
  /// <param name="value2">The second vector.</param>
  /// <returns>The minimized vector.</returns>
  public static Vector4 Min(Vector4 value1, Vector4 value2);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector4 MinMagnitude(Vector4 value1, Vector4 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector4 MinMagnitudeNumber(Vector4 value1, Vector4 value2);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector4 MinNative(Vector4 value1, Vector4 value2);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector4 MinNumber(Vector4 value1, Vector4 value2);

  /// <summary>Returns a new vector whose values are the product of each pair of elements in two specified vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The element-wise product vector.</returns>
  public static Vector4 Multiply(Vector4 left, Vector4 right);

  /// <summary>Multiplies a vector by a specified scalar.</summary>
  /// <param name="left">The vector to multiply.</param>
  /// <param name="right">The scalar value.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector4 Multiply(Vector4 left, float right);

  /// <summary>Multiplies a scalar value by a specified vector.</summary>
  /// <param name="left">The scaled value.</param>
  /// <param name="right">The vector.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector4 Multiply(float left, Vector4 right);

  /// <summary>Call `Vector4.MultiplyAddEstimate(left, right, addend)` to obtain a `Vector4` value.</summary>
  public static Vector4 MultiplyAddEstimate(Vector4 left, Vector4 right, Vector4 addend);

  /// <summary>Negates a specified vector.</summary>
  /// <param name="value">The vector to negate.</param>
  /// <returns>The negated vector.</returns>
  public static Vector4 Negate(Vector4 value);

  /// <summary>Call `Vector4.None(vector, value)` to obtain a `bool` value.</summary>
  public static bool None(Vector4 vector, float value);

  /// <summary>Call `Vector4.NoneWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool NoneWhereAllBitsSet(Vector4 vector);

  /// <summary>Returns a vector with the same direction as the specified vector, but with a length of one.</summary>
  /// <param name="vector">The vector to normalize.</param>
  /// <returns>The normalized vector.</returns>
  public static Vector4 Normalize(Vector4 vector);

  /// <summary>Computes the ones-complement of a vector.</summary>
  /// <returns>A vector whose elements are the ones-complement of the corresponding elements in `vector`.</returns>
  public static Vector4 OnesComplement(Vector4 value);

  /// <summary>Call `Vector4.RadiansToDegrees(radians)` to obtain a `Vector4` value.</summary>
  public static Vector4 RadiansToDegrees(Vector4 radians);

  /// <summary>Call `Vector4.Round(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 Round(Vector4 vector);

  /// <summary>Call `Vector4.Round(vector, mode)` to obtain a `Vector4` value.</summary>
  public static Vector4 Round(Vector4 vector, MidpointRounding mode);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="xIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector4.X` in the result.</param>
  /// <param name="yIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector4.Y` in the result</param>
  /// <param name="zIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector4.Z` in the result</param>
  /// <param name="wIndex">The index used to select a value from `vector` to be used as the value of `System.Numerics.Vector4.W` in the result</param>
  /// <returns>A new vector containing the values from `vector` selected by the given indices.</returns>
  public static Vector4 Shuffle(Vector4 vector, byte xIndex, byte yIndex, byte zIndex, byte wIndex);

  /// <summary>Call `Vector4.Sin(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 Sin(Vector4 vector);

  /// <summary>Call `Vector4.SinCos(vector)` to obtain a `ValueTuple&lt;Vector4,Vector4&gt;` value.</summary>
  public static ValueTuple<Vector4,Vector4> SinCos(Vector4 vector);

  /// <summary>Returns a vector whose elements are the square root of each of a specified vector's elements.</summary>
  /// <param name="value">A vector.</param>
  /// <returns>The square root vector.</returns>
  public static Vector4 SquareRoot(Vector4 value);

  /// <summary>Subtracts the second vector from the first.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The difference vector.</returns>
  public static Vector4 Subtract(Vector4 left, Vector4 right);

  /// <summary>Computes the sum of all elements in a vector.</summary>
  /// <returns>The sum of all elements in `vector`.</returns>
  public static float Sum(Vector4 value);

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

  /// <summary>Transforms a two-dimensional vector by a specified 4x4 matrix.</summary>
  /// <param name="position">The vector to transform.</param>
  /// <param name="matrix">The transformation matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector4 Transform(Vector2 position, Matrix4x4 matrix);

  /// <summary>Transforms a two-dimensional vector by the specified Quaternion rotation value.</summary>
  /// <param name="value">The vector to rotate.</param>
  /// <param name="rotation">The rotation to apply.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector4 Transform(Vector2 value, Quaternion rotation);

  /// <summary>Transforms a three-dimensional vector by a specified 4x4 matrix.</summary>
  /// <param name="position">The vector to transform.</param>
  /// <param name="matrix">The transformation matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector4 Transform(Vector3 position, Matrix4x4 matrix);

  /// <summary>Transforms a three-dimensional vector by the specified Quaternion rotation value.</summary>
  /// <param name="value">The vector to rotate.</param>
  /// <param name="rotation">The rotation to apply.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector4 Transform(Vector3 value, Quaternion rotation);

  /// <summary>Transforms a four-dimensional vector by a specified 4x4 matrix.</summary>
  /// <param name="vector">The vector to transform.</param>
  /// <param name="matrix">The transformation matrix.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector4 Transform(Vector4 vector, Matrix4x4 matrix);

  /// <summary>Transforms a four-dimensional vector by the specified Quaternion rotation value.</summary>
  /// <param name="value">The vector to rotate.</param>
  /// <param name="rotation">The rotation to apply.</param>
  /// <returns>The transformed vector.</returns>
  public static Vector4 Transform(Vector4 value, Quaternion rotation);

  /// <summary>Call `Vector4.Truncate(vector)` to obtain a `Vector4` value.</summary>
  public static Vector4 Truncate(Vector4 vector);

  /// <summary>Computes the exclusive-or of two vectors.</summary>
  /// <param name="left">The vector to exclusive-or with `right`.</param>
  /// <param name="right">The vector to exclusive-or with `left`.</param>
  /// <returns>The exclusive-or of `left` and `right`.</returns>
  public static Vector4 Xor(Vector4 left, Vector4 right);
}
