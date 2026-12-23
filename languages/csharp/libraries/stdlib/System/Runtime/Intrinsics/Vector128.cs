using System.Runtime.Intrinsics;

/// <summary>Provides a collection of static methods for creating, manipulating, and otherwise operating on 128-bit vectors.</summary>
public class Vector128 {

  /// <summary>Gets a value that indicates whether 128-bit vector operations are subject to hardware acceleration through JIT intrinsic support.</summary>
  /// <returns>`true` if 128-bit vector operations are subject to hardware acceleration; otherwise, `false`.</returns>
  public static bool IsHardwareAccelerated { get; }

  /// <summary>Computes the absolute value of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its absolute value computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the absolute value of the elements in `vector`.</returns>
  public static Vector128<T> Abs<T>(Vector128<T> vector);

  /// <summary>Adds two vectors to compute their sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The sum of `left` and `right`.</returns>
  public static Vector128<T> Add<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Adds two vectors to compute their element-wise saturated sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The element-wise saturated sum of `left` and `right`.</returns>
  public static Vector128<T> AddSaturate<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Determines if all elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if all elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool All<T>(Vector128<T> vector, T value);

  /// <summary>Determines if all elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if all elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AllWhereAllBitsSet<T>(Vector128<T> vector);

  /// <summary>Computes the bitwise-and of a given vector and the ones complement of another vector.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to that is ones-complemented before being bitwise-and with `left`.</param>
  /// <returns>The bitwise-and of `left` and the ones-complement of `right`.</returns>
  public static Vector128<T> AndNot<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Determines if any elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if any elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool Any<T>(Vector128<T> vector, T value);

  /// <summary>Determines if any elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if any elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AnyWhereAllBitsSet<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.Asin(vector)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Asin(Vector128<double> vector);

  /// <summary>Call `Vector128.Asin(vector)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Asin(Vector128<float> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.Byte`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.Byte`.</returns>
  public static Vector128<byte> AsByte<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.Double`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.Double`.</returns>
  public static Vector128<double> AsDouble<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.Int16`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.Int16`.</returns>
  public static Vector128<short> AsInt16<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.Int32`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.Int32`.</returns>
  public static Vector128<int> AsInt32<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.Int64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.Int64`.</returns>
  public static Vector128<long> AsInt64<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128`.</returns>
  public static Vector128<IntPtr> AsNInt<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128`.</returns>
  public static Vector128<UIntPtr> AsNUInt<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `Vector128&lt;Single&gt;` as a new `System.Numerics.Plane`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Plane`.</returns>
  public static Plane AsPlane(Vector128<float> value);

  /// <summary>Reinterprets a `Vector128&lt;Single&gt;` as a new `System.Numerics.Quaternion`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Quaternion`.</returns>
  public static Quaternion AsQuaternion(Vector128<float> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.SByte`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.SByte`.</returns>
  public static Vector128<sbyte> AsSByte<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.Single`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.Single`.</returns>
  public static Vector128<float> AsSingle<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.UInt16`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.UInt16`.</returns>
  public static Vector128<ushort> AsUInt16<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.UInt32`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.UInt32`.</returns>
  public static Vector128<uint> AsUInt32<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Runtime.Intrinsics.Vector128` of type `System.UInt64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector128` of type `System.UInt64`.</returns>
  public static Vector128<ulong> AsUInt64<T>(Vector128<T> vector);

  /// <summary>Reinterprets a `System.Numerics.Plane` as a new `Vector128&lt;Single&gt;`.</summary>
  /// <param name="value">The plane to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `Vector128&lt;Single&gt;`.</returns>
  public static Vector128<float> AsVector128(Plane value);

  /// <summary>Reinterprets a `System.Numerics.Quaternion` as a new `Vector128&lt;Single&gt;`.</summary>
  /// <param name="value">The quaternion to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `Vector128&lt;Single&gt;`.</returns>
  public static Vector128<float> AsVector128(Quaternion value);

  /// <summary>Reinterprets a `System.Numerics.Vector2` as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Runtime.Intrinsics.Vector128`.</returns>
  public static Vector128<float> AsVector128(Vector2 value);

  /// <summary>Reinterprets a `System.Numerics.Vector3` as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Runtime.Intrinsics.Vector128`.</returns>
  public static Vector128<float> AsVector128(Vector3 value);

  /// <summary>Reinterprets a `System.Numerics.Vector4` as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Runtime.Intrinsics.Vector128`.</returns>
  public static Vector128<float> AsVector128(Vector4 value);

  /// <summary>Reinterprets a `Vector2` as a new `System.Runtime.Intrinsics.Vector128`, leaving the new elements undefined.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `Vector128&lt;Single&gt;`.</returns>
  public static Vector128<float> AsVector128Unsafe(Vector2 value);

  /// <summary>Reinterprets a `Vector3` as a new `System.Runtime.Intrinsics.Vector128`, leaving the new elements undefined.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `Vector128&lt;Single&gt;`.</returns>
  public static Vector128<float> AsVector128Unsafe(Vector3 value);

  /// <summary>Reinterprets a `System.Numerics.Vector` as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Runtime.Intrinsics.Vector128`.</returns>
  public static Vector128<T> AsVector128<T>(Vector<T> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Numerics.Vector2`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector2`.</returns>
  public static Vector2 AsVector2(Vector128<float> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Numerics.Vector3`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector3`.</returns>
  public static Vector3 AsVector3(Vector128<float> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Numerics.Vector4`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector4`.</returns>
  public static Vector4 AsVector4(Vector128<float> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector128` as a new `System.Numerics.Vector`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector`.</returns>
  public static Vector<T> AsVector<T>(Vector128<T> value);

  /// <summary>Call `Vector128.As(vector)` to obtain a `Vector128&lt;TTo&gt;` value.</summary>
  public static Vector128<TTo> As<TFrom,TTo>(Vector128<TFrom> vector);

  /// <summary>Computes the bitwise-and of two vectors.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to bitwise-and with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-and of `left` and `right`.</returns>
  public static Vector128<T> BitwiseAnd<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Computes the bitwise-or of two vectors.</summary>
  /// <param name="left">The vector to bitwise-or with `right`.</param>
  /// <param name="right">The vector to bitwise-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-or of `left` and `right`.</returns>
  public static Vector128<T> BitwiseOr<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector128<double> Ceiling(Vector128<double> vector);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector128<float> Ceiling(Vector128<float> vector);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>The restricted vector.</returns>
  public static Vector128<T> Clamp<T>(Vector128<T> value, Vector128<T> min, Vector128<T> max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>The restricted vector.</returns>
  public static Vector128<T> ClampNative<T>(Vector128<T> value, Vector128<T> min, Vector128<T> max);

  /// <summary>Conditionally selects a value from two vectors on a bitwise basis.</summary>
  /// <param name="condition">The mask that is used to select a value from `left` or `right`.</param>
  /// <param name="left">The vector that is selected when the corresponding bit in `condition` is one.</param>
  /// <param name="right">The vector that is selected when the corresponding bit in `condition` is zero.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `condition`, `left`, and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose bits come from `left` or `right` based on the value of `condition`.</returns>
  public static Vector128<T> ConditionalSelect<T>(Vector128<T> condition, Vector128<T> left, Vector128<T> right);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<double> ConvertToDouble(Vector128<long> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<double> ConvertToDouble(Vector128<ulong> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<int> ConvertToInt32(Vector128<float> vector);

  /// <summary>Converts a `Vector128&lt;Single&gt;` to a `Vector128&lt;Int32&gt;` platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<int> ConvertToInt32Native(Vector128<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<long> ConvertToInt64(Vector128<double> vector);

  /// <summary>Converts a `Vector128&lt;Double&gt;` to a `Vector128&lt;Int64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<long> ConvertToInt64Native(Vector128<double> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<float> ConvertToSingle(Vector128<int> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<float> ConvertToSingle(Vector128<uint> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<uint> ConvertToUInt32(Vector128<float> vector);

  /// <summary>Converts a `Vector128&lt;Single&gt;` to a `Vector128&lt;UInt32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<uint> ConvertToUInt32Native(Vector128<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector128` to a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<ulong> ConvertToUInt64(Vector128<double> vector);

  /// <summary>Converts a `Vector128&lt;Double&gt;` to a `Vector128&lt;UInt64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector128<ulong> ConvertToUInt64Native(Vector128<double> vector);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector128<T> CopySign<T>(Vector128<T> value, Vector128<T> sign);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector128` to a given span.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The span to which the `vector` is copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector128<T> vector, Span<T> destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector128` to a given array.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector128<T> vector, T[] destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector128` to a given array starting at the specified index.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <param name="startIndex">The starting index of `destination` to which `vector` will be copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is negative or greater than the length of `destination`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector128<T> vector, T[] destination, int startIndex);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector128<double> Cos(Vector128<double> vector);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector128<float> Cos(Vector128<float> vector);

  /// <summary>Determines the number of elements in a vector that are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The number of elements in `vector` that are equal to `value`.</returns>
  public static int Count<T>(Vector128<T> vector, T value);

  /// <summary>Determines the number of elements in a vector that have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The number of elements in `vector` that have all their bits set.</returns>
  public static int CountWhereAllBitsSet<T>(Vector128<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<byte> Create(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <param name="e8">The value that element 8 will be initialized to.</param>
  /// <param name="e9">The value that element 9 will be initialized to.</param>
  /// <param name="e10">The value that element 10 will be initialized to.</param>
  /// <param name="e11">The value that element 11 will be initialized to.</param>
  /// <param name="e12">The value that element 12 will be initialized to.</param>
  /// <param name="e13">The value that element 13 will be initialized to.</param>
  /// <param name="e14">The value that element 14 will be initialized to.</param>
  /// <param name="e15">The value that element 15 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<byte> Create(byte e0, byte e1, byte e2, byte e3, byte e4, byte e5, byte e6, byte e7, byte e8, byte e9, byte e10, byte e11, byte e12, byte e13, byte e14, byte e15);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<double> Create(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<double> Create(double e0, double e1);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<short> Create(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<short> Create(short e0, short e1, short e2, short e3, short e4, short e5, short e6, short e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<int> Create(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<int> Create(int e0, int e1, int e2, int e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<long> Create(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<long> Create(long e0, long e1);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<IntPtr> Create(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<UIntPtr> Create(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<byte> Create(Vector64<byte> lower, Vector64<byte> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<double> Create(Vector64<double> lower, Vector64<double> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<short> Create(Vector64<short> lower, Vector64<short> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<int> Create(Vector64<int> lower, Vector64<int> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<long> Create(Vector64<long> lower, Vector64<long> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<IntPtr> Create(Vector64<IntPtr> lower, Vector64<IntPtr> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<UIntPtr> Create(Vector64<UIntPtr> lower, Vector64<UIntPtr> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<sbyte> Create(Vector64<sbyte> lower, Vector64<sbyte> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<float> Create(Vector64<float> lower, Vector64<float> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<ushort> Create(Vector64<ushort> lower, Vector64<ushort> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<uint> Create(Vector64<uint> lower, Vector64<uint> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<ulong> Create(Vector64<ulong> lower, Vector64<ulong> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<sbyte> Create(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <param name="e8">The value that element 8 will be initialized to.</param>
  /// <param name="e9">The value that element 9 will be initialized to.</param>
  /// <param name="e10">The value that element 10 will be initialized to.</param>
  /// <param name="e11">The value that element 11 will be initialized to.</param>
  /// <param name="e12">The value that element 12 will be initialized to.</param>
  /// <param name="e13">The value that element 13 will be initialized to.</param>
  /// <param name="e14">The value that element 14 will be initialized to.</param>
  /// <param name="e15">The value that element 15 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<sbyte> Create(sbyte e0, sbyte e1, sbyte e2, sbyte e3, sbyte e4, sbyte e5, sbyte e6, sbyte e7, sbyte e8, sbyte e9, sbyte e10, sbyte e11, sbyte e12, sbyte e13, sbyte e14, sbyte e15);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<float> Create(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<float> Create(float e0, float e1, float e2, float e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<ushort> Create(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<ushort> Create(ushort e0, ushort e1, ushort e2, ushort e3, ushort e4, ushort e5, ushort e6, ushort e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<uint> Create(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<uint> Create(uint e0, uint e1, uint e2, uint e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<ulong> Create(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with each element initialized to corresponding specified value.</returns>
  public static Vector128<ulong> Create(ulong e0, ulong e1);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<byte> CreateScalar(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<double> CreateScalar(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<short> CreateScalar(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<int> CreateScalar(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<long> CreateScalar(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<IntPtr> CreateScalar(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<UIntPtr> CreateScalar(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<sbyte> CreateScalar(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<float> CreateScalar(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<ushort> CreateScalar(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<uint> CreateScalar(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<ulong> CreateScalar(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector128<T> CreateScalar<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<byte> CreateScalarUnsafe(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<double> CreateScalarUnsafe(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<short> CreateScalarUnsafe(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<int> CreateScalarUnsafe(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<long> CreateScalarUnsafe(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<IntPtr> CreateScalarUnsafe(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<UIntPtr> CreateScalarUnsafe(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<sbyte> CreateScalarUnsafe(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<float> CreateScalarUnsafe(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<ushort> CreateScalarUnsafe(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<uint> CreateScalarUnsafe(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<ulong> CreateScalarUnsafe(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector128<T> CreateScalarUnsafe<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance where the elements begin at a specified value and which are spaced apart according to another specified value.</summary>
  /// <param name="start">The value that element 0 will be initialized to.</param>
  /// <param name="step">The value that indicates how far apart each element should be from the previous.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` instance with the first element initialized to `start` and each subsequent element initialized to the value of the previous element plus `step`.</returns>
  public static Vector128<T> CreateSequence<T>(T start, T step);

  /// <summary>Call `Vector128.CreateGeometricSequence(initial, multiplier)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> CreateGeometricSequence<T>(T initial, T multiplier);

  /// <summary>Call `Vector128.CreateAlternatingSequence(even, odd)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> CreateAlternatingSequence<T>(T even, T odd);

  /// <summary>Call `Vector128.CreateHarmonicSequence(start, step)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> CreateHarmonicSequence<T>(T start, T step);

  /// <summary>Call `Vector128.ZipLower(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> ZipLower<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.ZipUpper(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> ZipUpper<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.Zip(left, right)` to obtain a `ValueTuple&lt;Vector128&lt;T&gt;,Vector128&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector128<T>,Vector128<T>> Zip<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.UnzipEven(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> UnzipEven<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.UnzipOdd(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> UnzipOdd<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.Unzip(left, right)` to obtain a `ValueTuple&lt;Vector128&lt;T&gt;,Vector128&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector128<T>,Vector128<T>> Unzip<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.ConcatLowerLower(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> ConcatLowerLower<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.ConcatUpperLower(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> ConcatUpperLower<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.ConcatUpperUpper(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> ConcatUpperUpper<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.ConcatLowerUpper(left, right)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> ConcatLowerUpper<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Call `Vector128.Reverse(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> Reverse<T>(Vector128<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` from a given readonly span.</summary>
  /// <param name="values">The readonly span from which the vector is created.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with its elements set to the first `System.Runtime.Intrinsics.Vector128.Count` elements from `values`.</returns>
  public static Vector128<T> Create<T>(ReadOnlySpan<T> values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with the lower and upper 64-bits initialized to a specified value.</summary>
  /// <param name="value">The value that the lower and upper 64-bits will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with the lower and upper 64-bits initialized to `value`.</returns>
  public static Vector128<T> Create<T>(Vector64<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance from two `System.Runtime.Intrinsics.Vector64` instances.</summary>
  /// <param name="lower">The value that the lower 64-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 64-bits will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `lower` and `upper` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` initialized from `lower` and `upper`.</returns>
  public static Vector128<T> Create<T>(Vector64<T> lower, Vector64<T> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with all elements initialized to `value`.</returns>
  public static Vector128<T> Create<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with its elements set to the first `System.Runtime.Intrinsics.Vector128.Count` elements from `values`.</returns>
  public static Vector128<T> Create<T>(T[] values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <param name="index">The index in `values` at which to being reading elements.</param>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values`, starting from `index`, is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with its elements set to the first `System.Runtime.Intrinsics.Vector128.Count` elements from `values`.</returns>
  public static Vector128<T> Create<T>(T[] values, int index);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector128<double> DegreesToRadians(Vector128<double> degrees);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector128<float> DegreesToRadians(Vector128<float> degrees);

  /// <summary>Divides two vectors to compute their quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The vector that will divide `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector128<T> Divide<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Divides a vector by a scalar to compute the per-element quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The scalar that will divide `left`.</param>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector128<T> Divide<T>(Vector128<T> left, T right);

  /// <summary>Computes the dot product of two vectors.</summary>
  /// <param name="left">The vector that will be dotted with `right`.</param>
  /// <param name="right">The vector that will be dotted with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The dot product of `left` and `right`.</returns>
  public static T Dot<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if all elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were equal to the corresponding element in `right`.</returns>
  public static bool EqualsAll<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if any elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was equal to the corresponding element in `right`.</returns>
  public static bool EqualsAny<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if they are equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `left` and `right` were equal.</returns>
  public static Vector128<T> Equals<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector128<double> Exp(Vector128<double> vector);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector128<float> Exp(Vector128<float> vector);

  /// <summary>Extracts the most significant bit from each element in a vector.</summary>
  /// <param name="vector">The vector whose elements should have their most significant bit extracted.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The packed most significant bits extracted from the elements in `vector`.</returns>
  public static uint ExtractMostSignificantBits<T>(Vector128<T> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector128<double> Floor(Vector128<double> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector128<float> Floor(Vector128<float> vector);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector128<double> FusedMultiplyAdd(Vector128<double> left, Vector128<double> right, Vector128<double> addend);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector128<float> FusedMultiplyAdd(Vector128<float> left, Vector128<float> right, Vector128<float> addend);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The value of the element at `index`.</returns>
  public static T GetElement<T>(Vector128<T> vector, int index);

  /// <summary>Gets the value of the lower 64-bits as a new `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to get the lower 64-bits from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the lower 64-bits as a new `System.Runtime.Intrinsics.Vector64`.</returns>
  public static Vector64<T> GetLower<T>(Vector128<T> vector);

  /// <summary>Gets the value of the upper 64-bits as a new `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to get the upper 64-bits from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the upper 64-bits as a new `System.Runtime.Intrinsics.Vector64`.</returns>
  public static Vector64<T> GetUpper<T>(Vector128<T> vector);

  /// <summary>Compares two vectors to determine if all elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAll<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAny<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if all elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAll<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAny<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine which is greater or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater or equal.</returns>
  public static Vector128<T> GreaterThanOrEqual<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine which is greater on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater.</returns>
  public static Vector128<T> GreaterThan<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector128<double> Hypot(Vector128<double> x, Vector128<double> y);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector128<float> Hypot(Vector128<float> x, Vector128<float> y);

  /// <summary>Determines the index of the first element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The index into `vector` representing the first element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOf<T>(Vector128<T> vector, T value);

  /// <summary>Determines the index of the first element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The index into `vector` representing the first element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOfWhereAllBitsSet<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsEvenInteger(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsEvenInteger<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsFinite(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsFinite<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsInfinity(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsInfinity<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsInteger(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsInteger<T>(Vector128<T> vector);

  /// <summary>Determines which elements in a vector are NaN.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were NaN.</returns>
  public static Vector128<T> IsNaN<T>(Vector128<T> vector);

  /// <summary>Determines which elements in a vector represents negative real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were negative.</returns>
  public static Vector128<T> IsNegative<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsNegativeInfinity(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsNegativeInfinity<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsNormal(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsNormal<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsOddInteger(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsOddInteger<T>(Vector128<T> vector);

  /// <summary>Determines which elements in a vector represents positive real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive.</returns>
  public static Vector128<T> IsPositive<T>(Vector128<T> vector);

  /// <summary>Determines which elements in a vector are positive infinity.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive infinity.</returns>
  public static Vector128<T> IsPositiveInfinity<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.IsSubnormal(vector)` to obtain a `Vector128&lt;T&gt;` value.</summary>
  public static Vector128<T> IsSubnormal<T>(Vector128<T> vector);

  /// <summary>Determines which elements in a vector are zero.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were zero.</returns>
  public static Vector128<T> IsZero<T>(Vector128<T> vector);

  /// <summary>Determines the index of the last element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The index into `vector` representing the last element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOf<T>(Vector128<T> vector, T value);

  /// <summary>Determines the index of the last element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The index into `vector` representing the last element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOfWhereAllBitsSet<T>(Vector128<T> vector);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector128<double> Lerp(Vector128<double> x, Vector128<double> y, Vector128<double> amount);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector128<float> Lerp(Vector128<float> x, Vector128<float> y, Vector128<float> amount);

  /// <summary>Compares two vectors to determine if all elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than the corresponding element in `right`.</returns>
  public static bool LessThanAll<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if any elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than the corresponding element in `right`.</returns>
  public static bool LessThanAny<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if all elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAll<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine if any elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAny<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine which is less or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less or equal.</returns>
  public static Vector128<T> LessThanOrEqual<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to determine which is less on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less.</returns>
  public static Vector128<T> LessThan<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector128<T> Load<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector128<T> LoadAligned<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector128<T> LoadAlignedNonTemporal<T>(T* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector128<T> LoadUnsafe<T>(in T source);

  /// <summary>Loads a vector from the given source and element offset.</summary>
  /// <param name="source">The source to which `elementOffset` will be added before loading the vector.</param>
  /// <param name="elementOffset">The element offset from `source` from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source` plus `elementOffset`.</returns>
  public static Vector128<T> LoadUnsafe<T>(in T source, UIntPtr elementOffset);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector128<double> Log(Vector128<double> vector);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector128<float> Log(Vector128<float> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector128<double> Log2(Vector128<double> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector128<float> Log2(Vector128<float> vector);

  /// <summary>Computes the maximum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the maximum of the corresponding elements in `left` and `right`.</returns>
  public static Vector128<T> Max<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MaxMagnitude<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MaxMagnitudeNumber<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MaxNative<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MaxNumber<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Computes the minimum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the minimum of the corresponding elements in `left` and `right`.</returns>
  public static Vector128<T> Min<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MinMagnitude<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MinMagnitudeNumber<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MinNative<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector128<T> MinNumber<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Multiplies two vectors to compute their element-wise product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The element-wise product of `left` and `right`.</returns>
  public static Vector128<T> Multiply<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The scalar to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector128<T> Multiply<T>(Vector128<T> left, T right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The scalar to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector128<T> Multiply<T>(T left, Vector128<T> right);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector128<double> MultiplyAddEstimate(Vector128<double> left, Vector128<double> right, Vector128<double> addend);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector128<float> MultiplyAddEstimate(Vector128<float> left, Vector128<float> right, Vector128<float> addend);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector128` instances into one `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector128<float> Narrow(Vector128<double> lower, Vector128<double> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector128` instances into one `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector128<sbyte> Narrow(Vector128<short> lower, Vector128<short> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector128` instances into one `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector128<short> Narrow(Vector128<int> lower, Vector128<int> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector128` instances into one `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector128<int> Narrow(Vector128<long> lower, Vector128<long> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector128` instances into one `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector128<byte> Narrow(Vector128<ushort> lower, Vector128<ushort> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector128` instances into one `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector128<ushort> Narrow(Vector128<uint> lower, Vector128<uint> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector128` instances into one `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector128<uint> Narrow(Vector128<ulong> lower, Vector128<ulong> upper);

  /// <summary>Narrows two vector of `System.Double` instances into one vector of `System.Single` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `System.Single` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector128<float> NarrowWithSaturation(Vector128<double> lower, Vector128<double> upper);

  /// <summary>Narrows two vector of `System.Int16` instances into one vector of `System.SByte` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `System.SByte` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector128<sbyte> NarrowWithSaturation(Vector128<short> lower, Vector128<short> upper);

  /// <summary>Narrows two vector of `System.Int32` instances into one vector of `System.Int16` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `System.Int16` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector128<short> NarrowWithSaturation(Vector128<int> lower, Vector128<int> upper);

  /// <summary>Narrows two vector of `System.Int64` instances into one vector of `System.Int32` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `System.Int32` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector128<int> NarrowWithSaturation(Vector128<long> lower, Vector128<long> upper);

  /// <summary>Narrows two vector of `System.UInt16` instances into one vector of `System.Byte` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `System.Byte` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector128<byte> NarrowWithSaturation(Vector128<ushort> lower, Vector128<ushort> upper);

  /// <summary>Narrows two vector of `System.UInt32` instances into one vector of `System.UInt16` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `System.UInt16` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector128<ushort> NarrowWithSaturation(Vector128<uint> lower, Vector128<uint> upper);

  /// <summary>Narrows two vector of `System.UInt64` instances into one vector of `System.UInt32` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `System.UInt32` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector128<uint> NarrowWithSaturation(Vector128<ulong> lower, Vector128<ulong> upper);

  /// <summary>Negates a vector.</summary>
  /// <param name="vector">The vector to negate.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the negation of the corresponding elements in `vector`.</returns>
  public static Vector128<T> Negate<T>(Vector128<T> vector);

  /// <summary>Determines if no elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if no elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool None<T>(Vector128<T> vector, T value);

  /// <summary>Determines if no elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if no elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool NoneWhereAllBitsSet<T>(Vector128<T> vector);

  /// <summary>Computes the ones-complement of a vector.</summary>
  /// <param name="vector">The vector whose ones-complement is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the ones-complement of the corresponding elements in `vector`.</returns>
  public static Vector128<T> OnesComplement<T>(Vector128<T> vector);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector128<double> RadiansToDegrees(Vector128<double> radians);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector128<float> RadiansToDegrees(Vector128<float> radians);

  /// <summary>Call `Vector128.Round(vector)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Round(Vector128<double> vector);

  /// <summary>Call `Vector128.Round(vector)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Round(Vector128<float> vector);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector128<double> Round(Vector128<double> vector, MidpointRounding mode);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector128<float> Round(Vector128<float> vector, MidpointRounding mode);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<byte> ShiftLeft(Vector128<byte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<short> ShiftLeft(Vector128<short> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<int> ShiftLeft(Vector128<int> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<long> ShiftLeft(Vector128<long> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<IntPtr> ShiftLeft(Vector128<IntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<UIntPtr> ShiftLeft(Vector128<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<sbyte> ShiftLeft(Vector128<sbyte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<ushort> ShiftLeft(Vector128<ushort> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<uint> ShiftLeft(Vector128<uint> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector128<ulong> ShiftLeft(Vector128<ulong> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<short> ShiftRightArithmetic(Vector128<short> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<int> ShiftRightArithmetic(Vector128<int> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<long> ShiftRightArithmetic(Vector128<long> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<IntPtr> ShiftRightArithmetic(Vector128<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<sbyte> ShiftRightArithmetic(Vector128<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<byte> ShiftRightLogical(Vector128<byte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<short> ShiftRightLogical(Vector128<short> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<int> ShiftRightLogical(Vector128<int> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<long> ShiftRightLogical(Vector128<long> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<IntPtr> ShiftRightLogical(Vector128<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<UIntPtr> ShiftRightLogical(Vector128<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<sbyte> ShiftRightLogical(Vector128<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<ushort> ShiftRightLogical(Vector128<ushort> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<uint> ShiftRightLogical(Vector128<uint> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector128<ulong> ShiftRightLogical(Vector128<ulong> vector, int shiftCount);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<byte> Shuffle(Vector128<byte> vector, Vector128<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<double> Shuffle(Vector128<double> vector, Vector128<long> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<short> Shuffle(Vector128<short> vector, Vector128<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<int> Shuffle(Vector128<int> vector, Vector128<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<long> Shuffle(Vector128<long> vector, Vector128<long> indices);

  /// <summary>Call `Vector128.Shuffle(vector, indices)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> Shuffle(Vector128<IntPtr> vector, Vector128<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<sbyte> Shuffle(Vector128<sbyte> vector, Vector128<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<float> Shuffle(Vector128<float> vector, Vector128<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<ushort> Shuffle(Vector128<ushort> vector, Vector128<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<uint> Shuffle(Vector128<uint> vector, Vector128<uint> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<ulong> Shuffle(Vector128<ulong> vector, Vector128<ulong> indices);

  /// <summary>Call `Vector128.Shuffle(vector, indices)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> Shuffle(Vector128<UIntPtr> vector, Vector128<UIntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<byte> ShuffleNative(Vector128<byte> vector, Vector128<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<double> ShuffleNative(Vector128<double> vector, Vector128<long> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<short> ShuffleNative(Vector128<short> vector, Vector128<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<int> ShuffleNative(Vector128<int> vector, Vector128<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<long> ShuffleNative(Vector128<long> vector, Vector128<long> indices);

  /// <summary>Call `Vector128.ShuffleNative(vector, indices)` to obtain a `Vector128&lt;IntPtr&gt;` value.</summary>
  public static Vector128<IntPtr> ShuffleNative(Vector128<IntPtr> vector, Vector128<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<sbyte> ShuffleNative(Vector128<sbyte> vector, Vector128<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<float> ShuffleNative(Vector128<float> vector, Vector128<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<ushort> ShuffleNative(Vector128<ushort> vector, Vector128<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<uint> ShuffleNative(Vector128<uint> vector, Vector128<uint> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector128<ulong> ShuffleNative(Vector128<ulong> vector, Vector128<ulong> indices);

  /// <summary>Call `Vector128.ShuffleNative(vector, indices)` to obtain a `Vector128&lt;UIntPtr&gt;` value.</summary>
  public static Vector128<UIntPtr> ShuffleNative(Vector128<UIntPtr> vector, Vector128<UIntPtr> indices);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector128<double> Sin(Vector128<double> vector);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector128<float> Sin(Vector128<float> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector128<double>,Vector128<double>> SinCos(Vector128<double> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector128<float>,Vector128<float>> SinCos(Vector128<float> vector);

  /// <summary>Computes the square root of a vector on a per-element basis.</summary>
  /// <param name="vector">The vector whose square root is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the square root of the corresponding elements in `vector`.</returns>
  public static Vector128<T> Sqrt<T>(Vector128<T> vector);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void Store<T>(Vector128<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreAligned<T>(Vector128<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreAlignedNonTemporal<T>(Vector128<T> source, T* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector128<T> source, ref T destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector128<T> source, ref T destination, UIntPtr elementOffset);

  /// <summary>Subtracts two vectors to compute their difference.</summary>
  /// <param name="left">The vector from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The difference of `left` and `right`.</returns>
  public static Vector128<T> Subtract<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Subtracts two vectors to compute their element-wise saturated difference.</summary>
  /// <param name="left">The vector to from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The element-wise saturated difference of `left` and `right`.</returns>
  public static Vector128<T> SubtractSaturate<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Computes the sum of all elements in a vector.</summary>
  /// <param name="vector">The vector whose elements will be summed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The sum of all elements in `vector`.</returns>
  public static T Sum<T>(Vector128<T> vector);

  /// <summary>Converts the given vector to a scalar containing the value of the first element.</summary>
  /// <param name="vector">The vector to get the first element from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A scalar `T` containing the value of the first element.</returns>
  public static T ToScalar<T>(Vector128<T> vector);

  /// <summary>Converts the given vector to a new `System.Runtime.Intrinsics.Vector256` with the lower 128-bits set to the value of the given vector and the upper 128-bits left uninitialized.</summary>
  /// <param name="vector">The vector to extend.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with the lower 128-bits set to the value of `vector` and the upper 128-bits left uninitialized.</returns>
  public static Vector256<T> ToVector256Unsafe<T>(Vector128<T> vector);

  /// <summary>Converts the given vector to a new `System.Runtime.Intrinsics.Vector256` with the lower 128-bits set to the value of the given vector and the upper 128-bits initialized to zero.</summary>
  /// <param name="vector">The vector to extend.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with the lower 128-bits set to the value of `vector` and the upper 128-bits initialized to zero.</returns>
  public static Vector256<T> ToVector256<T>(Vector128<T> vector);

  /// <summary>Call `Vector128.Truncate(vector)` to obtain a `Vector128&lt;double&gt;` value.</summary>
  public static Vector128<double> Truncate(Vector128<double> vector);

  /// <summary>Call `Vector128.Truncate(vector)` to obtain a `Vector128&lt;float&gt;` value.</summary>
  public static Vector128<float> Truncate(Vector128<float> vector);

  /// <summary>Tries to copy a `System.Numerics.Vector` to a given span.</summary>
  /// <param name="vector">The vector to copy.</param>
  /// <param name="destination">The span to which `destination` is copied.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  /// <returns>`true` if `vector` was succesfully copied to `destination`; otherwise, `false` if the length of `destination` is less than `System.Runtime.Intrinsics.Vector128.Count`.</returns>
  public static bool TryCopyTo<T>(Vector128<T> vector, Span<T> destination);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector128` into two `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector128<ushort>,Vector128<ushort>> Widen(Vector128<byte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector128` into two `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector128<int>,Vector128<int>> Widen(Vector128<short> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector128` into two `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector128<long>,Vector128<long>> Widen(Vector128<int> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector128` into two `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector128<short>,Vector128<short>> Widen(Vector128<sbyte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector128` into two `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector128<double>,Vector128<double>> Widen(Vector128<float> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector128` into two `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector128<uint>,Vector128<uint>> Widen(Vector128<ushort> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector128` into two `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector128<ulong>,Vector128<ulong>> Widen(Vector128<uint> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector128<ushort> WidenLower(Vector128<byte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector128<int> WidenLower(Vector128<short> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector128<long> WidenLower(Vector128<int> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector128<short> WidenLower(Vector128<sbyte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector128<double> WidenLower(Vector128<float> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector128<uint> WidenLower(Vector128<ushort> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector128<ulong> WidenLower(Vector128<uint> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector128<ushort> WidenUpper(Vector128<byte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector128<int> WidenUpper(Vector128<short> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector128<long> WidenUpper(Vector128<int> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector128<short> WidenUpper(Vector128<sbyte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector128<double> WidenUpper(Vector128<float> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector128<uint> WidenUpper(Vector128<ushort> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector128` into a `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector128<ulong> WidenUpper(Vector128<uint> source);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` with the element at the specified index set to the specified value and the remaining elements set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the remaining elements from.</param>
  /// <param name="index">The index of the element to set.</param>
  /// <param name="value">The value to set the element to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>A `System.Runtime.Intrinsics.Vector128` with the value of the element at `index` set to `value` and the remaining elements set to the same value as that in `vector`.</returns>
  public static Vector128<T> WithElement<T>(Vector128<T> vector, int index, T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` with the lower 64-bits set to the specified value and the upper 64-bits set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the upper 64-bits from.</param>
  /// <param name="value">The value of the lower 64-bits as a `System.Runtime.Intrinsics.Vector64`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with the lower 64-bits set to the specified value and the upper 64-bits set to the same value as that in `vector`.</returns>
  public static Vector128<T> WithLower<T>(Vector128<T> vector, Vector64<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector128` with the upper 64-bits set to the specified value and the lower 64-bits set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the lower 64-bits from.</param>
  /// <param name="value">The upper 64-bits.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with the upper 64-bits set to the specified value and the lower 64-bits set to those in `vector`.</returns>
  public static Vector128<T> WithUpper<T>(Vector128<T> vector, Vector64<T> value);

  /// <summary>Computes the exclusive-or of two vectors.</summary>
  /// <param name="left">The vector to exclusive-or with `right`.</param>
  /// <param name="right">The vector to exclusive-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The exclusive-or of `left` and `right`.</returns>
  public static Vector128<T> Xor<T>(Vector128<T> left, Vector128<T> right);

  /// <summary>Read the E value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> E { get; }

  /// <summary>Read the Pi value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> Pi { get; }

  /// <summary>Read the Tau value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> Tau { get; }

  /// <summary>Read the Epsilon value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> Epsilon { get; }

  /// <summary>Read the NaN value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> NaN { get; }

  /// <summary>Read the NegativeInfinity value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> NegativeInfinity { get; }

  /// <summary>Read the NegativeZero value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> NegativeZero { get; }

  /// <summary>Read the PositiveInfinity value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> PositiveInfinity { get; }

  /// <summary>Read the NegativeOne value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> NegativeOne { get; }

  /// <summary>Read the SignSequence value for each element of a `Vector128&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector128<T> SignSequence { get; }
}
