using System.Numerics;

/// <summary>Provides a collection of static methods for creating, manipulating, and otherwise operating on generic vectors.</summary>
public class Vector {

  /// <summary>Gets a value that indicates whether vector operations are subject to hardware acceleration through JIT intrinsic support.</summary>
  /// <returns>`true` if vector operations are subject to hardware acceleration; otherwise, `false`.</returns>
  public static bool IsHardwareAccelerated { get; }

  /// <summary>Returns a new vector whose elements are the absolute values of the given vector's elements.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The absolute value vector.</returns>
  public static Vector<T> Abs<T>(Vector<T> value);

  /// <summary>Returns a new vector whose values are the sum of each pair of elements from two given vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The summed vector.</returns>
  public static Vector<T> Add<T>(Vector<T> left, Vector<T> right);

  /// <summary>Adds two vectors to compute their element-wise saturated sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <returns>The element-wise saturated sum of `left` and `right`.</returns>
  public static Vector<T> AddSaturate<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.All(vector, value)` to obtain a `bool` value.</summary>
  public static bool All<T>(Vector<T> vector, T value);

  /// <summary>Call `Vector.AllWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AllWhereAllBitsSet<T>(Vector<T> vector);

  /// <summary>Returns a new vector by performing a bitwise And Not operation on each pair of corresponding elements in two vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> AndNot<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.Any(vector, value)` to obtain a `bool` value.</summary>
  public static bool Any<T>(Vector<T> vector, T value);

  /// <summary>Call `Vector.AnyWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool AnyWhereAllBitsSet<T>(Vector<T> vector);

  /// <summary>Reinterprets a `System.Numerics.Vector` as a new `System.Numerics.Vector`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`TFrom`) or the type of the target (`TTo`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Numerics.Vector`.</returns>
  public static Vector<TTo> As<TFrom,TTo>(Vector<TFrom> vector);

  /// <summary>Reinterprets a `System.Numerics.Vector4` as a new `System.Numerics.Plane`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Plane`.</returns>
  public static Plane AsPlane(Vector4 value);

  /// <summary>Reinterprets a `System.Numerics.Vector4` as a new `System.Numerics.Quaternion`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Quaternion`.</returns>
  public static Quaternion AsQuaternion(Vector4 value);

  /// <summary>Reinterprets a `System.Numerics.Vector3` as a new `System.Numerics.Vector2`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector2`.</returns>
  public static Vector2 AsVector2(Vector3 value);

  /// <summary>Reinterprets a `System.Numerics.Vector4` as a new `System.Numerics.Vector2`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector2`.</returns>
  public static Vector2 AsVector2(Vector4 value);

  /// <summary>Reinterprets a `System.Numerics.Vector2` to a new `System.Numerics.Vector3` with the new elements zeroed.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted to a new `System.Numerics.Vector3` with the new elements zeroed.</returns>
  public static Vector3 AsVector3(Vector2 value);

  /// <summary>Reinterprets a `System.Numerics.Vector4` as a new `System.Numerics.Vector3`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector3`.</returns>
  public static Vector3 AsVector3(Vector4 value);

  /// <summary>Reinterprets a `System.Numerics.Vector2` to a new `System.Numerics.Vector3` with the new elements undefined.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted to a new `System.Numerics.Vector3` with the new elements undefined.</returns>
  public static Vector3 AsVector3Unsafe(Vector2 value);

  /// <summary>Reinterprets a `System.Numerics.Plane` as a new `System.Numerics.Vector4`.</summary>
  /// <param name="value">The plane to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector4`.</returns>
  public static Vector4 AsVector4(Plane value);

  /// <summary>Reinterprets a `System.Numerics.Quaternion` as a new `System.Numerics.Vector4`.</summary>
  /// <param name="value">The quaternion to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Quaternion`.</returns>
  public static Vector4 AsVector4(Quaternion value);

  /// <summary>Reinterprets a `System.Numerics.Vector2` to a new `System.Numerics.Vector4` with the new elements zeroed.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted to a new `System.Numerics.Vector4` with the new elements zeroed.</returns>
  public static Vector4 AsVector4(Vector2 value);

  /// <summary>Converts a `System.Numerics.Vector3` to a new `System.Numerics.Vector4` with the new elements zeroed.</summary>
  /// <param name="value">The vector to convert.</param>
  /// <returns>`value` converted to a new `System.Numerics.Vector4` with the new elements zeroed.</returns>
  public static Vector4 AsVector4(Vector3 value);

  /// <summary>Reinterprets a `System.Numerics.Vector2` to a new `System.Numerics.Vector4` with the new elements undefined.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted to a new `System.Numerics.Vector4` with the new elements undefined.</returns>
  public static Vector4 AsVector4Unsafe(Vector2 value);

  /// <summary>Converts a `System.Numerics.Vector3` to a new `System.Numerics.Vector4` with the new elements undefined.</summary>
  /// <param name="value">The vector to convert.</param>
  /// <returns>`value` converted to a new `System.Numerics.Vector4` with the new elements undefined.</returns>
  public static Vector4 AsVector4Unsafe(Vector3 value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of unsigned bytes.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<byte> AsVectorByte<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a double-precision floating-point vector.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<double> AsVectorDouble<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of 16-bit integers.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<short> AsVectorInt16<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of integers.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<int> AsVectorInt32<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of long integers.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<long> AsVectorInt64<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of native-sized integers.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector`.</returns>
  public static Vector<IntPtr> AsVectorNInt<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of native-sized, unsigned integers.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector`.</returns>
  public static Vector<UIntPtr> AsVectorNUInt<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of signed bytes.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<sbyte> AsVectorSByte<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a single-precision floating-point vector.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<float> AsVectorSingle<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of unsigned 16-bit integers.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<ushort> AsVectorUInt16<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of unsigned integers.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<uint> AsVectorUInt32<T>(Vector<T> value);

  /// <summary>Reinterprets the bits of a specified vector into those of a vector of unsigned long integers.</summary>
  /// <param name="value">The source vector.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>The reinterpreted vector.</returns>
  public static Vector<ulong> AsVectorUInt64<T>(Vector<T> value);

  /// <summary>Returns a new vector by performing a bitwise `And` operation on each pair of elements in two vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> BitwiseAnd<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector by performing a bitwise `Or` operation on each pair of elements in two vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> BitwiseOr<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector whose elements are the smallest integral values that are greater than or equal to the given vector's elements.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The vector whose elements are the smallest integral values that are greater than or equal to the given vector's elements. If a value is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, that value is returned.</returns>
  public static Vector<double> Ceiling(Vector<double> value);

  /// <summary>Returns a new vector whose elements are the smallest integral values that are greater than or equal to the given vector's elements.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The vector whose elements are the smallest integral values that are greater than or equal to the given vector's elements. If a value is equal to `System.Single.NaN`, `System.Single.NegativeInfinity`, or `System.Single.PositiveInfinity`, that value is returned.</returns>
  public static Vector<float> Ceiling(Vector<float> value);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector<T> Clamp<T>(Vector<T> value, Vector<T> min, Vector<T> max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector<T> ClampNative<T>(Vector<T> value, Vector<T> min, Vector<T> max);

  /// <summary>Creates a new single-precision vector with elements selected between two specified single-precision source vectors based on an integral mask vector.</summary>
  /// <param name="condition">The integral mask vector used to drive selection.</param>
  /// <param name="left">The first source vector.</param>
  /// <param name="right">The second source vector.</param>
  /// <returns>The new vector with elements selected based on the mask.</returns>
  public static Vector<float> ConditionalSelect(Vector<int> condition, Vector<float> left, Vector<float> right);

  /// <summary>Creates a new double-precision vector with elements selected between two specified double-precision source vectors based on an integral mask vector.</summary>
  /// <param name="condition">The integral mask vector used to drive selection.</param>
  /// <param name="left">The first source vector.</param>
  /// <param name="right">The second source vector.</param>
  /// <returns>The new vector with elements selected based on the mask.</returns>
  public static Vector<double> ConditionalSelect(Vector<long> condition, Vector<double> left, Vector<double> right);

  /// <summary>Creates a new vector of a specified type with elements selected between two specified source vectors of the same type based on an integral mask vector.</summary>
  /// <param name="condition">The integral mask vector used to drive selection.</param>
  /// <param name="left">The first source vector.</param>
  /// <param name="right">The second source vector.</param>
  /// <returns>The new vector with elements selected based on the mask.</returns>
  public static Vector<T> ConditionalSelect<T>(Vector<T> condition, Vector<T> left, Vector<T> right);

  /// <summary>Converts a `Vector&lt;Int64&gt;` to a `Vector&lt;Double&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<double> ConvertToDouble(Vector<long> value);

  /// <summary>Converts a `Vector&lt;UInt64&gt;` to a `Vector&lt;Double&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<double> ConvertToDouble(Vector<ulong> value);

  /// <summary>Converts a `Vector&lt;Single&gt;` to a `Vector&lt;Int32&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<int> ConvertToInt32(Vector<float> value);

  /// <summary>Converts a `System.Numerics.Vector` to a `System.Numerics.Vector` using platform specific behavior on overflow.</summary>
  /// <param name="value">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<int> ConvertToInt32Native(Vector<float> value);

  /// <summary>Converts a `Vector&lt;Double&gt;` to a `Vector&lt;Int64&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<long> ConvertToInt64(Vector<double> value);

  /// <summary>Converts a `System.Numerics.Vector&lt;System.Double&gt;` to a `System.Numerics.Vector&lt;System.Int64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="value">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<long> ConvertToInt64Native(Vector<double> value);

  /// <summary>Converts a `Vector&lt;Int32&gt;` to a `Vector&lt;Single&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<float> ConvertToSingle(Vector<int> value);

  /// <summary>Converts a `Vector&lt;UInt32&gt;` to a `Vector&lt;Single&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<float> ConvertToSingle(Vector<uint> value);

  /// <summary>Converts a `Vector&lt;Single&gt;` to a `Vector&lt;UInt32&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<uint> ConvertToUInt32(Vector<float> value);

  /// <summary>Converts a `System.Numerics.Vector&lt;System.Single&gt;` to a `System.Numerics.Vector&lt;System.UInt32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="value">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<uint> ConvertToUInt32Native(Vector<float> value);

  /// <summary>Converts a `Vector&lt;Double&gt;` to a `Vector&lt;UInt64&gt;`.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<ulong> ConvertToUInt64(Vector<double> value);

  /// <summary>Converts a `System.Numerics.Vector&lt;System.Double&gt;` to a `System.Numerics.Vector&lt;System.UInt64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="value">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector<ulong> ConvertToUInt64Native(Vector<double> value);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector<T> CopySign<T>(Vector<T> value, Vector<T> sign);

  /// <summary>Call `Vector.Cos(vector)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Cos(Vector<double> vector);

  /// <summary>Call `Vector.Cos(vector)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Cos(Vector<float> vector);

  /// <summary>Call `Vector.Count(vector, value)` to obtain a `int` value.</summary>
  public static int Count<T>(Vector<T> vector, T value);

  /// <summary>Call `Vector.CountWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int CountWhereAllBitsSet<T>(Vector<T> vector);

  /// <summary>Creates a new `System.Numerics.Vector` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Numerics.Vector` with all elements initialized to `value`.</returns>
  public static Vector<T> Create<T>(T value);

  /// <summary>Creates a new `System.Numerics.Vector` from a given readonly span.</summary>
  /// <param name="values">The readonly span from which the vector is created.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Numerics.Vector` with its elements set to the first `System.Numerics.Vector.Count` elements from `values`.</returns>
  public static Vector<T> Create<T>(ReadOnlySpan<T> values);

  /// <summary>Creates a new `System.Numerics.Vector` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Numerics.Vector` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector<T> CreateScalar<T>(T value);

  /// <summary>Creates a new `System.Numerics.Vector` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Numerics.Vector` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector<T> CreateScalarUnsafe<T>(T value);

  /// <summary>Creates a new `System.Numerics.Vector` instance where the elements begin at a specified value and which are spaced apart according to another specified value.</summary>
  /// <param name="start">The value that element 0 will be initialized to.</param>
  /// <param name="step">The value that indicates how far apart each element should be from the previous.</param>
  /// <returns>A new `System.Numerics.Vector` instance with the first element initialized to `start` and each subsequent element initialized to the value of the previous element plus `step`.</returns>
  public static Vector<T> CreateSequence<T>(T start, T step);

  /// <summary>Call `Vector.CreateGeometricSequence(initial, multiplier)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> CreateGeometricSequence<T>(T initial, T multiplier);

  /// <summary>Call `Vector.CreateAlternatingSequence(even, odd)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> CreateAlternatingSequence<T>(T even, T odd);

  /// <summary>Call `Vector.CreateHarmonicSequence(start, step)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> CreateHarmonicSequence<T>(T start, T step);

  /// <summary>Call `Vector.ZipLower(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> ZipLower<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.ZipUpper(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> ZipUpper<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.Zip(left, right)` to obtain a `ValueTuple&lt;Vector&lt;T&gt;,Vector&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector<T>,Vector<T>> Zip<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.UnzipEven(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> UnzipEven<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.UnzipOdd(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> UnzipOdd<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.Unzip(left, right)` to obtain a `ValueTuple&lt;Vector&lt;T&gt;,Vector&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector<T>,Vector<T>> Unzip<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.ConcatLowerLower(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> ConcatLowerLower<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.ConcatUpperLower(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> ConcatUpperLower<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.ConcatUpperUpper(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> ConcatUpperUpper<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.ConcatLowerUpper(left, right)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> ConcatLowerUpper<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.Reverse(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> Reverse<T>(Vector<T> vector);

  /// <summary>Call `Vector.DegreesToRadians(degrees)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> DegreesToRadians(Vector<double> degrees);

  /// <summary>Call `Vector.DegreesToRadians(degrees)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> DegreesToRadians(Vector<float> degrees);

  /// <summary>Returns a new vector whose values are the result of dividing the first vector's elements by the corresponding elements in the second vector.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The divided vector.</returns>
  public static Vector<T> Divide<T>(Vector<T> left, Vector<T> right);

  /// <summary>Divides a vector by a scalar to compute the per-element quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The scalar that will divide `left`.</param>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector<T> Divide<T>(Vector<T> left, T right);

  /// <summary>Returns the dot product of two vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The dot product.</returns>
  public static T Dot<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in two specified double-precision vectors are equal.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<long> Equals(Vector<double> left, Vector<double> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in two specified integral vectors are equal.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> Equals(Vector<int> left, Vector<int> right);

  /// <summary>Returns a new vector whose elements signal whether the elements in two specified long integer vectors are equal.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting long integer vector.</returns>
  public static Vector<long> Equals(Vector<long> left, Vector<long> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in two specified single-precision vectors are equal.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> Equals(Vector<float> left, Vector<float> right);

  /// <summary>Returns a value that indicates whether each pair of elements in the given vectors is equal.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if all elements in `left` and `right` are equal; otherwise, `false`.</returns>
  public static bool EqualsAll<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a value that indicates whether any single pair of elements in the given vectors is equal.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if any element pair in `left` and `right` is equal; otherwise, `false`.</returns>
  public static bool EqualsAny<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector of a specified type whose elements signal whether the elements in two specified vectors of the same type are equal.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> Equals<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.Exp(vector)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Exp(Vector<double> vector);

  /// <summary>Call `Vector.Exp(vector)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Exp(Vector<float> vector);

  /// <summary>Call `Vector.ExtractMostSignificantBits(vector)` to obtain a `uint` value.</summary>
  public static uint ExtractMostSignificantBits(Vector2 vector);

  /// <summary>Call `Vector.ExtractMostSignificantBits(vector)` to obtain a `uint` value.</summary>
  public static uint ExtractMostSignificantBits(Vector3 vector);

  /// <summary>Extracts the most significant bit from each element in a vector.</summary>
  /// <param name="vector">The vector whose elements should have their most significant bit extracted.</param>
  /// <returns>The packed most significant bits extracted from the elements in `vector`.</returns>
  public static uint ExtractMostSignificantBits(Vector4 vector);

  /// <summary>Returns a new vector whose elements are the largest integral values that are less than or equal to the given vector's elements.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The vector whose elements are the largest integral values that are less than or equal to the given vector's elements. If a value is equal to `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`, that value is returned.</returns>
  public static Vector<double> Floor(Vector<double> value);

  /// <summary>Returns a new vector whose elements are the largest integral values that are less than or equal to the given vector's elements.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The vector whose elements are the largest integral values that are less than or equal to the given vector's elements. If a value is equal to `System.Single.NaN`, `System.Single.NegativeInfinity`, or `System.Single.PositiveInfinity`, that value is returned.</returns>
  public static Vector<float> Floor(Vector<float> value);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector<double> FusedMultiplyAdd(Vector<double> left, Vector<double> right, Vector<double> addend);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector<float> FusedMultiplyAdd(Vector<float> left, Vector<float> right, Vector<float> addend);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the element at `index`.</returns>
  public static T GetElement<T>(Vector<T> vector, int index);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <returns>The value of the element at `index`.</returns>
  public static float GetElement(Vector2 vector, int index);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <returns>The value of the element at `index`.</returns>
  public static float GetElement(Vector3 vector, int index);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <returns>The value of the element at `index`.</returns>
  public static float GetElement(Vector4 vector, int index);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one double-precision floating-point vector are greater than their corresponding elements in a second double-precision floating-point vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<long> GreaterThan(Vector<double> left, Vector<double> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one integral vector are greater than their corresponding elements in a second integral vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> GreaterThan(Vector<int> left, Vector<int> right);

  /// <summary>Returns a new long integer vector whose elements signal whether the elements in one long integer vector are greater than their corresponding elements in a second long integer vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting long integer vector.</returns>
  public static Vector<long> GreaterThan(Vector<long> left, Vector<long> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one single-precision floating-point vector are greater than their corresponding elements in a second single-precision floating-point vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> GreaterThan(Vector<float> left, Vector<float> right);

  /// <summary>Returns a value that indicates whether all elements in the first vector are greater than the corresponding elements in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if all elements in `left` are greater than the corresponding elements in `right`; otherwise, `false`.</returns>
  public static bool GreaterThanAll<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a value that indicates whether any element in the first vector is greater than the corresponding element in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if any element in `left` is greater than the corresponding element in `right`; otherwise, `false`.</returns>
  public static bool GreaterThanAny<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one vector are greater than or equal to their corresponding elements in the second double-precision floating-point vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<long> GreaterThanOrEqual(Vector<double> left, Vector<double> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one integral vector are greater than or equal to their corresponding elements in the second integral vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> GreaterThanOrEqual(Vector<int> left, Vector<int> right);

  /// <summary>Returns a new long integer vector whose elements signal whether the elements in one long integer vector are greater than or equal to their corresponding elements in the second long integer vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting long integer vector.</returns>
  public static Vector<long> GreaterThanOrEqual(Vector<long> left, Vector<long> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one vector are greater than or equal to their corresponding elements in the single-precision floating-point second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> GreaterThanOrEqual(Vector<float> left, Vector<float> right);

  /// <summary>Returns a value that indicates whether all elements in the first vector are greater than or equal to all the corresponding elements in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if all elements in `left` are greater than or equal to the corresponding elements in `right`; otherwise, `false`.</returns>
  public static bool GreaterThanOrEqualAll<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a value that indicates whether any element in the first vector is greater than or equal to the corresponding element in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if any element in `left` is greater than or equal to the corresponding element in `right`; otherwise, `false`.</returns>
  public static bool GreaterThanOrEqualAny<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector whose elements signal whether the elements in one vector of a specified type are greater than or equal to their corresponding elements in the second vector of the same type.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> GreaterThanOrEqual<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector whose elements signal whether the elements in one vector of a specified type are greater than their corresponding elements in the second vector of the same time.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> GreaterThan<T>(Vector<T> left, Vector<T> right);

  /// <summary>Call `Vector.Hypot(x, y)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Hypot(Vector<double> x, Vector<double> y);

  /// <summary>Call `Vector.Hypot(x, y)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Hypot(Vector<float> x, Vector<float> y);

  /// <summary>Call `Vector.IndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int IndexOf<T>(Vector<T> vector, T value);

  /// <summary>Call `Vector.IndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int IndexOfWhereAllBitsSet<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsEvenInteger(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsEvenInteger<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsFinite(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsFinite<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsInfinity(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsInfinity<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsInteger(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsInteger<T>(Vector<T> vector);

  /// <summary>Determines which elements in a vector are NaN.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were NaN.</returns>
  public static Vector<T> IsNaN<T>(Vector<T> vector);

  /// <summary>Determines which elements in a vector represents negative real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were negative.</returns>
  public static Vector<T> IsNegative<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsNegativeInfinity(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsNegativeInfinity<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsNormal(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsNormal<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsOddInteger(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsOddInteger<T>(Vector<T> vector);

  /// <summary>Determines which elements in a vector represents positive real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive.</returns>
  public static Vector<T> IsPositive<T>(Vector<T> vector);

  /// <summary>Determines which elements in a vector are positive infinity.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive infinity.</returns>
  public static Vector<T> IsPositiveInfinity<T>(Vector<T> vector);

  /// <summary>Call `Vector.IsSubnormal(vector)` to obtain a `Vector&lt;T&gt;` value.</summary>
  public static Vector<T> IsSubnormal<T>(Vector<T> vector);

  /// <summary>Determines which elements in a vector are zero.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were zero.</returns>
  public static Vector<T> IsZero<T>(Vector<T> vector);

  /// <summary>Call `Vector.LastIndexOf(vector, value)` to obtain a `int` value.</summary>
  public static int LastIndexOf<T>(Vector<T> vector, T value);

  /// <summary>Call `Vector.LastIndexOfWhereAllBitsSet(vector)` to obtain a `int` value.</summary>
  public static int LastIndexOfWhereAllBitsSet<T>(Vector<T> vector);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector<double> Lerp(Vector<double> x, Vector<double> y, Vector<double> amount);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector<float> Lerp(Vector<float> x, Vector<float> y, Vector<float> amount);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one double-precision floating-point vector are less than their corresponding elements in a second double-precision floating-point vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<long> LessThan(Vector<double> left, Vector<double> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one integral vector are less than their corresponding elements in a second integral vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> LessThan(Vector<int> left, Vector<int> right);

  /// <summary>Returns a new long integer vector whose elements signal whether the elements in one long integer vector are less than their corresponding elements in a second long integer vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting long integer vector.</returns>
  public static Vector<long> LessThan(Vector<long> left, Vector<long> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one single-precision vector are less than their corresponding elements in a second single-precision vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> LessThan(Vector<float> left, Vector<float> right);

  /// <summary>Returns a value that indicates whether all of the elements in the first vector are less than their corresponding elements in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if all of the elements in `left` are less than the corresponding elements in `right`; otherwise, `false`.</returns>
  public static bool LessThanAll<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a value that indicates whether any element in the first vector is less than the corresponding element in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if any element in `left` is less than the corresponding element in `right`; otherwise, `false`.</returns>
  public static bool LessThanAny<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one double-precision floating-point vector are less than or equal to their corresponding elements in a second double-precision floating-point vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<long> LessThanOrEqual(Vector<double> left, Vector<double> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one integral vector are less than or equal to their corresponding elements in a second integral vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> LessThanOrEqual(Vector<int> left, Vector<int> right);

  /// <summary>Returns a new long integer vector whose elements signal whether the elements in one long integer vector are less or equal to their corresponding elements in a second long integer vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting long integer vector.</returns>
  public static Vector<long> LessThanOrEqual(Vector<long> left, Vector<long> right);

  /// <summary>Returns a new integral vector whose elements signal whether the elements in one single-precision floating-point vector are less than or equal to their corresponding elements in a second single-precision floating-point vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting integral vector.</returns>
  public static Vector<int> LessThanOrEqual(Vector<float> left, Vector<float> right);

  /// <summary>Returns a value that indicates whether all elements in the first vector are less than or equal to their corresponding elements in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if all of the elements in `left` are less than or equal to the corresponding elements in `right`; otherwise, `false`.</returns>
  public static bool LessThanOrEqualAll<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a value that indicates whether any element in the first vector is less than or equal to the corresponding element in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>`true` if any element in `left` is less than or equal to the corresponding element in `right`; otherwise, `false`.</returns>
  public static bool LessThanOrEqualAny<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector whose elements signal whether the elements in one vector are less than or equal to their corresponding elements in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> LessThanOrEqual<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector of a specified type whose elements signal whether the elements in one vector are less than their corresponding elements in the second vector.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> LessThan<T>(Vector<T> left, Vector<T> right);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector<T> Load<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector<T> LoadAligned<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector<T> LoadAlignedNonTemporal<T>(T* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector<T> LoadUnsafe<T>(in T source);

  /// <summary>Loads a vector from the given source and element offset.</summary>
  /// <param name="source">The source to which `elementOffset` will be added before loading the vector.</param>
  /// <param name="elementOffset">The element offset from `source` from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source` plus `elementOffset`.</returns>
  public static Vector<T> LoadUnsafe<T>(in T source, UIntPtr elementOffset);

  /// <summary>Call `Vector.Log(vector)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Log(Vector<double> vector);

  /// <summary>Call `Vector.Log(vector)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Log(Vector<float> vector);

  /// <summary>Call `Vector.Log2(vector)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Log2(Vector<double> vector);

  /// <summary>Call `Vector.Log2(vector)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Log2(Vector<float> vector);

  /// <summary>Returns a new vector whose elements are the maximum of each pair of elements in the two given vectors.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The maximum vector.</returns>
  public static Vector<T> Max<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector<T> MaxMagnitude<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector<T> MaxMagnitudeNumber<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector<T> MaxNative<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector<T> MaxNumber<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector whose elements are the minimum of each pair of elements in the two given vectors.</summary>
  /// <param name="left">The first vector to compare.</param>
  /// <param name="right">The second vector to compare.</param>
  /// <returns>The minimum vector.</returns>
  public static Vector<T> Min<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector<T> MinMagnitude<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector<T> MinMagnitudeNumber<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector<T> MinNative<T>(Vector<T> left, Vector<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector<T> MinNumber<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector whose values are the product of each pair of elements in two specified vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The element-wise product vector.</returns>
  public static Vector<T> Multiply<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns a new vector whose values are the values of a specified vector each multiplied by a scalar value.</summary>
  /// <param name="left">The vector.</param>
  /// <param name="right">The scalar value.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector<T> Multiply<T>(Vector<T> left, T right);

  /// <summary>Returns a new vector whose values are a scalar value multiplied by each of the values of a specified vector.</summary>
  /// <param name="left">The scalar value.</param>
  /// <param name="right">The vector.</param>
  /// <returns>The scaled vector.</returns>
  public static Vector<T> Multiply<T>(T left, Vector<T> right);

  /// <summary>Call `Vector.MultiplyAddEstimate(left, right, addend)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> MultiplyAddEstimate(Vector<double> left, Vector<double> right, Vector<double> addend);

  /// <summary>Call `Vector.MultiplyAddEstimate(left, right, addend)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> MultiplyAddEstimate(Vector<float> left, Vector<float> right, Vector<float> addend);

  /// <summary>Narrows two `Vector&lt;Double&gt;` instances into one `Vector&lt;Single&gt;`.</summary>
  /// <param name="low">The source vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="high">The source vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `Vector&lt;Single&gt;` containing elements narrowed from the source vectors.</returns>
  public static Vector<float> Narrow(Vector<double> low, Vector<double> high);

  /// <summary>Narrows two `Vector&lt;Int16&gt;` instances into one `Vector&lt;SByte&gt;`.</summary>
  /// <param name="low">The source vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="high">The source vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `Vector&lt;SByte&gt;` containing elements narrowed from the source vectors.</returns>
  public static Vector<sbyte> Narrow(Vector<short> low, Vector<short> high);

  /// <summary>Narrows two `Vector&lt;Int32&gt;` instances into one `Vector&lt;Int16&gt;`.</summary>
  /// <param name="low">The source vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="high">The source vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `Vector&lt;Int16&gt;` containing elements narrowed from the source vectors.</returns>
  public static Vector<short> Narrow(Vector<int> low, Vector<int> high);

  /// <summary>Narrows two `Vector&lt;Int64&gt;` instances into one `Vector&lt;Int32&gt;`.</summary>
  /// <param name="low">The source vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="high">The source vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `Vector&lt;Int32&gt;` containing elements narrowed from the source vectors.</returns>
  public static Vector<int> Narrow(Vector<long> low, Vector<long> high);

  /// <summary>Narrows two `Vector&lt;UInt16&gt;` instances into one `Vector&lt;Byte&gt;`.</summary>
  /// <param name="low">The source vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="high">The source vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `Vector&lt;Byte&gt;` containing elements narrowed from the source vectors.</returns>
  public static Vector<byte> Narrow(Vector<ushort> low, Vector<ushort> high);

  /// <summary>Narrows two `Vector&lt;UInt32&gt;` instances into one `Vector&lt;UInt16&gt;`.</summary>
  /// <param name="low">The source vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="high">The source vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `Vector&lt;UInt16&gt;` containing elements narrowed from the source vectors.</returns>
  public static Vector<ushort> Narrow(Vector<uint> low, Vector<uint> high);

  /// <summary>Narrows two `Vector&lt;UInt64&gt;` instances into one `Vector&lt;UInt32&gt;`.</summary>
  /// <param name="low">The source vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="high">The source vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `Vector&lt;UInt32&gt;` containing elements narrowed from the source vectors.</returns>
  public static Vector<uint> Narrow(Vector<ulong> low, Vector<ulong> high);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector<float> NarrowWithSaturation(Vector<double> low, Vector<double> high);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector<sbyte> NarrowWithSaturation(Vector<short> low, Vector<short> high);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector<short> NarrowWithSaturation(Vector<int> low, Vector<int> high);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector<int> NarrowWithSaturation(Vector<long> low, Vector<long> high);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector<byte> NarrowWithSaturation(Vector<ushort> low, Vector<ushort> high);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector<ushort> NarrowWithSaturation(Vector<uint> low, Vector<uint> high);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector<uint> NarrowWithSaturation(Vector<ulong> low, Vector<ulong> high);

  /// <summary>Returns a new vector whose elements are the negation of the corresponding element in the specified vector.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The negated vector.</returns>
  public static Vector<T> Negate<T>(Vector<T> value);

  /// <summary>Call `Vector.None(vector, value)` to obtain a `bool` value.</summary>
  public static bool None<T>(Vector<T> vector, T value);

  /// <summary>Call `Vector.NoneWhereAllBitsSet(vector)` to obtain a `bool` value.</summary>
  public static bool NoneWhereAllBitsSet<T>(Vector<T> vector);

  /// <summary>Returns a new vector whose elements are obtained by taking the one's complement of a specified vector's elements.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> OnesComplement<T>(Vector<T> value);

  /// <summary>Call `Vector.RadiansToDegrees(radians)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> RadiansToDegrees(Vector<double> radians);

  /// <summary>Call `Vector.RadiansToDegrees(radians)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> RadiansToDegrees(Vector<float> radians);

  /// <summary>Call `Vector.Round(vector)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Round(Vector<double> vector);

  /// <summary>Call `Vector.Round(vector)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Round(Vector<float> vector);

  /// <summary>Call `Vector.Round(vector, mode)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Round(Vector<double> vector, MidpointRounding mode);

  /// <summary>Call `Vector.Round(vector, mode)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Round(Vector<float> vector, MidpointRounding mode);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<byte> ShiftLeft(Vector<byte> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<short> ShiftLeft(Vector<short> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<int> ShiftLeft(Vector<int> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<long> ShiftLeft(Vector<long> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<IntPtr> ShiftLeft(Vector<IntPtr> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<UIntPtr> ShiftLeft(Vector<UIntPtr> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<sbyte> ShiftLeft(Vector<sbyte> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<ushort> ShiftLeft(Vector<ushort> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<uint> ShiftLeft(Vector<uint> value, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector<ulong> ShiftLeft(Vector<ulong> value, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<short> ShiftRightArithmetic(Vector<short> value, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<int> ShiftRightArithmetic(Vector<int> value, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<long> ShiftRightArithmetic(Vector<long> value, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<IntPtr> ShiftRightArithmetic(Vector<IntPtr> value, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<sbyte> ShiftRightArithmetic(Vector<sbyte> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<byte> ShiftRightLogical(Vector<byte> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<short> ShiftRightLogical(Vector<short> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<int> ShiftRightLogical(Vector<int> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<long> ShiftRightLogical(Vector<long> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<IntPtr> ShiftRightLogical(Vector<IntPtr> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<UIntPtr> ShiftRightLogical(Vector<UIntPtr> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<sbyte> ShiftRightLogical(Vector<sbyte> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<ushort> ShiftRightLogical(Vector<ushort> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<uint> ShiftRightLogical(Vector<uint> value, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="value">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector<ulong> ShiftRightLogical(Vector<ulong> value, int shiftCount);

  /// <summary>Call `Vector.Sin(vector)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Sin(Vector<double> vector);

  /// <summary>Call `Vector.Sin(vector)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Sin(Vector<float> vector);

  /// <summary>Call `Vector.SinCos(vector)` to obtain a `ValueTuple&lt;Vector&lt;double&gt;,Vector&lt;double&gt;&gt;` value.</summary>
  public static ValueTuple<Vector<double>,Vector<double>> SinCos(Vector<double> vector);

  /// <summary>Call `Vector.SinCos(vector)` to obtain a `ValueTuple&lt;Vector&lt;float&gt;,Vector&lt;float&gt;&gt;` value.</summary>
  public static ValueTuple<Vector<float>,Vector<float>> SinCos(Vector<float> vector);

  /// <summary>Returns a new vector whose elements are the square roots of a specified vector's elements.</summary>
  /// <param name="value">The source vector.</param>
  /// <returns>The square root vector.</returns>
  public static Vector<T> SquareRoot<T>(Vector<T> value);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void Store<T>(Vector<T> source, T* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  public static void Store(Vector2 source, float* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  public static void Store(Vector3 source, float* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  public static void Store(Vector4 source, float* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreAligned<T>(Vector<T> source, T* destination);

  /// <summary>Stores a vector at the given 8-byte aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.AccessViolationException">`destination` is not 8-byte aligned.</exception>
  public static void StoreAligned(Vector2 source, float* destination);

  /// <summary>Stores a vector at the given 8-byte aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.AccessViolationException">`destination` is not 8-byte aligned.</exception>
  public static void StoreAligned(Vector3 source, float* destination);

  /// <summary>Stores a vector at the given 16-byte aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.AccessViolationException">`destination` is not 16-byte aligned.</exception>
  public static void StoreAligned(Vector4 source, float* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreAlignedNonTemporal<T>(Vector<T> source, T* destination);

  /// <summary>Stores a vector at the given 8-byte aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.AccessViolationException">`destination` is not 8-byte aligned.</exception>
  public static void StoreAlignedNonTemporal(Vector2 source, float* destination);

  /// <summary>Stores a vector at the given 8-byte aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.AccessViolationException">`destination` is not 8-byte aligned.</exception>
  public static void StoreAlignedNonTemporal(Vector3 source, float* destination);

  /// <summary>Stores a vector at the given 16-byte aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.AccessViolationException">`destination` is not 16-byte aligned.</exception>
  public static void StoreAlignedNonTemporal(Vector4 source, float* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector<T> source, ref T destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  public static void StoreUnsafe(Vector2 source, ref float destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  public static void StoreUnsafe(Vector3 source, ref float destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  public static void StoreUnsafe(Vector4 source, ref float destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector<T> source, ref T destination, UIntPtr elementOffset);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  public static void StoreUnsafe(Vector2 source, ref float destination, UIntPtr elementOffset);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  public static void StoreUnsafe(Vector3 source, ref float destination, UIntPtr elementOffset);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  public static void StoreUnsafe(Vector4 source, ref float destination, UIntPtr elementOffset);

  /// <summary>Returns a new vector whose values are the difference between the elements in the second vector and their corresponding elements in the first vector.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The difference vector.</returns>
  public static Vector<T> Subtract<T>(Vector<T> left, Vector<T> right);

  /// <summary>Subtracts two vectors to compute their element-wise saturated difference.</summary>
  /// <param name="left">The vector to from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <returns>The element-wise saturated difference of `left` and `right`.</returns>
  public static Vector<T> SubtractSaturate<T>(Vector<T> left, Vector<T> right);

  /// <summary>Returns the sum of all the elements inside the specified vector.</summary>
  /// <param name="value">A vector containing the objects of type `T` to sum.</param>
  /// <returns>The sum of all elements inside the vector.</returns>
  public static T Sum<T>(Vector<T> value);

  /// <summary>Converts the given vector to a scalar containing the value of the first element.</summary>
  /// <param name="vector">The vector to get the first element from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A scalar `T` containing the value of the first element.</returns>
  public static T ToScalar<T>(Vector<T> vector);

  /// <summary>Call `Vector.ToScalar(vector)` to obtain a `float` value.</summary>
  public static float ToScalar(Vector2 vector);

  /// <summary>Call `Vector.ToScalar(vector)` to obtain a `float` value.</summary>
  public static float ToScalar(Vector3 vector);

  /// <summary>Converts the given vector to a scalar containing the value of the first element.</summary>
  /// <param name="vector">The vector to get the first element from.</param>
  /// <returns>A scalar `T` containing the value of the first element.</returns>
  public static float ToScalar(Vector4 vector);

  /// <summary>Call `Vector.Truncate(vector)` to obtain a `Vector&lt;double&gt;` value.</summary>
  public static Vector<double> Truncate(Vector<double> vector);

  /// <summary>Call `Vector.Truncate(vector)` to obtain a `Vector&lt;float&gt;` value.</summary>
  public static Vector<float> Truncate(Vector<float> vector);

  /// <summary>Widens a `Vector&lt;Byte&gt;` into two `Vector&lt;UInt16&gt;` instances.</summary>
  /// <param name="source">The source vector whose elements are widened into the outputs.</param>
  /// <param name="low">When this method returns, contains the widened result of the lower half of `source`.</param>
  /// <param name="high">When this method returns, contains the widened result of the upper half of `source`.</param>
  public static void Widen(Vector<byte> source, out Vector<ushort> low, out Vector<ushort> high);

  /// <summary>Widens a `Vector&lt;Int16&gt;` into two `Vector&lt;Int32&gt;` instances.</summary>
  /// <param name="source">The source vector whose elements are widened into the outputs.</param>
  /// <param name="low">When this method returns, contains the widened result of the lower half of `source`.</param>
  /// <param name="high">When this method returns, contains the widened result of the upper half of `source`.</param>
  public static void Widen(Vector<short> source, out Vector<int> low, out Vector<int> high);

  /// <summary>Widens a `Vector&lt;Int32&gt;` into two `Vector&lt;Int64&gt;` instances.</summary>
  /// <param name="source">The source vector whose elements are widened into the outputs.</param>
  /// <param name="low">When this method returns, contains the widened result of the lower half of `source`.</param>
  /// <param name="high">When this method returns, contains the widened result of the upper half of `source`.</param>
  public static void Widen(Vector<int> source, out Vector<long> low, out Vector<long> high);

  /// <summary>Widens a `Vector&lt;SByte&gt;` into two `Vector&lt;Int16&gt;` instances.</summary>
  /// <param name="source">The source vector whose elements are widened into the outputs.</param>
  /// <param name="low">When this method returns, contains the widened result of the lower half of `source`.</param>
  /// <param name="high">When this method returns, contains the widened result of the upper half of `source`.</param>
  public static void Widen(Vector<sbyte> source, out Vector<short> low, out Vector<short> high);

  /// <summary>Widens a `Vector&lt;Single&gt;` into two `Vector&lt;Double&gt;` instances.</summary>
  /// <param name="source">The source vector whose elements are widened into the outputs.</param>
  /// <param name="low">When this method returns, contains the widened result of the lower half of `source`.</param>
  /// <param name="high">When this method returns, contains the widened result of the upper half of `source`.</param>
  public static void Widen(Vector<float> source, out Vector<double> low, out Vector<double> high);

  /// <summary>Widens a `Vector&lt;UInt16&gt;` into two `Vector&lt;UInt32&gt;` instances.</summary>
  /// <param name="source">The source vector whose elements are widened into the outputs.</param>
  /// <param name="low">When this method returns, contains the widened result of the lower half of `source`.</param>
  /// <param name="high">When this method returns, contains the widened result of the upper half of `source`.</param>
  public static void Widen(Vector<ushort> source, out Vector<uint> low, out Vector<uint> high);

  /// <summary>Widens a `Vector&lt;UInt32&gt;` into two `Vector&lt;UInt64&gt;` instances.</summary>
  /// <param name="source">The source vector whose elements are widened into the outputs.</param>
  /// <param name="low">When this method returns, contains the widened result of the lower half of `source`.</param>
  /// <param name="high">When this method returns, contains the widened result of the upper half of `source`.</param>
  public static void Widen(Vector<uint> source, out Vector<ulong> low, out Vector<ulong> high);

  /// <summary>Widens the lower half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector<ushort> WidenLower(Vector<byte> source);

  /// <summary>Widens the lower half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector<int> WidenLower(Vector<short> source);

  /// <summary>Widens the lower half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector<long> WidenLower(Vector<int> source);

  /// <summary>Widens the lower half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector<short> WidenLower(Vector<sbyte> source);

  /// <summary>Widens the lower half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector<double> WidenLower(Vector<float> source);

  /// <summary>Widens the lower half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector<uint> WidenLower(Vector<ushort> source);

  /// <summary>Widens the lower half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector<ulong> WidenLower(Vector<uint> source);

  /// <summary>Widens the upper half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector<ushort> WidenUpper(Vector<byte> source);

  /// <summary>Widens the upper half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector<int> WidenUpper(Vector<short> source);

  /// <summary>Widens the upper half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector<long> WidenUpper(Vector<int> source);

  /// <summary>Widens the upper half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector<short> WidenUpper(Vector<sbyte> source);

  /// <summary>Widens the upper half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector<double> WidenUpper(Vector<float> source);

  /// <summary>Widens the upper half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector<uint> WidenUpper(Vector<ushort> source);

  /// <summary>Widens the upper half of a `System.Numerics.Vector` into a `System.Numerics.Vector`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector<ulong> WidenUpper(Vector<uint> source);

  /// <summary>Creates a new `System.Numerics.Vector` with the element at the specified index set to the specified value and the remaining elements set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the remaining elements from.</param>
  /// <param name="index">The index of the element to set.</param>
  /// <param name="value">The value to set the element to.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A `System.Numerics.Vector` with the value of the element at `index` set to `value` and the remaining elements set to the same value as that in `vector`.</returns>
  public static Vector<T> WithElement<T>(Vector<T> vector, int index, T value);

  /// <summary>Call `Vector.WithElement(vector, index, value)` to obtain a `Vector2` value.</summary>
  public static Vector2 WithElement(Vector2 vector, int index, float value);

  /// <summary>Call `Vector.WithElement(vector, index, value)` to obtain a `Vector3` value.</summary>
  public static Vector3 WithElement(Vector3 vector, int index, float value);

  /// <summary>Creates a new `` with the element at the specified index set to the specified value and the remaining elements set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the remaining elements from.</param>
  /// <param name="index">The index of the element to set.</param>
  /// <param name="value">The value to set the element to.</param>
  /// <returns>A `` with the value of the element at `index` set to `value` and the remaining elements set to the same value as that in `vector`.</returns>
  public static Vector4 WithElement(Vector4 vector, int index, float value);

  /// <summary>Returns a new vector by performing a bitwise exclusive Or (`XOr`) operation on each pair of elements in two vectors.</summary>
  /// <param name="left">The first vector.</param>
  /// <param name="right">The second vector.</param>
  /// <returns>The resulting vector.</returns>
  public static Vector<T> Xor<T>(Vector<T> left, Vector<T> right);

  /// <summary>Read the E value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> E { get; }

  /// <summary>Read the Pi value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> Pi { get; }

  /// <summary>Read the Tau value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> Tau { get; }

  /// <summary>Read the Epsilon value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> Epsilon { get; }

  /// <summary>Read the NaN value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> NaN { get; }

  /// <summary>Read the NegativeInfinity value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> NegativeInfinity { get; }

  /// <summary>Read the NegativeZero value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> NegativeZero { get; }

  /// <summary>Read the PositiveInfinity value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> PositiveInfinity { get; }

  /// <summary>Read the NegativeOne value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> NegativeOne { get; }

  /// <summary>Read the SignSequence value for each element of a `Vector&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector<T> SignSequence { get; }
}
