using System.Runtime.Intrinsics;

/// <summary>Provides a collection of static methods for creating, manipulating, and otherwise operating on 64-bit vectors.</summary>
public class Vector64 {

  /// <summary>Gets a value that indicates whether 64-bit vector operations are subject to hardware acceleration through JIT intrinsic support.</summary>
  /// <returns>`true` if 64-bit vector operations are subject to hardware acceleration; otherwise, `false`.</returns>
  public static bool IsHardwareAccelerated { get; }

  /// <summary>Computes the absolute value of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its absolute value computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the absolute value of the elements in `vector`.</returns>
  public static Vector64<T> Abs<T>(Vector64<T> vector);

  /// <summary>Adds two vectors to compute their sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The sum of `left` and `right`.</returns>
  public static Vector64<T> Add<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Adds two vectors to compute their element-wise saturated sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <returns>The element-wise saturated sum of `left` and `right`.</returns>
  public static Vector64<T> AddSaturate<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Determines if all elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `value` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool All<T>(Vector64<T> vector, T value);

  /// <summary>Determines if all elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector`(`T`) is not supported.</exception>
  /// <returns>`true` if all elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AllWhereAllBitsSet<T>(Vector64<T> vector);

  /// <summary>Computes the bitwise-and of a given vector and the ones complement of another vector.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to that is ones-complemented before being bitwise-and with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-and of `left` and the ones-complement of `right`.</returns>
  public static Vector64<T> AndNot<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Determines if any elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `value` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool Any<T>(Vector64<T> vector, T value);

  /// <summary>Determines if any elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector`(`T`) is not supported.</exception>
  /// <returns>`true` if any elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AnyWhereAllBitsSet<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.Asin(vector)` to obtain a `Vector64&lt;double&gt;` value.</summary>
  public static Vector64<double> Asin(Vector64<double> vector);

  /// <summary>Call `Vector64.Asin(vector)` to obtain a `Vector64&lt;float&gt;` value.</summary>
  public static Vector64<float> Asin(Vector64<float> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.Byte`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.Byte`.</returns>
  public static Vector64<byte> AsByte<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.Double`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.Double`.</returns>
  public static Vector64<double> AsDouble<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.Int16`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.Int16`.</returns>
  public static Vector64<short> AsInt16<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.Int32`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.Int32`.</returns>
  public static Vector64<int> AsInt32<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.Int64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.Int64`.</returns>
  public static Vector64<long> AsInt64<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64`.</returns>
  public static Vector64<IntPtr> AsNInt<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64`.</returns>
  public static Vector64<UIntPtr> AsNUInt<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.SByte`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.SByte`.</returns>
  public static Vector64<sbyte> AsSByte<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.Single`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.Single`.</returns>
  public static Vector64<float> AsSingle<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.UInt16`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.UInt16`.</returns>
  public static Vector64<ushort> AsUInt16<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.UInt32`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.UInt32`.</returns>
  public static Vector64<uint> AsUInt32<T>(Vector64<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector64` as a new `System.Runtime.Intrinsics.Vector64` of type `System.UInt64`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector64` of type `System.UInt64`.</returns>
  public static Vector64<ulong> AsUInt64<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.As(vector)` to obtain a `Vector64&lt;TTo&gt;` value.</summary>
  public static Vector64<TTo> As<TFrom,TTo>(Vector64<TFrom> vector);

  /// <summary>Computes the bitwise-and of two vectors.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to bitwise-and with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-and of `left` and `right`.</returns>
  public static Vector64<T> BitwiseAnd<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Computes the bitwise-or of two vectors.</summary>
  /// <param name="left">The vector to bitwise-or with `right`.</param>
  /// <param name="right">The vector to bitwise-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-or of `left` and `right`.</returns>
  public static Vector64<T> BitwiseOr<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector64<double> Ceiling(Vector64<double> vector);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector64<float> Ceiling(Vector64<float> vector);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>The restricted vector.</returns>
  public static Vector64<T> Clamp<T>(Vector64<T> value, Vector64<T> min, Vector64<T> max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector64<T> ClampNative<T>(Vector64<T> value, Vector64<T> min, Vector64<T> max);

  /// <summary>Conditionally selects a value from two vectors on a bitwise basis.</summary>
  /// <param name="condition">The mask that is used to select a value from `left` or `right`.</param>
  /// <param name="left">The vector that is selected when the corresponding bit in `condition` is one.</param>
  /// <param name="right">The vector that is selected when the corresponding bit in `condition` is zero.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `condition`, `left`, and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose bits come from `left` or `right` based on the value of `condition`.</returns>
  public static Vector64<T> ConditionalSelect<T>(Vector64<T> condition, Vector64<T> left, Vector64<T> right);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<double> ConvertToDouble(Vector64<long> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<double> ConvertToDouble(Vector64<ulong> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<int> ConvertToInt32(Vector64<float> vector);

  /// <summary>Converts a `Vector64&lt;Single&gt;` to a `Vector64&lt;Int32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<int> ConvertToInt32Native(Vector64<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<long> ConvertToInt64(Vector64<double> vector);

  /// <summary>Converts a `Vector64&lt;Double&gt;` to a `Vector64&lt;Int64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<long> ConvertToInt64Native(Vector64<double> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<float> ConvertToSingle(Vector64<int> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<float> ConvertToSingle(Vector64<uint> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<uint> ConvertToUInt32(Vector64<float> vector);

  /// <summary>Converts a `Vector64&lt;Single&gt;` to a `Vector64&lt;UInt32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<uint> ConvertToUInt32Native(Vector64<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector64` to a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<ulong> ConvertToUInt64(Vector64<double> vector);

  /// <summary>Converts a `Vector64&lt;Double&gt;` to a `Vector64&lt;UInt64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector64<ulong> ConvertToUInt64Native(Vector64<double> vector);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector64<T> CopySign<T>(Vector64<T> value, Vector64<T> sign);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector64` to a given span.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The span to which `vector` is copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector64.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector64<T> vector, Span<T> destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector64` to a given array.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector64.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector64<T> vector, T[] destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector64` to a given array starting at the specified index.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <param name="startIndex">The starting index of `destination` to which `vector` will be copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector64.Count`.</exception>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is negative or greater than the length of `destination`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector64<T> vector, T[] destination, int startIndex);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector64<double> Cos(Vector64<double> vector);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector64<float> Cos(Vector64<float> vector);

  /// <summary>Determines the number of elements in a vector that are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `value` (`T`) is not supported.</exception>
  /// <returns>The number of elements in `vector` that are equal to `value`.</returns>
  public static int Count<T>(Vector64<T> vector, T value);

  /// <summary>Determines the number of elements in a vector that have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The number of elements in `vector` that have all their bits set.</returns>
  public static int CountWhereAllBitsSet<T>(Vector64<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<byte> Create(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with each element initialized to corresponding specified value.</returns>
  public static Vector64<byte> Create(byte e0, byte e1, byte e2, byte e3, byte e4, byte e5, byte e6, byte e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<double> Create(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<short> Create(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with each element initialized to corresponding specified value.</returns>
  public static Vector64<short> Create(short e0, short e1, short e2, short e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<int> Create(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with each element initialized to corresponding specified value.</returns>
  public static Vector64<int> Create(int e0, int e1);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<long> Create(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<IntPtr> Create(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<UIntPtr> Create(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<sbyte> Create(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with each element initialized to corresponding specified value.</returns>
  public static Vector64<sbyte> Create(sbyte e0, sbyte e1, sbyte e2, sbyte e3, sbyte e4, sbyte e5, sbyte e6, sbyte e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<float> Create(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with each element initialized to corresponding specified value.</returns>
  public static Vector64<float> Create(float e0, float e1);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<ushort> Create(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with each element initialized to corresponding specified value.</returns>
  public static Vector64<ushort> Create(ushort e0, ushort e1, ushort e2, ushort e3);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<uint> Create(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with each element initialized to corresponding specified value.</returns>
  public static Vector64<uint> Create(uint e0, uint e1);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<ulong> Create(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<byte> CreateScalar(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<double> CreateScalar(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<short> CreateScalar(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<int> CreateScalar(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<long> CreateScalar(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<IntPtr> CreateScalar(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<UIntPtr> CreateScalar(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<sbyte> CreateScalar(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<float> CreateScalar(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<ushort> CreateScalar(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<uint> CreateScalar(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<ulong> CreateScalar(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector64<T> CreateScalar<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<byte> CreateScalarUnsafe(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<double> CreateScalarUnsafe(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<short> CreateScalarUnsafe(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<int> CreateScalarUnsafe(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<long> CreateScalarUnsafe(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<IntPtr> CreateScalarUnsafe(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<UIntPtr> CreateScalarUnsafe(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<sbyte> CreateScalarUnsafe(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<float> CreateScalarUnsafe(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<ushort> CreateScalarUnsafe(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<uint> CreateScalarUnsafe(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<ulong> CreateScalarUnsafe(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector64<T> CreateScalarUnsafe<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance where the elements begin at a specified value and which are spaced apart according to another specified value.</summary>
  /// <param name="start">The value that element 0 will be initialized to.</param>
  /// <param name="step">The value that indicates how far apart each element should be from the previous.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` instance with the first element initialized to `start` and each subsequent element initialized to the value of the previous element plus `step`.</returns>
  public static Vector64<T> CreateSequence<T>(T start, T step);

  /// <summary>Call `Vector64.CreateGeometricSequence(initial, multiplier)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> CreateGeometricSequence<T>(T initial, T multiplier);

  /// <summary>Call `Vector64.CreateAlternatingSequence(even, odd)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> CreateAlternatingSequence<T>(T even, T odd);

  /// <summary>Call `Vector64.CreateHarmonicSequence(start, step)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> CreateHarmonicSequence<T>(T start, T step);

  /// <summary>Call `Vector64.ZipLower(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> ZipLower<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.ZipUpper(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> ZipUpper<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.Zip(left, right)` to obtain a `ValueTuple&lt;Vector64&lt;T&gt;,Vector64&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector64<T>,Vector64<T>> Zip<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.UnzipEven(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> UnzipEven<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.UnzipOdd(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> UnzipOdd<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.Unzip(left, right)` to obtain a `ValueTuple&lt;Vector64&lt;T&gt;,Vector64&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector64<T>,Vector64<T>> Unzip<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.ConcatLowerLower(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> ConcatLowerLower<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.ConcatUpperLower(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> ConcatUpperLower<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.ConcatUpperUpper(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> ConcatUpperUpper<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.ConcatLowerUpper(left, right)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> ConcatLowerUpper<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Call `Vector64.Reverse(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> Reverse<T>(Vector64<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` from a given readonly span.</summary>
  /// <param name="values">The readonly span from which the vector is created.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector64.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with its elements set to the first `System.Runtime.Intrinsics.Vector64.Count` elements from `values`.</returns>
  public static Vector64<T> Create<T>(ReadOnlySpan<T> values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with all elements initialized to `value`.</returns>
  public static Vector64<T> Create<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector64.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with its elements set to the first `System.Runtime.Intrinsics.Vector64.Count` elements from `values`.</returns>
  public static Vector64<T> Create<T>(T[] values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <param name="index">The index in `values` at which to being reading elements.</param>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values`, starting from `index`, is less than `System.Runtime.Intrinsics.Vector64.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector64` with its elements set to the first `System.Runtime.Intrinsics.Vector128.Count` elements from `values`.</returns>
  public static Vector64<T> Create<T>(T[] values, int index);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector64<double> DegreesToRadians(Vector64<double> degrees);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector64<float> DegreesToRadians(Vector64<float> degrees);

  /// <summary>Divides two vectors to compute their quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The vector that will divide `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector64<T> Divide<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Divides a vector by a scalar to compute the per-element quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The scalar that will divide `left`.</param>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector64<T> Divide<T>(Vector64<T> left, T right);

  /// <summary>Computes the dot product of two vectors.</summary>
  /// <param name="left">The vector that will be dotted with `right`.</param>
  /// <param name="right">The vector that will be dotted with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The dot product of `left` and `right`.</returns>
  public static T Dot<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if all elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were equal to the corresponding element in `right`.</returns>
  public static bool EqualsAll<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if any elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was equal to the corresponding element in `right`.</returns>
  public static bool EqualsAny<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if they are equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `left` and `right` were equal.</returns>
  public static Vector64<T> Equals<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector64<double> Exp(Vector64<double> vector);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector64<float> Exp(Vector64<float> vector);

  /// <summary>Extracts the most significant bit from each element in a vector.</summary>
  /// <param name="vector">The vector whose elements should have their most significant bit extracted.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The packed most significant bits extracted from the elements in `vector`.</returns>
  public static uint ExtractMostSignificantBits<T>(Vector64<T> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector64<double> Floor(Vector64<double> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector64<float> Floor(Vector64<float> vector);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector64<double> FusedMultiplyAdd(Vector64<double> left, Vector64<double> right, Vector64<double> addend);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector64<float> FusedMultiplyAdd(Vector64<float> left, Vector64<float> right, Vector64<float> addend);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The value of the element at `index`.</returns>
  public static T GetElement<T>(Vector64<T> vector, int index);

  /// <summary>Compares two vectors to determine if all elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAll<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAny<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if all elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAll<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAny<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine which is greater or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater or equal.</returns>
  public static Vector64<T> GreaterThanOrEqual<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine which is greater on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater.</returns>
  public static Vector64<T> GreaterThan<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector64<double> Hypot(Vector64<double> x, Vector64<double> y);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector64<float> Hypot(Vector64<float> x, Vector64<float> y);

  /// <summary>Determines the index of the first element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `value` (`T`) is not supported.</exception>
  /// <returns>The index into `vector` representing the first element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOf<T>(Vector64<T> vector, T value);

  /// <summary>Determines the index of the first element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The index into `vector` representing the first element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOfWhereAllBitsSet<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsEvenInteger(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsEvenInteger<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsFinite(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsFinite<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsInfinity(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsInfinity<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsInteger(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsInteger<T>(Vector64<T> vector);

  /// <summary>Determines which elements in a vector are NaN.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were NaN.</returns>
  public static Vector64<T> IsNaN<T>(Vector64<T> vector);

  /// <summary>Determines which elements in a vector represents negative real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were negative.</returns>
  public static Vector64<T> IsNegative<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsNegativeInfinity(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsNegativeInfinity<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsNormal(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsNormal<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsOddInteger(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsOddInteger<T>(Vector64<T> vector);

  /// <summary>Determines which elements in a vector represents positive real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive.</returns>
  public static Vector64<T> IsPositive<T>(Vector64<T> vector);

  /// <summary>Determines which elements in a vector are positive infinity.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive infinity.</returns>
  public static Vector64<T> IsPositiveInfinity<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.IsSubnormal(vector)` to obtain a `Vector64&lt;T&gt;` value.</summary>
  public static Vector64<T> IsSubnormal<T>(Vector64<T> vector);

  /// <summary>Determines which elements in a vector are zero.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were zero.</returns>
  public static Vector64<T> IsZero<T>(Vector64<T> vector);

  /// <summary>Determines the index of the last element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `value` (`T`) is not supported.</exception>
  /// <returns>The index into `vector` representing the last element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOf<T>(Vector64<T> vector, T value);

  /// <summary>Determines the index of the last element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The index into `vector` representing the last element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOfWhereAllBitsSet<T>(Vector64<T> vector);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector64<double> Lerp(Vector64<double> x, Vector64<double> y, Vector64<double> amount);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector64<float> Lerp(Vector64<float> x, Vector64<float> y, Vector64<float> amount);

  /// <summary>Compares two vectors to determine if all elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than the corresponding element in `right`.</returns>
  public static bool LessThanAll<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if any elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than the corresponding element in `right`.</returns>
  public static bool LessThanAny<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if all elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAll<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine if any elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAny<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine which is less or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less or equal.</returns>
  public static Vector64<T> LessThanOrEqual<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to determine which is less on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less.</returns>
  public static Vector64<T> LessThan<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector64<T> Load<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector64<T> LoadAligned<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector64<T> LoadAlignedNonTemporal<T>(T* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector64<T> LoadUnsafe<T>(in T source);

  /// <summary>Loads a vector from the given source and element offset.</summary>
  /// <param name="source">The source to which `elementOffset` will be added before loading the vector.</param>
  /// <param name="elementOffset">The element offset from `source` from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source` plus `elementOffset`.</returns>
  public static Vector64<T> LoadUnsafe<T>(in T source, UIntPtr elementOffset);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector64<double> Log(Vector64<double> vector);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector64<float> Log(Vector64<float> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector64<double> Log2(Vector64<double> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector64<float> Log2(Vector64<float> vector);

  /// <summary>Computes the maximum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the maximum of the corresponding elements in `left` and `right`.</returns>
  public static Vector64<T> Max<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MaxMagnitude<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MaxMagnitudeNumber<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MaxNative<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MaxNumber<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Computes the minimum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the minimum of the corresponding elements in `left` and `right`.</returns>
  public static Vector64<T> Min<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MinMagnitude<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MinMagnitudeNumber<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MinNative<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector64<T> MinNumber<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Multiplies two vectors to compute their element-wise product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The element-wise product of `left` and `right`.</returns>
  public static Vector64<T> Multiply<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The scalar to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector64<T> Multiply<T>(Vector64<T> left, T right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The scalar to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector64<T> Multiply<T>(T left, Vector64<T> right);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector64<double> MultiplyAddEstimate(Vector64<double> left, Vector64<double> right, Vector64<double> addend);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector64<float> MultiplyAddEstimate(Vector64<float> left, Vector64<float> right, Vector64<float> addend);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector64` instances into one `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector64<float> Narrow(Vector64<double> lower, Vector64<double> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector64` instances into one `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector64<sbyte> Narrow(Vector64<short> lower, Vector64<short> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector64` instances into one `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector64<short> Narrow(Vector64<int> lower, Vector64<int> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector64` instances into one `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector64<int> Narrow(Vector64<long> lower, Vector64<long> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector64` instances into one `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector64<byte> Narrow(Vector64<ushort> lower, Vector64<ushort> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector64` instances into one `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector64<ushort> Narrow(Vector64<uint> lower, Vector64<uint> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector64` instances into one `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector64<uint> Narrow(Vector64<ulong> lower, Vector64<ulong> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector64<float> NarrowWithSaturation(Vector64<double> lower, Vector64<double> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector64<sbyte> NarrowWithSaturation(Vector64<short> lower, Vector64<short> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector64<short> NarrowWithSaturation(Vector64<int> lower, Vector64<int> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector64<int> NarrowWithSaturation(Vector64<long> lower, Vector64<long> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector64<byte> NarrowWithSaturation(Vector64<ushort> lower, Vector64<ushort> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector64<ushort> NarrowWithSaturation(Vector64<uint> lower, Vector64<uint> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector64<uint> NarrowWithSaturation(Vector64<ulong> lower, Vector64<ulong> upper);

  /// <summary>Negates a vector.</summary>
  /// <param name="vector">The vector to negate.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the negation of the corresponding elements in `vector`.</returns>
  public static Vector64<T> Negate<T>(Vector64<T> vector);

  /// <summary>Determines if no elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `value` (`T`) is not supported.</exception>
  /// <returns>`true` if no elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool None<T>(Vector64<T> vector, T value);

  /// <summary>Determines if no elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector`(`T`) is not supported.</exception>
  /// <returns>`true` if no elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool NoneWhereAllBitsSet<T>(Vector64<T> vector);

  /// <summary>Computes the ones-complement of a vector.</summary>
  /// <param name="vector">The vector whose ones-complement is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the ones-complement of the corresponding elements in `vector`.</returns>
  public static Vector64<T> OnesComplement<T>(Vector64<T> vector);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector64<double> RadiansToDegrees(Vector64<double> radians);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector64<float> RadiansToDegrees(Vector64<float> radians);

  /// <summary>Call `Vector64.Round(vector)` to obtain a `Vector64&lt;double&gt;` value.</summary>
  public static Vector64<double> Round(Vector64<double> vector);

  /// <summary>Call `Vector64.Round(vector)` to obtain a `Vector64&lt;float&gt;` value.</summary>
  public static Vector64<float> Round(Vector64<float> vector);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector64<double> Round(Vector64<double> vector, MidpointRounding mode);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector64<float> Round(Vector64<float> vector, MidpointRounding mode);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<byte> ShiftLeft(Vector64<byte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<short> ShiftLeft(Vector64<short> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<int> ShiftLeft(Vector64<int> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<long> ShiftLeft(Vector64<long> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<IntPtr> ShiftLeft(Vector64<IntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<UIntPtr> ShiftLeft(Vector64<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<sbyte> ShiftLeft(Vector64<sbyte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<ushort> ShiftLeft(Vector64<ushort> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<uint> ShiftLeft(Vector64<uint> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector64<ulong> ShiftLeft(Vector64<ulong> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<short> ShiftRightArithmetic(Vector64<short> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<int> ShiftRightArithmetic(Vector64<int> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<long> ShiftRightArithmetic(Vector64<long> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<IntPtr> ShiftRightArithmetic(Vector64<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<sbyte> ShiftRightArithmetic(Vector64<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<byte> ShiftRightLogical(Vector64<byte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<short> ShiftRightLogical(Vector64<short> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<int> ShiftRightLogical(Vector64<int> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<long> ShiftRightLogical(Vector64<long> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<IntPtr> ShiftRightLogical(Vector64<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<UIntPtr> ShiftRightLogical(Vector64<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<sbyte> ShiftRightLogical(Vector64<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<ushort> ShiftRightLogical(Vector64<ushort> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<uint> ShiftRightLogical(Vector64<uint> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector64<ulong> ShiftRightLogical(Vector64<ulong> vector, int shiftCount);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<byte> Shuffle(Vector64<byte> vector, Vector64<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<short> Shuffle(Vector64<short> vector, Vector64<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<int> Shuffle(Vector64<int> vector, Vector64<int> indices);

  /// <summary>Call `Vector64.Shuffle(vector, indices)` to obtain a `Vector64&lt;IntPtr&gt;` value.</summary>
  public static Vector64<IntPtr> Shuffle(Vector64<IntPtr> vector, Vector64<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<sbyte> Shuffle(Vector64<sbyte> vector, Vector64<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<float> Shuffle(Vector64<float> vector, Vector64<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<ushort> Shuffle(Vector64<ushort> vector, Vector64<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<uint> Shuffle(Vector64<uint> vector, Vector64<uint> indices);

  /// <summary>Call `Vector64.Shuffle(vector, indices)` to obtain a `Vector64&lt;UIntPtr&gt;` value.</summary>
  public static Vector64<UIntPtr> Shuffle(Vector64<UIntPtr> vector, Vector64<UIntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices. Behavior is platform-dependent for out-of-range indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<byte> ShuffleNative(Vector64<byte> vector, Vector64<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<short> ShuffleNative(Vector64<short> vector, Vector64<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<int> ShuffleNative(Vector64<int> vector, Vector64<int> indices);

  /// <summary>Call `Vector64.ShuffleNative(vector, indices)` to obtain a `Vector64&lt;IntPtr&gt;` value.</summary>
  public static Vector64<IntPtr> ShuffleNative(Vector64<IntPtr> vector, Vector64<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices. Behavior is platform-dependent for out-of-range indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<sbyte> ShuffleNative(Vector64<sbyte> vector, Vector64<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<float> ShuffleNative(Vector64<float> vector, Vector64<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<ushort> ShuffleNative(Vector64<ushort> vector, Vector64<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector64<uint> ShuffleNative(Vector64<uint> vector, Vector64<uint> indices);

  /// <summary>Call `Vector64.ShuffleNative(vector, indices)` to obtain a `Vector64&lt;UIntPtr&gt;` value.</summary>
  public static Vector64<UIntPtr> ShuffleNative(Vector64<UIntPtr> vector, Vector64<UIntPtr> indices);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector64<double> Sin(Vector64<double> vector);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector64<float> Sin(Vector64<float> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector64<double>,Vector64<double>> SinCos(Vector64<double> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector64<float>,Vector64<float>> SinCos(Vector64<float> vector);

  /// <summary>Computes the square root of a vector on a per-element basis.</summary>
  /// <param name="vector">The vector whose square root is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the square root of the corresponding elements in `vector`.</returns>
  public static Vector64<T> Sqrt<T>(Vector64<T> vector);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void Store<T>(Vector64<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreAligned<T>(Vector64<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreAlignedNonTemporal<T>(Vector64<T> source, T* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector64<T> source, ref T destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector64<T> source, ref T destination, UIntPtr elementOffset);

  /// <summary>Subtracts two vectors to compute their difference.</summary>
  /// <param name="left">The vector from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The difference of `left` and `right`.</returns>
  public static Vector64<T> Subtract<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Subtracts two vectors to compute their element-wise saturated difference.</summary>
  /// <param name="left">The vector to from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <returns>The element-wise saturated difference of `left` and `right`.</returns>
  public static Vector64<T> SubtractSaturate<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Computes the sum of all elements in a vector.</summary>
  /// <param name="vector">The vector whose elements will be summed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The sum of all elements in `vector`.</returns>
  public static T Sum<T>(Vector64<T> vector);

  /// <summary>Converts the given vector to a scalar containing the value of the first element.</summary>
  /// <param name="vector">The vector to get the first element from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A scalar `T` containing the value of the first element.</returns>
  public static T ToScalar<T>(Vector64<T> vector);

  /// <summary>Converts the given vector to a new `System.Runtime.Intrinsics.Vector128` with the lower 64-bits set to the value of the given vector and the upper 64-bits left uninitialized.</summary>
  /// <param name="vector">The vector to extend.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with the lower 64-bits set to the value of `vector` and the upper 64-bits left uninitialized.</returns>
  public static Vector128<T> ToVector128Unsafe<T>(Vector64<T> vector);

  /// <summary>Converts the given vector to a new `System.Runtime.Intrinsics.Vector128` with the lower 64-bits set to the value of the given vector and the upper 64-bits initialized to zero.</summary>
  /// <param name="vector">The vector to extend.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector128` with the lower 64-bits set to the value of `vector` and the upper 64-bits initialized to zero.</returns>
  public static Vector128<T> ToVector128<T>(Vector64<T> vector);

  /// <summary>Call `Vector64.Truncate(vector)` to obtain a `Vector64&lt;double&gt;` value.</summary>
  public static Vector64<double> Truncate(Vector64<double> vector);

  /// <summary>Call `Vector64.Truncate(vector)` to obtain a `Vector64&lt;float&gt;` value.</summary>
  public static Vector64<float> Truncate(Vector64<float> vector);

  /// <summary>Tries to copy a `System.Numerics.Vector` to a given span.</summary>
  /// <param name="vector">The vector to copy.</param>
  /// <param name="destination">The span to which `destination` is copied.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  /// <returns>`true` if `vector` was succesfully copied to `destination`; otherwise, `false` if the length of `destination` is less than `System.Runtime.Intrinsics.Vector64.Count`.</returns>
  public static bool TryCopyTo<T>(Vector64<T> vector, Span<T> destination);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector64` into two `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector64<ushort>,Vector64<ushort>> Widen(Vector64<byte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector64` into two `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector64<int>,Vector64<int>> Widen(Vector64<short> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector64` into two `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector64<long>,Vector64<long>> Widen(Vector64<int> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector64` into two `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector64<short>,Vector64<short>> Widen(Vector64<sbyte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector64` into two `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector64<double>,Vector64<double>> Widen(Vector64<float> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector64` into two `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector64<uint>,Vector64<uint>> Widen(Vector64<ushort> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector64` into two `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector64<ulong>,Vector64<ulong>> Widen(Vector64<uint> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector64<ushort> WidenLower(Vector64<byte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector64<int> WidenLower(Vector64<short> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector64<long> WidenLower(Vector64<int> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector64<short> WidenLower(Vector64<sbyte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector64<double> WidenLower(Vector64<float> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector64<uint> WidenLower(Vector64<ushort> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector64<ulong> WidenLower(Vector64<uint> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector64<ushort> WidenUpper(Vector64<byte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector64<int> WidenUpper(Vector64<short> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector64<long> WidenUpper(Vector64<int> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector64<short> WidenUpper(Vector64<sbyte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector64<double> WidenUpper(Vector64<float> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector64<uint> WidenUpper(Vector64<ushort> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector64` into a `System.Runtime.Intrinsics.Vector64`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector64<ulong> WidenUpper(Vector64<uint> source);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector64` with the element at the specified index set to the specified value and the remaining elements set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the remaining elements from.</param>
  /// <param name="index">The index of the element to set.</param>
  /// <param name="value">The value to set the element to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>A `System.Runtime.Intrinsics.Vector64` with the value of the element at `index` set to `value` and the remaining elements set to the same value as that in `vector`.</returns>
  public static Vector64<T> WithElement<T>(Vector64<T> vector, int index, T value);

  /// <summary>Computes the exclusive-or of two vectors.</summary>
  /// <param name="left">The vector to exclusive-or with `right`.</param>
  /// <param name="right">The vector to exclusive-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The exclusive-or of `left` and `right`.</returns>
  public static Vector64<T> Xor<T>(Vector64<T> left, Vector64<T> right);

  /// <summary>Read the E value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> E { get; }

  /// <summary>Read the Pi value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> Pi { get; }

  /// <summary>Read the Tau value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> Tau { get; }

  /// <summary>Read the Epsilon value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> Epsilon { get; }

  /// <summary>Read the NaN value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> NaN { get; }

  /// <summary>Read the NegativeInfinity value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> NegativeInfinity { get; }

  /// <summary>Read the NegativeZero value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> NegativeZero { get; }

  /// <summary>Read the PositiveInfinity value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> PositiveInfinity { get; }

  /// <summary>Read the NegativeOne value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> NegativeOne { get; }

  /// <summary>Read the SignSequence value for each element of a `Vector64&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector64<T> SignSequence { get; }
}
