using System.Runtime.Intrinsics;

/// <summary>Provides a collection of static methods for creating, manipulating, and otherwise operating on 256-bit vectors.</summary>
public class Vector256 {

  /// <summary>Gets a value that indicates whether 256-bit vector operations are subject to hardware acceleration through JIT intrinsic support.</summary>
  /// <returns>`true` if 256-bit vector operations are subject to hardware acceleration; otherwise, `false`.</returns>
  public static bool IsHardwareAccelerated { get; }

  /// <summary>Computes the absolute value of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its absolute value computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the absolute value of the elements in `vector`.</returns>
  public static Vector256<T> Abs<T>(Vector256<T> vector);

  /// <summary>Adds two vectors to compute their sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The sum of `left` and `right`.</returns>
  public static Vector256<T> Add<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Adds two vectors to compute their element-wise saturated sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <returns>The element-wise saturated sum of `left` and `right`.</returns>
  public static Vector256<T> AddSaturate<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Determines if all elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if all elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool All<T>(Vector256<T> vector, T value);

  /// <summary>Determines if all elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if all elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AllWhereAllBitsSet<T>(Vector256<T> vector);

  /// <summary>Computes the bitwise-and of a given vector and the ones complement of another vector.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to that is ones-complemented before being bitwise-and with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-and of `left` and the ones-complement of `right`.</returns>
  public static Vector256<T> AndNot<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Determines if any elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if any elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool Any<T>(Vector256<T> vector, T value);

  /// <summary>Determines if any elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if any elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AnyWhereAllBitsSet<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.Asin(vector)` to obtain a `Vector256&lt;double&gt;` value.</summary>
  public static Vector256<double> Asin(Vector256<double> vector);

  /// <summary>Call `Vector256.Asin(vector)` to obtain a `Vector256&lt;float&gt;` value.</summary>
  public static Vector256<float> Asin(Vector256<float> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.Byte`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.Byte`.</returns>
  public static Vector256<byte> AsByte<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.Double`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.Double`.</returns>
  public static Vector256<double> AsDouble<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.Int16`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.Int16`.</returns>
  public static Vector256<short> AsInt16<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.Int32`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.Int32`.</returns>
  public static Vector256<int> AsInt32<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.Int64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.Int64`.</returns>
  public static Vector256<long> AsInt64<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256`.</returns>
  public static Vector256<IntPtr> AsNInt<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256`.</returns>
  public static Vector256<UIntPtr> AsNUInt<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.SByte`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.SByte`.</returns>
  public static Vector256<sbyte> AsSByte<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.Single`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.Single`.</returns>
  public static Vector256<float> AsSingle<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.UInt16`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.UInt16`.</returns>
  public static Vector256<ushort> AsUInt16<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.UInt32`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.UInt32`.</returns>
  public static Vector256<uint> AsUInt32<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Runtime.Intrinsics.Vector256` of type `System.UInt64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector256` of type `System.UInt64`.</returns>
  public static Vector256<ulong> AsUInt64<T>(Vector256<T> vector);

  /// <summary>Reinterprets a `System.Numerics.Vector` as a new `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Runtime.Intrinsics.Vector256`.</returns>
  public static Vector256<T> AsVector256<T>(Vector<T> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector256` as a new `System.Numerics.Vector`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector`.</returns>
  public static Vector<T> AsVector<T>(Vector256<T> value);

  /// <summary>Call `Vector256.As(vector)` to obtain a `Vector256&lt;TTo&gt;` value.</summary>
  public static Vector256<TTo> As<TFrom,TTo>(Vector256<TFrom> vector);

  /// <summary>Computes the bitwise-and of two vectors.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to bitwise-and with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-and of `left` and `right`.</returns>
  public static Vector256<T> BitwiseAnd<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Computes the bitwise-or of two vectors.</summary>
  /// <param name="left">The vector to bitwise-or with `right`.</param>
  /// <param name="right">The vector to bitwise-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-or of `left` and `right`.</returns>
  public static Vector256<T> BitwiseOr<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector256<double> Ceiling(Vector256<double> vector);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector256<float> Ceiling(Vector256<float> vector);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>The restricted vector.</returns>
  public static Vector256<T> Clamp<T>(Vector256<T> value, Vector256<T> min, Vector256<T> max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector256<T> ClampNative<T>(Vector256<T> value, Vector256<T> min, Vector256<T> max);

  /// <summary>Conditionally selects a value from two vectors on a bitwise basis.</summary>
  /// <param name="condition">The mask that is used to select a value from `left` or `right`.</param>
  /// <param name="left">The vector that is selected when the corresponding bit in `condition` is one.</param>
  /// <param name="right">The vector that is selected when the corresponding bit in `condition` is zero.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `condition`, `left`, and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose bits come from `left` or `right` based on the value of `condition`.</returns>
  public static Vector256<T> ConditionalSelect<T>(Vector256<T> condition, Vector256<T> left, Vector256<T> right);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<double> ConvertToDouble(Vector256<long> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<double> ConvertToDouble(Vector256<ulong> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<int> ConvertToInt32(Vector256<float> vector);

  /// <summary>Converts a `Vector256&lt;Single&gt;` to a `Vector256&lt;Int32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<int> ConvertToInt32Native(Vector256<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<long> ConvertToInt64(Vector256<double> vector);

  /// <summary>Converts a `Vector256&lt;Double&gt;` to a `Vector256&lt;Int64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<long> ConvertToInt64Native(Vector256<double> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<float> ConvertToSingle(Vector256<int> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<float> ConvertToSingle(Vector256<uint> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<uint> ConvertToUInt32(Vector256<float> vector);

  /// <summary>Converts a `Vector256&lt;Single&gt;` to a `Vector256&lt;UInt32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<uint> ConvertToUInt32Native(Vector256<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector256` to a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<ulong> ConvertToUInt64(Vector256<double> vector);

  /// <summary>Converts a `Vector256&lt;Double&gt;` to a `Vector256&lt;UInt64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector256<ulong> ConvertToUInt64Native(Vector256<double> vector);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector256<T> CopySign<T>(Vector256<T> value, Vector256<T> sign);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector256` to a given span.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The span to which the `vector` is copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector256.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector256<T> vector, Span<T> destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector256` to a given array.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector256.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector256<T> vector, T[] destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector256` to a given array starting at the specified index.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <param name="startIndex">The starting index of `destination` to which `vector` will be copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector256.Count`.</exception>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is negative or greater than the length of `destination`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector256<T> vector, T[] destination, int startIndex);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector256<double> Cos(Vector256<double> vector);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector256<float> Cos(Vector256<float> vector);

  /// <summary>Determines the number of elements in a vector that are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The number of elements in `vector` that are equal to `value`.</returns>
  public static int Count<T>(Vector256<T> vector, T value);

  /// <summary>Determines the number of elements in a vector that have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The number of elements in `vector` that have all their bits set.</returns>
  public static int CountWhereAllBitsSet<T>(Vector256<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<byte> Create(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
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
  /// <param name="e16">The value that element 16 will be initialized to.</param>
  /// <param name="e17">The value that element 17 will be initialized to.</param>
  /// <param name="e18">The value that element 18 will be initialized to.</param>
  /// <param name="e19">The value that element 19 will be initialized to.</param>
  /// <param name="e20">The value that element 20 will be initialized to.</param>
  /// <param name="e21">The value that element 21 will be initialized to.</param>
  /// <param name="e22">The value that element 22 will be initialized to.</param>
  /// <param name="e23">The value that element 23 will be initialized to.</param>
  /// <param name="e24">The value that element 24 will be initialized to.</param>
  /// <param name="e25">The value that element 25 will be initialized to.</param>
  /// <param name="e26">The value that element 26 will be initialized to.</param>
  /// <param name="e27">The value that element 27 will be initialized to.</param>
  /// <param name="e28">The value that element 28 will be initialized to.</param>
  /// <param name="e29">The value that element 29 will be initialized to.</param>
  /// <param name="e30">The value that element 30 will be initialized to.</param>
  /// <param name="e31">The value that element 31 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<byte> Create(byte e0, byte e1, byte e2, byte e3, byte e4, byte e5, byte e6, byte e7, byte e8, byte e9, byte e10, byte e11, byte e12, byte e13, byte e14, byte e15, byte e16, byte e17, byte e18, byte e19, byte e20, byte e21, byte e22, byte e23, byte e24, byte e25, byte e26, byte e27, byte e28, byte e29, byte e30, byte e31);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<double> Create(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<double> Create(double e0, double e1, double e2, double e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<short> Create(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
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
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<short> Create(short e0, short e1, short e2, short e3, short e4, short e5, short e6, short e7, short e8, short e9, short e10, short e11, short e12, short e13, short e14, short e15);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<int> Create(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<int> Create(int e0, int e1, int e2, int e3, int e4, int e5, int e6, int e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<long> Create(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<long> Create(long e0, long e1, long e2, long e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with all elements initialized to `value`.</returns>
  public static Vector256<IntPtr> Create(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with all elements initialized to `value`.</returns>
  public static Vector256<UIntPtr> Create(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<byte> Create(Vector128<byte> lower, Vector128<byte> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<double> Create(Vector128<double> lower, Vector128<double> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<short> Create(Vector128<short> lower, Vector128<short> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<int> Create(Vector128<int> lower, Vector128<int> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<long> Create(Vector128<long> lower, Vector128<long> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` initialized from `lower` and `upper`.</returns>
  public static Vector256<IntPtr> Create(Vector128<IntPtr> lower, Vector128<IntPtr> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128-bits will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` initialized from `lower` and `upper`.</returns>
  public static Vector256<UIntPtr> Create(Vector128<UIntPtr> lower, Vector128<UIntPtr> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<sbyte> Create(Vector128<sbyte> lower, Vector128<sbyte> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<float> Create(Vector128<float> lower, Vector128<float> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<ushort> Create(Vector128<ushort> lower, Vector128<ushort> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<uint> Create(Vector128<uint> lower, Vector128<uint> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128 bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128 bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector256<ulong> Create(Vector128<ulong> lower, Vector128<ulong> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<sbyte> Create(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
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
  /// <param name="e16">The value that element 16 will be initialized to.</param>
  /// <param name="e17">The value that element 17 will be initialized to.</param>
  /// <param name="e18">The value that element 18 will be initialized to.</param>
  /// <param name="e19">The value that element 19 will be initialized to.</param>
  /// <param name="e20">The value that element 20 will be initialized to.</param>
  /// <param name="e21">The value that element 21 will be initialized to.</param>
  /// <param name="e22">The value that element 22 will be initialized to.</param>
  /// <param name="e23">The value that element 23 will be initialized to.</param>
  /// <param name="e24">The value that element 24 will be initialized to.</param>
  /// <param name="e25">The value that element 25 will be initialized to.</param>
  /// <param name="e26">The value that element 26 will be initialized to.</param>
  /// <param name="e27">The value that element 27 will be initialized to.</param>
  /// <param name="e28">The value that element 28 will be initialized to.</param>
  /// <param name="e29">The value that element 29 will be initialized to.</param>
  /// <param name="e30">The value that element 30 will be initialized to.</param>
  /// <param name="e31">The value that element 31 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<sbyte> Create(sbyte e0, sbyte e1, sbyte e2, sbyte e3, sbyte e4, sbyte e5, sbyte e6, sbyte e7, sbyte e8, sbyte e9, sbyte e10, sbyte e11, sbyte e12, sbyte e13, sbyte e14, sbyte e15, sbyte e16, sbyte e17, sbyte e18, sbyte e19, sbyte e20, sbyte e21, sbyte e22, sbyte e23, sbyte e24, sbyte e25, sbyte e26, sbyte e27, sbyte e28, sbyte e29, sbyte e30, sbyte e31);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<float> Create(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<float> Create(float e0, float e1, float e2, float e3, float e4, float e5, float e6, float e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<ushort> Create(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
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
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<ushort> Create(ushort e0, ushort e1, ushort e2, ushort e3, ushort e4, ushort e5, ushort e6, ushort e7, ushort e8, ushort e9, ushort e10, ushort e11, ushort e12, ushort e13, ushort e14, ushort e15);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<uint> Create(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<uint> Create(uint e0, uint e1, uint e2, uint e3, uint e4, uint e5, uint e6, uint e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector256<ulong> Create(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector256<ulong> Create(ulong e0, ulong e1, ulong e2, ulong e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<byte> CreateScalar(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<double> CreateScalar(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<short> CreateScalar(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<int> CreateScalar(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<long> CreateScalar(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<IntPtr> CreateScalar(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<UIntPtr> CreateScalar(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<sbyte> CreateScalar(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<float> CreateScalar(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<ushort> CreateScalar(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<uint> CreateScalar(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<ulong> CreateScalar(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector256<T> CreateScalar<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<byte> CreateScalarUnsafe(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<double> CreateScalarUnsafe(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<short> CreateScalarUnsafe(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<int> CreateScalarUnsafe(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<long> CreateScalarUnsafe(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<IntPtr> CreateScalarUnsafe(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<UIntPtr> CreateScalarUnsafe(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<sbyte> CreateScalarUnsafe(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<float> CreateScalarUnsafe(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<ushort> CreateScalarUnsafe(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<uint> CreateScalarUnsafe(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new vector instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<ulong> CreateScalarUnsafe(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector256<T> CreateScalarUnsafe<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance where the elements begin at a specified value and which are spaced apart according to another specified value.</summary>
  /// <param name="start">The value that element 0 will be initialized to.</param>
  /// <param name="step">The value that indicates how far apart each element should be from the previous.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` instance with the first element initialized to `start` and each subsequent element initialized to the value of the previous element plus `step`.</returns>
  public static Vector256<T> CreateSequence<T>(T start, T step);

  /// <summary>Call `Vector256.CreateGeometricSequence(initial, multiplier)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> CreateGeometricSequence<T>(T initial, T multiplier);

  /// <summary>Call `Vector256.CreateAlternatingSequence(even, odd)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> CreateAlternatingSequence<T>(T even, T odd);

  /// <summary>Call `Vector256.CreateHarmonicSequence(start, step)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> CreateHarmonicSequence<T>(T start, T step);

  /// <summary>Call `Vector256.ZipLower(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> ZipLower<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.ZipUpper(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> ZipUpper<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.Zip(left, right)` to obtain a `ValueTuple&lt;Vector256&lt;T&gt;,Vector256&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector256<T>,Vector256<T>> Zip<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.UnzipEven(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> UnzipEven<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.UnzipOdd(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> UnzipOdd<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.Unzip(left, right)` to obtain a `ValueTuple&lt;Vector256&lt;T&gt;,Vector256&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector256<T>,Vector256<T>> Unzip<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.ConcatLowerLower(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> ConcatLowerLower<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.ConcatUpperLower(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> ConcatUpperLower<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.ConcatUpperUpper(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> ConcatUpperUpper<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.ConcatLowerUpper(left, right)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> ConcatLowerUpper<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Call `Vector256.Reverse(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> Reverse<T>(Vector256<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` from a given readonly span.</summary>
  /// <param name="values">The readonly span from which the vector is created.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector256.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with its elements set to the first `System.Runtime.Intrinsics.Vector256.Count` elements from `values`.</returns>
  public static Vector256<T> Create<T>(ReadOnlySpan<T> values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all 64-bit parts initialized to a specified value.</summary>
  /// <param name="value">The value that the 64-bit parts will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with the 64-bit parts initialized to `value`.</returns>
  public static Vector256<T> Create<T>(Vector64<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with the lower and upper 128-bits initialized to a specified value.</summary>
  /// <param name="value">The value that the lower and upper 128-bits will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with the lower and upper 128-bits initialized to `value`.</returns>
  public static Vector256<T> Create<T>(Vector128<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance from two `System.Runtime.Intrinsics.Vector128` instances.</summary>
  /// <param name="lower">The value that the lower 128-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 128-bits will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `lower` and `upper` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` initialized from `lower` and `upper`.</returns>
  public static Vector256<T> Create<T>(Vector128<T> lower, Vector128<T> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with all elements initialized to `value`.</returns>
  public static Vector256<T> Create<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector256.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with its elements set to the first `System.Runtime.Intrinsics.Vector256.Count` elements from `values`.</returns>
  public static Vector256<T> Create<T>(T[] values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <param name="index">The index in `values` at which to being reading elements.</param>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values`, starting from `index`, is less than `System.Runtime.Intrinsics.Vector256.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector256` with its elements set to the first `System.Runtime.Intrinsics.Vector128.Count` elements from `values`.</returns>
  public static Vector256<T> Create<T>(T[] values, int index);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector256<double> DegreesToRadians(Vector256<double> degrees);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector256<float> DegreesToRadians(Vector256<float> degrees);

  /// <summary>Divides two vectors to compute their quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The vector that will divide `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector256<T> Divide<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Divides a vector by a scalar to compute the per-element quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The scalar that will divide `left`.</param>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector256<T> Divide<T>(Vector256<T> left, T right);

  /// <summary>Computes the dot product of two vectors.</summary>
  /// <param name="left">The vector that will be dotted with `right`.</param>
  /// <param name="right">The vector that will be dotted with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The dot product of `left` and `right`.</returns>
  public static T Dot<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if all elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were equal to the corresponding element in `right`.</returns>
  public static bool EqualsAll<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if any elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was equal to the corresponding element in `right`.</returns>
  public static bool EqualsAny<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if they are equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `left` and `right` were equal.</returns>
  public static Vector256<T> Equals<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector256<double> Exp(Vector256<double> vector);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector256<float> Exp(Vector256<float> vector);

  /// <summary>Extracts the most significant bit from each element in a vector.</summary>
  /// <param name="vector">The vector whose elements should have their most significant bit extracted.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The packed most significant bits extracted from the elements in `vector`.</returns>
  public static uint ExtractMostSignificantBits<T>(Vector256<T> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector256<double> Floor(Vector256<double> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector256<float> Floor(Vector256<float> vector);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector256<double> FusedMultiplyAdd(Vector256<double> left, Vector256<double> right, Vector256<double> addend);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector256<float> FusedMultiplyAdd(Vector256<float> left, Vector256<float> right, Vector256<float> addend);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The value of the element at `index`.</returns>
  public static T GetElement<T>(Vector256<T> vector, int index);

  /// <summary>Gets the value of the lower 128 bits as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to get the lower 128 bits from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the lower 128 bits as a new vector.</returns>
  public static Vector128<T> GetLower<T>(Vector256<T> vector);

  /// <summary>Gets the value of the upper 128 bits as a new `System.Runtime.Intrinsics.Vector128`.</summary>
  /// <param name="vector">The vector to get the upper 128 bits from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the upper 128 bits as a new vector.</returns>
  public static Vector128<T> GetUpper<T>(Vector256<T> vector);

  /// <summary>Compares two vectors to determine if all elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAll<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAny<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if all elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAll<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAny<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine which is greater or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater or equal.</returns>
  public static Vector256<T> GreaterThanOrEqual<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine which is greater on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater.</returns>
  public static Vector256<T> GreaterThan<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector256<double> Hypot(Vector256<double> x, Vector256<double> y);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector256<float> Hypot(Vector256<float> x, Vector256<float> y);

  /// <summary>Determines the index of the first element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The index into `vector` representing the first element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOf<T>(Vector256<T> vector, T value);

  /// <summary>Determines the index of the first element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The index into `vector` representing the first element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOfWhereAllBitsSet<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsEvenInteger(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsEvenInteger<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsFinite(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsFinite<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsInfinity(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsInfinity<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsInteger(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsInteger<T>(Vector256<T> vector);

  /// <summary>Determines which elements in a vector are NaN.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were NaN.</returns>
  public static Vector256<T> IsNaN<T>(Vector256<T> vector);

  /// <summary>Determines which elements in a vector represents negative real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were negative.</returns>
  public static Vector256<T> IsNegative<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsNegativeInfinity(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsNegativeInfinity<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsNormal(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsNormal<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsOddInteger(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsOddInteger<T>(Vector256<T> vector);

  /// <summary>Determines which elements in a vector represents positive real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive.</returns>
  public static Vector256<T> IsPositive<T>(Vector256<T> vector);

  /// <summary>Determines which elements in a vector are positive infinity.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive infinity.</returns>
  public static Vector256<T> IsPositiveInfinity<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.IsSubnormal(vector)` to obtain a `Vector256&lt;T&gt;` value.</summary>
  public static Vector256<T> IsSubnormal<T>(Vector256<T> vector);

  /// <summary>Determines which elements in a vector are zero.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were zero.</returns>
  public static Vector256<T> IsZero<T>(Vector256<T> vector);

  /// <summary>Determines the index of the last element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The index into `vector` representing the last element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOf<T>(Vector256<T> vector, T value);

  /// <summary>Determines the index of the last element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The index into `vector` representing the last element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOfWhereAllBitsSet<T>(Vector256<T> vector);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector256<double> Lerp(Vector256<double> x, Vector256<double> y, Vector256<double> amount);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector256<float> Lerp(Vector256<float> x, Vector256<float> y, Vector256<float> amount);

  /// <summary>Compares two vectors to determine if all elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than the corresponding element in `right`.</returns>
  public static bool LessThanAll<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if any elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than the corresponding element in `right`.</returns>
  public static bool LessThanAny<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if all elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAll<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine if any elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAny<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine which is less or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less or equal.</returns>
  public static Vector256<T> LessThanOrEqual<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to determine which is less on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less.</returns>
  public static Vector256<T> LessThan<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector256<T> Load<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector256<T> LoadAligned<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector256<T> LoadAlignedNonTemporal<T>(T* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector256<T> LoadUnsafe<T>(in T source);

  /// <summary>Loads a vector from the given source and element offset.</summary>
  /// <param name="source">The source to which `elementOffset` will be added before loading the vector.</param>
  /// <param name="elementOffset">The element offset from `source` from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source` plus `elementOffset`.</returns>
  public static Vector256<T> LoadUnsafe<T>(in T source, UIntPtr elementOffset);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector256<double> Log(Vector256<double> vector);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector256<float> Log(Vector256<float> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector256<double> Log2(Vector256<double> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector256<float> Log2(Vector256<float> vector);

  /// <summary>Computes the maximum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the maximum of the corresponding elements in `left` and `right`.</returns>
  public static Vector256<T> Max<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MaxMagnitude<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MaxMagnitudeNumber<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MaxNative<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MaxNumber<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Computes the minimum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the minimum of the corresponding elements in `left` and `right`.</returns>
  public static Vector256<T> Min<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MinMagnitude<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MinMagnitudeNumber<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MinNative<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector256<T> MinNumber<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Multiplies two vectors to compute their element-wise product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The element-wise product of `left` and `right`.</returns>
  public static Vector256<T> Multiply<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The scalar to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector256<T> Multiply<T>(Vector256<T> left, T right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The scalar to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector256<T> Multiply<T>(T left, Vector256<T> right);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector256<double> MultiplyAddEstimate(Vector256<double> left, Vector256<double> right, Vector256<double> addend);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector256<float> MultiplyAddEstimate(Vector256<float> left, Vector256<float> right, Vector256<float> addend);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector256` instances into one `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector256` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector256<float> Narrow(Vector256<double> lower, Vector256<double> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector256` instances into one `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector256` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector256<sbyte> Narrow(Vector256<short> lower, Vector256<short> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector256` instances into one `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector256` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector256<short> Narrow(Vector256<int> lower, Vector256<int> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector256` instances into one `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector256` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector256<int> Narrow(Vector256<long> lower, Vector256<long> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector256` instances into one `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector256` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector256<byte> Narrow(Vector256<ushort> lower, Vector256<ushort> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector256` instances into one `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector256` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector256<ushort> Narrow(Vector256<uint> lower, Vector256<uint> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector256` instances into one `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector256` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector256<uint> Narrow(Vector256<ulong> lower, Vector256<ulong> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector256<float> NarrowWithSaturation(Vector256<double> lower, Vector256<double> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector256<sbyte> NarrowWithSaturation(Vector256<short> lower, Vector256<short> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector256<short> NarrowWithSaturation(Vector256<int> lower, Vector256<int> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector256<int> NarrowWithSaturation(Vector256<long> lower, Vector256<long> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector256<byte> NarrowWithSaturation(Vector256<ushort> lower, Vector256<ushort> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector256<ushort> NarrowWithSaturation(Vector256<uint> lower, Vector256<uint> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector256<uint> NarrowWithSaturation(Vector256<ulong> lower, Vector256<ulong> upper);

  /// <summary>Negates a vector.</summary>
  /// <param name="vector">The vector to negate.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the negation of the corresponding elements in `vector`.</returns>
  public static Vector256<T> Negate<T>(Vector256<T> vector);

  /// <summary>Determines if no elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if no elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool None<T>(Vector256<T> vector, T value);

  /// <summary>Determines if no elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if no elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool NoneWhereAllBitsSet<T>(Vector256<T> vector);

  /// <summary>Computes the ones-complement of a vector.</summary>
  /// <param name="vector">The vector whose ones-complement is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the ones-complement of the corresponding elements in `vector`.</returns>
  public static Vector256<T> OnesComplement<T>(Vector256<T> vector);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector256<double> RadiansToDegrees(Vector256<double> radians);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector256<float> RadiansToDegrees(Vector256<float> radians);

  /// <summary>Call `Vector256.Round(vector)` to obtain a `Vector256&lt;double&gt;` value.</summary>
  public static Vector256<double> Round(Vector256<double> vector);

  /// <summary>Call `Vector256.Round(vector)` to obtain a `Vector256&lt;float&gt;` value.</summary>
  public static Vector256<float> Round(Vector256<float> vector);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector256<double> Round(Vector256<double> vector, MidpointRounding mode);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector256<float> Round(Vector256<float> vector, MidpointRounding mode);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<byte> ShiftLeft(Vector256<byte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<short> ShiftLeft(Vector256<short> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<int> ShiftLeft(Vector256<int> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<long> ShiftLeft(Vector256<long> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<IntPtr> ShiftLeft(Vector256<IntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<UIntPtr> ShiftLeft(Vector256<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<sbyte> ShiftLeft(Vector256<sbyte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<ushort> ShiftLeft(Vector256<ushort> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<uint> ShiftLeft(Vector256<uint> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector256<ulong> ShiftLeft(Vector256<ulong> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<short> ShiftRightArithmetic(Vector256<short> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<int> ShiftRightArithmetic(Vector256<int> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<long> ShiftRightArithmetic(Vector256<long> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<IntPtr> ShiftRightArithmetic(Vector256<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<sbyte> ShiftRightArithmetic(Vector256<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<byte> ShiftRightLogical(Vector256<byte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<short> ShiftRightLogical(Vector256<short> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<int> ShiftRightLogical(Vector256<int> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<long> ShiftRightLogical(Vector256<long> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<IntPtr> ShiftRightLogical(Vector256<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<UIntPtr> ShiftRightLogical(Vector256<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<sbyte> ShiftRightLogical(Vector256<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<ushort> ShiftRightLogical(Vector256<ushort> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<uint> ShiftRightLogical(Vector256<uint> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector256<ulong> ShiftRightLogical(Vector256<ulong> vector, int shiftCount);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<byte> Shuffle(Vector256<byte> vector, Vector256<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<double> Shuffle(Vector256<double> vector, Vector256<long> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<short> Shuffle(Vector256<short> vector, Vector256<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<int> Shuffle(Vector256<int> vector, Vector256<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<long> Shuffle(Vector256<long> vector, Vector256<long> indices);

  /// <summary>Call `Vector256.Shuffle(vector, indices)` to obtain a `Vector256&lt;IntPtr&gt;` value.</summary>
  public static Vector256<IntPtr> Shuffle(Vector256<IntPtr> vector, Vector256<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<sbyte> Shuffle(Vector256<sbyte> vector, Vector256<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<float> Shuffle(Vector256<float> vector, Vector256<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<ushort> Shuffle(Vector256<ushort> vector, Vector256<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<uint> Shuffle(Vector256<uint> vector, Vector256<uint> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<ulong> Shuffle(Vector256<ulong> vector, Vector256<ulong> indices);

  /// <summary>Call `Vector256.Shuffle(vector, indices)` to obtain a `Vector256&lt;UIntPtr&gt;` value.</summary>
  public static Vector256<UIntPtr> Shuffle(Vector256<UIntPtr> vector, Vector256<UIntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices. Behavior is platform-dependent for out-of-range indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<byte> ShuffleNative(Vector256<byte> vector, Vector256<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<double> ShuffleNative(Vector256<double> vector, Vector256<long> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<short> ShuffleNative(Vector256<short> vector, Vector256<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<int> ShuffleNative(Vector256<int> vector, Vector256<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<long> ShuffleNative(Vector256<long> vector, Vector256<long> indices);

  /// <summary>Call `Vector256.ShuffleNative(vector, indices)` to obtain a `Vector256&lt;IntPtr&gt;` value.</summary>
  public static Vector256<IntPtr> ShuffleNative(Vector256<IntPtr> vector, Vector256<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices. Behavior is platform-dependent for out-of-range indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<sbyte> ShuffleNative(Vector256<sbyte> vector, Vector256<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<float> ShuffleNative(Vector256<float> vector, Vector256<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<ushort> ShuffleNative(Vector256<ushort> vector, Vector256<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<uint> ShuffleNative(Vector256<uint> vector, Vector256<uint> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector256<ulong> ShuffleNative(Vector256<ulong> vector, Vector256<ulong> indices);

  /// <summary>Call `Vector256.ShuffleNative(vector, indices)` to obtain a `Vector256&lt;UIntPtr&gt;` value.</summary>
  public static Vector256<UIntPtr> ShuffleNative(Vector256<UIntPtr> vector, Vector256<UIntPtr> indices);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector256<double> Sin(Vector256<double> vector);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector256<float> Sin(Vector256<float> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector256<double>,Vector256<double>> SinCos(Vector256<double> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector256<float>,Vector256<float>> SinCos(Vector256<float> vector);

  /// <summary>Computes the square root of a vector on a per-element basis.</summary>
  /// <param name="vector">The vector whose square root is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the square root of the corresponding elements in `vector`.</returns>
  public static Vector256<T> Sqrt<T>(Vector256<T> vector);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void Store<T>(Vector256<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreAligned<T>(Vector256<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreAlignedNonTemporal<T>(Vector256<T> source, T* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector256<T> source, ref T destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector256<T> source, ref T destination, UIntPtr elementOffset);

  /// <summary>Subtracts two vectors to compute their difference.</summary>
  /// <param name="left">The vector from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The difference of `left` and `right`.</returns>
  public static Vector256<T> Subtract<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Subtracts two vectors to compute their element-wise saturated difference.</summary>
  /// <param name="left">The vector to from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <returns>The element-wise saturated difference of `left` and `right`.</returns>
  public static Vector256<T> SubtractSaturate<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Computes the sum of all elements in a vector.</summary>
  /// <param name="vector">The vector whose elements will be summed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The sum of all elements in `vector`.</returns>
  public static T Sum<T>(Vector256<T> vector);

  /// <summary>Converts the given vector to a scalar containing the value of the first element.</summary>
  /// <param name="vector">The vector to get the first element from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A scalar that contains the value of the first element.</returns>
  public static T ToScalar<T>(Vector256<T> vector);

  /// <summary>Converts the given vector to a new `System.Runtime.Intrinsics.Vector512` with the lower 256-bits set to the value of the given vector and the upper 256-bits left uninitialized.</summary>
  /// <param name="vector">The vector to extend.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` with the lower 256-bits set to the value of `vector` and the upper 256-bits left uninitialized.</returns>
  public static Vector512<T> ToVector512Unsafe<T>(Vector256<T> vector);

  /// <summary>Converts the given vector to a new `System.Runtime.Intrinsics.Vector512` with the lower 256-bits set to the value of the given vector and the upper 256-bits initialized to zero.</summary>
  /// <param name="vector">The vector to extend.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` with the lower 256-bits set to the value of `vector` and the upper 256-bits initialized to zero.</returns>
  public static Vector512<T> ToVector512<T>(Vector256<T> vector);

  /// <summary>Call `Vector256.Truncate(vector)` to obtain a `Vector256&lt;double&gt;` value.</summary>
  public static Vector256<double> Truncate(Vector256<double> vector);

  /// <summary>Call `Vector256.Truncate(vector)` to obtain a `Vector256&lt;float&gt;` value.</summary>
  public static Vector256<float> Truncate(Vector256<float> vector);

  /// <summary>Tries to copy a `System.Numerics.Vector` to a given span.</summary>
  /// <param name="vector">The vector to copy.</param>
  /// <param name="destination">The span to which `destination` is copied.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  /// <returns>`true` if `vector` was succesfully copied to `destination`; otherwise, `false` if the length of `destination` is less than `System.Runtime.Intrinsics.Vector256.Count`.</returns>
  public static bool TryCopyTo<T>(Vector256<T> vector, Span<T> destination);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector256` into two `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector256<ushort>,Vector256<ushort>> Widen(Vector256<byte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector256` into two `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector256<int>,Vector256<int>> Widen(Vector256<short> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector256` into two `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector256<long>,Vector256<long>> Widen(Vector256<int> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector256` into two `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector256<short>,Vector256<short>> Widen(Vector256<sbyte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector256` into two `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector256<double>,Vector256<double>> Widen(Vector256<float> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector256` into two `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector256<uint>,Vector256<uint>> Widen(Vector256<ushort> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector256` into two `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector256<ulong>,Vector256<ulong>> Widen(Vector256<uint> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector256<ushort> WidenLower(Vector256<byte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector256<int> WidenLower(Vector256<short> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector256<long> WidenLower(Vector256<int> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector256<short> WidenLower(Vector256<sbyte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector256<double> WidenLower(Vector256<float> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector256<uint> WidenLower(Vector256<ushort> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector256<ulong> WidenLower(Vector256<uint> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector256<ushort> WidenUpper(Vector256<byte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector256<int> WidenUpper(Vector256<short> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector256<long> WidenUpper(Vector256<int> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector256<short> WidenUpper(Vector256<sbyte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector256<double> WidenUpper(Vector256<float> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector256<uint> WidenUpper(Vector256<ushort> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector256` into a `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector256<ulong> WidenUpper(Vector256<uint> source);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` with the element at the specified index set to the specified value and the remaining elements set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the remaining elements from.</param>
  /// <param name="index">The index of the element to set.</param>
  /// <param name="value">The value to set the element to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>A vector with the value of the element at `index` set to `value` and the remaining elements set to the same value as that in `vector`.</returns>
  public static Vector256<T> WithElement<T>(Vector256<T> vector, int index, T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` with the lower 128 bits set to the specified value and the upper 128 bits set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the upper 128 bits from.</param>
  /// <param name="value">The lower 128 bits.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new vector with the lower 128 bits set to the specified value and the upper 128 bits set to the same value as that in `vector`.</returns>
  public static Vector256<T> WithLower<T>(Vector256<T> vector, Vector128<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector256` with the upper 128 bits set to the specified value and the lower 128 bits set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the lower 128 bits from.</param>
  /// <param name="value">The upper 128 bits.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new vector with the upper 128 bits set to the specified value and the lower 128 bits set to the same value as that in `vector`.</returns>
  public static Vector256<T> WithUpper<T>(Vector256<T> vector, Vector128<T> value);

  /// <summary>Computes the exclusive-or of two vectors.</summary>
  /// <param name="left">The vector to exclusive-or with `right`.</param>
  /// <param name="right">The vector to exclusive-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The exclusive-or of `left` and `right`.</returns>
  public static Vector256<T> Xor<T>(Vector256<T> left, Vector256<T> right);

  /// <summary>Read the E value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> E { get; }

  /// <summary>Read the Pi value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> Pi { get; }

  /// <summary>Read the Tau value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> Tau { get; }

  /// <summary>Read the Epsilon value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> Epsilon { get; }

  /// <summary>Read the NaN value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> NaN { get; }

  /// <summary>Read the NegativeInfinity value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> NegativeInfinity { get; }

  /// <summary>Read the NegativeZero value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> NegativeZero { get; }

  /// <summary>Read the PositiveInfinity value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> PositiveInfinity { get; }

  /// <summary>Read the NegativeOne value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> NegativeOne { get; }

  /// <summary>Read the SignSequence value for each element of a `Vector256&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector256<T> SignSequence { get; }
}
