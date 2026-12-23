using System.Runtime.Intrinsics;

/// <summary>Provides a collection of static methods for creating, manipulating, and otherwise operating on 512-bit vectors.</summary>
public class Vector512 {

  /// <summary>Gets a value that indicates whether 512-bit vector operations are subject to hardware acceleration through JIT intrinsic support.</summary>
  /// <returns>`true` if 512-bit vector operations are subject to hardware acceleration; otherwise, `false`.</returns>
  public static bool IsHardwareAccelerated { get; }

  /// <summary>Computes the absolute value of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its absolute value computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the absolute value of the elements in `vector`.</returns>
  public static Vector512<T> Abs<T>(Vector512<T> vector);

  /// <summary>Adds two vectors to compute their sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The sum of `left` and `right`.</returns>
  public static Vector512<T> Add<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Adds two vectors to compute their element-wise saturated sum.</summary>
  /// <param name="left">The vector to add with `right`.</param>
  /// <param name="right">The vector to add with `left`.</param>
  /// <returns>The element-wise saturated sum of `left` and `right`.</returns>
  public static Vector512<T> AddSaturate<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Determines if all elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if all elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool All<T>(Vector512<T> vector, T value);

  /// <summary>Determines if all elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if all elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AllWhereAllBitsSet<T>(Vector512<T> vector);

  /// <summary>Computes the bitwise-and of a given vector and the ones complement of another vector.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to that is ones-complemented before being bitwise-and with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-and of `left` and the ones-complement of `right`.</returns>
  public static Vector512<T> AndNot<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Determines if any elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if any elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool Any<T>(Vector512<T> vector, T value);

  /// <summary>Determines if any elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if any elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool AnyWhereAllBitsSet<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.Asin(vector)` to obtain a `Vector512&lt;double&gt;` value.</summary>
  public static Vector512<double> Asin(Vector512<double> vector);

  /// <summary>Call `Vector512.Asin(vector)` to obtain a `Vector512&lt;float&gt;` value.</summary>
  public static Vector512<float> Asin(Vector512<float> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<byte> AsByte<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<double> AsDouble<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<short> AsInt16<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<int> AsInt32<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<long> AsInt64<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<IntPtr> AsNInt<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<UIntPtr> AsNUInt<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<sbyte> AsSByte<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<float> AsSingle<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<ushort> AsUInt16<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<uint> AsUInt32<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<ulong> AsUInt64<T>(Vector512<T> vector);

  /// <summary>Reinterprets a `System.Numerics.Vector` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<T> AsVector512<T>(Vector<T> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Numerics.Vector`.</summary>
  /// <param name="value">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>`value` reinterpreted as a new `System.Numerics.Vector`.</returns>
  public static Vector<T> AsVector<T>(Vector512<T> value);

  /// <summary>Reinterprets a `System.Runtime.Intrinsics.Vector512` as a new `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to reinterpret.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`TFrom`) or the type of the target (`TTo`) is not supported.</exception>
  /// <returns>`vector` reinterpreted as a new `System.Runtime.Intrinsics.Vector512`.</returns>
  public static Vector512<TTo> As<TFrom,TTo>(Vector512<TFrom> vector);

  /// <summary>Computes the bitwise-and of two vectors.</summary>
  /// <param name="left">The vector to bitwise-and with `right`.</param>
  /// <param name="right">The vector to bitwise-and with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-and of `left` and `right`.</returns>
  public static Vector512<T> BitwiseAnd<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Computes the bitwise-or of two vectors.</summary>
  /// <param name="left">The vector to bitwise-or with `right`.</param>
  /// <param name="right">The vector to bitwise-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The bitwise-or of `left` and `right`.</returns>
  public static Vector512<T> BitwiseOr<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector512<double> Ceiling(Vector512<double> vector);

  /// <summary>Computes the ceiling of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its ceiling computed.</param>
  /// <returns>A vector whose elements are the ceiling of the elements in `vector`.</returns>
  public static Vector512<float> Ceiling(Vector512<float> vector);

  /// <summary>Restricts a vector between a minimum and a maximum value.</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <exception cref="T:System.NotSupportedException">The type of the elements in the vector (`T`) is not supported.</exception>
  /// <returns>The restricted vector.</returns>
  public static Vector512<T> Clamp<T>(Vector512<T> value, Vector512<T> min, Vector512<T> max);

  /// <summary>Restricts a vector between a minimum and a maximum value using platform specific behavior for `NaN` and `NegativeZero`..</summary>
  /// <param name="value">The vector to restrict.</param>
  /// <param name="min">The minimum value.</param>
  /// <param name="max">The maximum value.</param>
  /// <returns>The restricted vector.</returns>
  public static Vector512<T> ClampNative<T>(Vector512<T> value, Vector512<T> min, Vector512<T> max);

  /// <summary>Conditionally selects a value from two vectors on a bitwise basis.</summary>
  /// <param name="condition">The mask that is used to select a value from `left` or `right`.</param>
  /// <param name="left">The vector that is selected when the corresponding bit in `condition` is one.</param>
  /// <param name="right">The vector that is selected when the corresponding bit in `condition` is zero.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `condition`, `left`, and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose bits come from `left` or `right` based on the value of `condition`.</returns>
  public static Vector512<T> ConditionalSelect<T>(Vector512<T> condition, Vector512<T> left, Vector512<T> right);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<double> ConvertToDouble(Vector512<long> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<double> ConvertToDouble(Vector512<ulong> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<int> ConvertToInt32(Vector512<float> vector);

  /// <summary>Converts a `Vector512&lt;Single&gt;` to a `Vector512&lt;Int32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<int> ConvertToInt32Native(Vector512<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<long> ConvertToInt64(Vector512<double> vector);

  /// <summary>Converts a `Vector512&lt;Double&gt;` to a `Vector512&lt;Int64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<long> ConvertToInt64Native(Vector512<double> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<float> ConvertToSingle(Vector512<int> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<float> ConvertToSingle(Vector512<uint> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<uint> ConvertToUInt32(Vector512<float> vector);

  /// <summary>Converts a `Vector512&lt;Single&gt;` to a `Vector512&lt;UInt32&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<uint> ConvertToUInt32Native(Vector512<float> vector);

  /// <summary>Converts a `System.Runtime.Intrinsics.Vector512` to a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<ulong> ConvertToUInt64(Vector512<double> vector);

  /// <summary>Converts a `Vector512&lt;Double&gt;` to a `Vector512&lt;UInt64&gt;` using platform specific behavior on overflow.</summary>
  /// <param name="vector">The vector to convert.</param>
  /// <returns>The converted vector.</returns>
  public static Vector512<ulong> ConvertToUInt64Native(Vector512<double> vector);

  /// <summary>Copies the per-element sign of a vector to the per-element sign of another vector.</summary>
  /// <param name="value">The vector whose magnitude is used in the result.</param>
  /// <param name="sign">The vector whose sign is used in the result.</param>
  /// <returns>A vector with the magnitude of `value` and the sign of `sign`.</returns>
  public static Vector512<T> CopySign<T>(Vector512<T> value, Vector512<T> sign);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector512` to a given span.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The span to which the `vector` is copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector512.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  public static void CopyTo<T>(Vector512<T> vector, Span<T> destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector512` to a given array.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector512.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  public static void CopyTo<T>(Vector512<T> vector, T[] destination);

  /// <summary>Copies a `System.Runtime.Intrinsics.Vector512` to a given array starting at the specified index.</summary>
  /// <param name="vector">The vector to be copied.</param>
  /// <param name="destination">The array to which `vector` is copied.</param>
  /// <param name="startIndex">The starting index of `destination` to which `vector` will be copied.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than `System.Runtime.Intrinsics.Vector512.Count`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is negative or greater than the length of `destination`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  public static void CopyTo<T>(Vector512<T> vector, T[] destination, int startIndex);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector512<double> Cos(Vector512<double> vector);

  /// <summary>Computes the cos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Cos computed.</param>
  /// <returns>A vector whose elements are the cos of the elements in `vector`.</returns>
  public static Vector512<float> Cos(Vector512<float> vector);

  /// <summary>Determines the number of elements in a vector that are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The number of elements in `vector` that are equal to `value`.</returns>
  public static int Count<T>(Vector512<T> vector, T value);

  /// <summary>Determines the number of elements in a vector that have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The number of elements in `vector` that have all their bits set.</returns>
  public static int CountWhereAllBitsSet<T>(Vector512<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<byte> Create(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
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
  /// <param name="e32">The value that element 32 will be initialized to.</param>
  /// <param name="e33">The value that element 33 will be initialized to.</param>
  /// <param name="e34">The value that element 34 will be initialized to.</param>
  /// <param name="e35">The value that element 35 will be initialized to.</param>
  /// <param name="e36">The value that element 36 will be initialized to.</param>
  /// <param name="e37">The value that element 37 will be initialized to.</param>
  /// <param name="e38">The value that element 38 will be initialized to.</param>
  /// <param name="e39">The value that element 39 will be initialized to.</param>
  /// <param name="e40">The value that element 40 will be initialized to.</param>
  /// <param name="e41">The value that element 41 will be initialized to.</param>
  /// <param name="e42">The value that element 42 will be initialized to.</param>
  /// <param name="e43">The value that element 43 will be initialized to.</param>
  /// <param name="e44">The value that element 44 will be initialized to.</param>
  /// <param name="e45">The value that element 45 will be initialized to.</param>
  /// <param name="e46">The value that element 46 will be initialized to.</param>
  /// <param name="e47">The value that element 47 will be initialized to.</param>
  /// <param name="e48">The value that element 48 will be initialized to.</param>
  /// <param name="e49">The value that element 49 will be initialized to.</param>
  /// <param name="e50">The value that element 50 will be initialized to.</param>
  /// <param name="e51">The value that element 51 will be initialized to.</param>
  /// <param name="e52">The value that element 52 will be initialized to.</param>
  /// <param name="e53">The value that element 53 will be initialized to.</param>
  /// <param name="e54">The value that element 54 will be initialized to.</param>
  /// <param name="e55">The value that element 55 will be initialized to.</param>
  /// <param name="e56">The value that element 56 will be initialized to.</param>
  /// <param name="e57">The value that element 57 will be initialized to.</param>
  /// <param name="e58">The value that element 58 will be initialized to.</param>
  /// <param name="e59">The value that element 59 will be initialized to.</param>
  /// <param name="e60">The value that element 60 will be initialized to.</param>
  /// <param name="e61">The value that element 61 will be initialized to.</param>
  /// <param name="e62">The value that element 62 will be initialized to.</param>
  /// <param name="e63">The value that element 63 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector512<byte> Create(byte e0, byte e1, byte e2, byte e3, byte e4, byte e5, byte e6, byte e7, byte e8, byte e9, byte e10, byte e11, byte e12, byte e13, byte e14, byte e15, byte e16, byte e17, byte e18, byte e19, byte e20, byte e21, byte e22, byte e23, byte e24, byte e25, byte e26, byte e27, byte e28, byte e29, byte e30, byte e31, byte e32, byte e33, byte e34, byte e35, byte e36, byte e37, byte e38, byte e39, byte e40, byte e41, byte e42, byte e43, byte e44, byte e45, byte e46, byte e47, byte e48, byte e49, byte e50, byte e51, byte e52, byte e53, byte e54, byte e55, byte e56, byte e57, byte e58, byte e59, byte e60, byte e61, byte e62, byte e63);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<double> Create(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector512<double> Create(double e0, double e1, double e2, double e3, double e4, double e5, double e6, double e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<short> Create(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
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
  public static Vector512<short> Create(short e0, short e1, short e2, short e3, short e4, short e5, short e6, short e7, short e8, short e9, short e10, short e11, short e12, short e13, short e14, short e15, short e16, short e17, short e18, short e19, short e20, short e21, short e22, short e23, short e24, short e25, short e26, short e27, short e28, short e29, short e30, short e31);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<int> Create(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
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
  public static Vector512<int> Create(int e0, int e1, int e2, int e3, int e4, int e5, int e6, int e7, int e8, int e9, int e10, int e11, int e12, int e13, int e14, int e15);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<long> Create(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector512<long> Create(long e0, long e1, long e2, long e3, long e4, long e5, long e6, long e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<IntPtr> Create(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<UIntPtr> Create(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<byte> Create(Vector256<byte> lower, Vector256<byte> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<double> Create(Vector256<double> lower, Vector256<double> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<short> Create(Vector256<short> lower, Vector256<short> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<int> Create(Vector256<int> lower, Vector256<int> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<long> Create(Vector256<long> lower, Vector256<long> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<IntPtr> Create(Vector256<IntPtr> lower, Vector256<IntPtr> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<UIntPtr> Create(Vector256<UIntPtr> lower, Vector256<UIntPtr> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<sbyte> Create(Vector256<sbyte> lower, Vector256<sbyte> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<float> Create(Vector256<float> lower, Vector256<float> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<ushort> Create(Vector256<ushort> lower, Vector256<ushort> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<uint> Create(Vector256<uint> lower, Vector256<uint> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<ulong> Create(Vector256<ulong> lower, Vector256<ulong> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<sbyte> Create(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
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
  /// <param name="e32">The value that element 32 will be initialized to.</param>
  /// <param name="e33">The value that element 33 will be initialized to.</param>
  /// <param name="e34">The value that element 34 will be initialized to.</param>
  /// <param name="e35">The value that element 35 will be initialized to.</param>
  /// <param name="e36">The value that element 36 will be initialized to.</param>
  /// <param name="e37">The value that element 37 will be initialized to.</param>
  /// <param name="e38">The value that element 38 will be initialized to.</param>
  /// <param name="e39">The value that element 39 will be initialized to.</param>
  /// <param name="e40">The value that element 40 will be initialized to.</param>
  /// <param name="e41">The value that element 41 will be initialized to.</param>
  /// <param name="e42">The value that element 42 will be initialized to.</param>
  /// <param name="e43">The value that element 43 will be initialized to.</param>
  /// <param name="e44">The value that element 44 will be initialized to.</param>
  /// <param name="e45">The value that element 45 will be initialized to.</param>
  /// <param name="e46">The value that element 46 will be initialized to.</param>
  /// <param name="e47">The value that element 47 will be initialized to.</param>
  /// <param name="e48">The value that element 48 will be initialized to.</param>
  /// <param name="e49">The value that element 49 will be initialized to.</param>
  /// <param name="e50">The value that element 50 will be initialized to.</param>
  /// <param name="e51">The value that element 51 will be initialized to.</param>
  /// <param name="e52">The value that element 52 will be initialized to.</param>
  /// <param name="e53">The value that element 53 will be initialized to.</param>
  /// <param name="e54">The value that element 54 will be initialized to.</param>
  /// <param name="e55">The value that element 55 will be initialized to.</param>
  /// <param name="e56">The value that element 56 will be initialized to.</param>
  /// <param name="e57">The value that element 57 will be initialized to.</param>
  /// <param name="e58">The value that element 58 will be initialized to.</param>
  /// <param name="e59">The value that element 59 will be initialized to.</param>
  /// <param name="e60">The value that element 60 will be initialized to.</param>
  /// <param name="e61">The value that element 61 will be initialized to.</param>
  /// <param name="e62">The value that element 62 will be initialized to.</param>
  /// <param name="e63">The value that element 63 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector512<sbyte> Create(sbyte e0, sbyte e1, sbyte e2, sbyte e3, sbyte e4, sbyte e5, sbyte e6, sbyte e7, sbyte e8, sbyte e9, sbyte e10, sbyte e11, sbyte e12, sbyte e13, sbyte e14, sbyte e15, sbyte e16, sbyte e17, sbyte e18, sbyte e19, sbyte e20, sbyte e21, sbyte e22, sbyte e23, sbyte e24, sbyte e25, sbyte e26, sbyte e27, sbyte e28, sbyte e29, sbyte e30, sbyte e31, sbyte e32, sbyte e33, sbyte e34, sbyte e35, sbyte e36, sbyte e37, sbyte e38, sbyte e39, sbyte e40, sbyte e41, sbyte e42, sbyte e43, sbyte e44, sbyte e45, sbyte e46, sbyte e47, sbyte e48, sbyte e49, sbyte e50, sbyte e51, sbyte e52, sbyte e53, sbyte e54, sbyte e55, sbyte e56, sbyte e57, sbyte e58, sbyte e59, sbyte e60, sbyte e61, sbyte e62, sbyte e63);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<float> Create(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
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
  public static Vector512<float> Create(float e0, float e1, float e2, float e3, float e4, float e5, float e6, float e7, float e8, float e9, float e10, float e11, float e12, float e13, float e14, float e15);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<ushort> Create(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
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
  public static Vector512<ushort> Create(ushort e0, ushort e1, ushort e2, ushort e3, ushort e4, ushort e5, ushort e6, ushort e7, ushort e8, ushort e9, ushort e10, ushort e11, ushort e12, ushort e13, ushort e14, ushort e15, ushort e16, ushort e17, ushort e18, ushort e19, ushort e20, ushort e21, ushort e22, ushort e23, ushort e24, ushort e25, ushort e26, ushort e27, ushort e28, ushort e29, ushort e30, ushort e31);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<uint> Create(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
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
  public static Vector512<uint> Create(uint e0, uint e1, uint e2, uint e3, uint e4, uint e5, uint e6, uint e7, uint e8, uint e9, uint e10, uint e11, uint e12, uint e13, uint e14, uint e15);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<ulong> Create(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with each element initialized to the corresponding specified value.</summary>
  /// <param name="e0">The value that element 0 will be initialized to.</param>
  /// <param name="e1">The value that element 1 will be initialized to.</param>
  /// <param name="e2">The value that element 2 will be initialized to.</param>
  /// <param name="e3">The value that element 3 will be initialized to.</param>
  /// <param name="e4">The value that element 4 will be initialized to.</param>
  /// <param name="e5">The value that element 5 will be initialized to.</param>
  /// <param name="e6">The value that element 6 will be initialized to.</param>
  /// <param name="e7">The value that element 7 will be initialized to.</param>
  /// <returns>A new vector with each element initialized to corresponding specified value.</returns>
  public static Vector512<ulong> Create(ulong e0, ulong e1, ulong e2, ulong e3, ulong e4, ulong e5, ulong e6, ulong e7);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<byte> CreateScalar(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<double> CreateScalar(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<short> CreateScalar(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<int> CreateScalar(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<long> CreateScalar(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<IntPtr> CreateScalar(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<UIntPtr> CreateScalar(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<sbyte> CreateScalar(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<float> CreateScalar(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<ushort> CreateScalar(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<uint> CreateScalar(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<ulong> CreateScalar(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements initialized to zero.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements initialized to zero.</returns>
  public static Vector512<T> CreateScalar<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<byte> CreateScalarUnsafe(byte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<double> CreateScalarUnsafe(double value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<short> CreateScalarUnsafe(short value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<int> CreateScalarUnsafe(int value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<long> CreateScalarUnsafe(long value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<IntPtr> CreateScalarUnsafe(IntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<UIntPtr> CreateScalarUnsafe(UIntPtr value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<sbyte> CreateScalarUnsafe(sbyte value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<float> CreateScalarUnsafe(float value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<ushort> CreateScalarUnsafe(ushort value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<uint> CreateScalarUnsafe(uint value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<ulong> CreateScalarUnsafe(ulong value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to the specified value and the remaining elements left uninitialized.</summary>
  /// <param name="value">The value that element 0 will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `value` and the remaining elements left uninitialized.</returns>
  public static Vector512<T> CreateScalarUnsafe<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance where the elements begin at a specified value and which are spaced apart according to another specified value.</summary>
  /// <param name="start">The value that element 0 will be initialized to.</param>
  /// <param name="step">The value that indicates how far apart each element should be from the previous.</param>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` instance with the first element initialized to `start` and each subsequent element initialized to the value of the previous element plus `step`.</returns>
  public static Vector512<T> CreateSequence<T>(T start, T step);

  /// <summary>Call `Vector512.CreateGeometricSequence(initial, multiplier)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> CreateGeometricSequence<T>(T initial, T multiplier);

  /// <summary>Call `Vector512.CreateAlternatingSequence(even, odd)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> CreateAlternatingSequence<T>(T even, T odd);

  /// <summary>Call `Vector512.CreateHarmonicSequence(start, step)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> CreateHarmonicSequence<T>(T start, T step);

  /// <summary>Call `Vector512.ZipLower(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> ZipLower<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.ZipUpper(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> ZipUpper<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.Zip(left, right)` to obtain a `ValueTuple&lt;Vector512&lt;T&gt;,Vector512&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector512<T>,Vector512<T>> Zip<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.UnzipEven(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> UnzipEven<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.UnzipOdd(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> UnzipOdd<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.Unzip(left, right)` to obtain a `ValueTuple&lt;Vector512&lt;T&gt;,Vector512&lt;T&gt;&gt;` value.</summary>
  public static ValueTuple<Vector512<T>,Vector512<T>> Unzip<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.ConcatLowerLower(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> ConcatLowerLower<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.ConcatUpperLower(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> ConcatUpperLower<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.ConcatUpperUpper(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> ConcatUpperUpper<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.ConcatLowerUpper(left, right)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> ConcatLowerUpper<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Call `Vector512.Reverse(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> Reverse<T>(Vector512<T> vector);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` from a given readonly span.</summary>
  /// <param name="values">The readonly span from which the vector is created.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector512.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <returns>A new vector with its elements set to the first `System.Runtime.Intrinsics.Vector512.Count` elements from `values`.</returns>
  public static Vector512<T> Create<T>(ReadOnlySpan<T> values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all 64-bit parts initialized to a specified value.</summary>
  /// <param name="value">The value that the 64-bit parts will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new vector with the 64-bit parts initialized to `value`.</returns>
  public static Vector512<T> Create<T>(Vector64<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all 128-bit parts initialized to a specified value.</summary>
  /// <param name="value">The value that the 128-bit parts will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new vector with the 128-bit parts initialized to `value`.</returns>
  public static Vector512<T> Create<T>(Vector128<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with the lower and upper 256-bits initialized to a specified value.</summary>
  /// <param name="value">The value that the lower and upper 256-bits will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new vector with the lower and upper 256-bits initialized to `value`.</returns>
  public static Vector512<T> Create<T>(Vector256<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance from two `System.Runtime.Intrinsics.Vector256` instances.</summary>
  /// <param name="lower">The value that the lower 256-bits will be initialized to.</param>
  /// <param name="upper">The value that the upper 256-bits will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `lower` and `upper` (`T`) is not supported.</exception>
  /// <returns>A new vector initialized from `lower` and `upper`.</returns>
  public static Vector512<T> Create<T>(Vector256<T> lower, Vector256<T> upper);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` instance with all elements initialized to the specified value.</summary>
  /// <param name="value">The value that all elements will be initialized to.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `value` (`T`) is not supported.</exception>
  /// <returns>A new vector with all elements initialized to `value`.</returns>
  public static Vector512<T> Create<T>(T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector512.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <returns>A new vector with its elements set to the first `System.Runtime.Intrinsics.Vector512.Count` elements from `values`.</returns>
  public static Vector512<T> Create<T>(T[] values);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` from a given array.</summary>
  /// <param name="values">The array from which the vector is created.</param>
  /// <param name="index">The index in `values` at which to being reading elements.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values`, starting from `index`, is less than `System.Runtime.Intrinsics.Vector512.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `values` (`T`) is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <returns>A new vector with its elements set to the first `System.Runtime.Intrinsics.Vector256.Count` elements from `values`.</returns>
  public static Vector512<T> Create<T>(T[] values, int index);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector512<double> DegreesToRadians(Vector512<double> degrees);

  /// <summary>Converts a given vector from degrees to radians.</summary>
  /// <param name="degrees">The vector to convert to radians.</param>
  /// <returns>The vector of `degrees` converted to radians.</returns>
  public static Vector512<float> DegreesToRadians(Vector512<float> degrees);

  /// <summary>Divides two vectors to compute their quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The vector that will divide `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector512<T> Divide<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Divides a vector by a scalar to compute the per-element quotient.</summary>
  /// <param name="left">The vector that will be divided by `right`.</param>
  /// <param name="right">The scalar that will divide `left`.</param>
  /// <returns>The quotient of `left` divided by `right`.</returns>
  public static Vector512<T> Divide<T>(Vector512<T> left, T right);

  /// <summary>Computes the dot product of two vectors.</summary>
  /// <param name="left">The vector that will be dotted with `right`.</param>
  /// <param name="right">The vector that will be dotted with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The dot product of `left` and `right`.</returns>
  public static T Dot<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if all elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were equal to the corresponding element in `right`.</returns>
  public static bool EqualsAll<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if any elements are equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was equal to the corresponding element in `right`.</returns>
  public static bool EqualsAny<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if they are equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `left` and `right` were equal.</returns>
  public static Vector512<T> Equals<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector512<double> Exp(Vector512<double> vector);

  /// <summary>Computes the exp of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its exp computed.</param>
  /// <returns>A vector whose elements are the exp of the elements in `vector`.</returns>
  public static Vector512<float> Exp(Vector512<float> vector);

  /// <summary>Extracts the most significant bit from each element in a vector.</summary>
  /// <param name="vector">The vector whose elements should have their most significant bit extracted.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The packed most significant bits extracted from the elements in `vector`.</returns>
  public static ulong ExtractMostSignificantBits<T>(Vector512<T> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector512<double> Floor(Vector512<double> vector);

  /// <summary>Computes the floor of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its floor computed.</param>
  /// <returns>A vector whose elements are the floor of the elements in `vector`.</returns>
  public static Vector512<float> Floor(Vector512<float> vector);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector512<double> FusedMultiplyAdd(Vector512<double> left, Vector512<double> right, Vector512<double> addend);

  /// <summary>Computes (`left` * `right`) + `addend`, rounded as one ternary operation.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>(`left` * `right`) + `addend`, rounded as one ternary operation.</returns>
  public static Vector512<float> FusedMultiplyAdd(Vector512<float> left, Vector512<float> right, Vector512<float> addend);

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="vector">The vector to get the element from.</param>
  /// <param name="index">The index of the element to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the element at `index`.</returns>
  public static T GetElement<T>(Vector512<T> vector, int index);

  /// <summary>Gets the value of the lower 256-bits as a new `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to get the lower 256-bits from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the lower 256-bits as a new `System.Runtime.Intrinsics.Vector256`.</returns>
  public static Vector256<T> GetLower<T>(Vector512<T> vector);

  /// <summary>Gets the value of the upper 256-bits as a new `System.Runtime.Intrinsics.Vector256`.</summary>
  /// <param name="vector">The vector to get the upper 256-bits from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The value of the upper 256-bits as a new `System.Runtime.Intrinsics.Vector256`.</returns>
  public static Vector256<T> GetUpper<T>(Vector512<T> vector);

  /// <summary>Compares two vectors to determine if all elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAll<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than the corresponding element in `right`.</returns>
  public static bool GreaterThanAny<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if all elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAll<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if any elements are greater or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was greater than or equal to the corresponding element in `right`.</returns>
  public static bool GreaterThanOrEqualAny<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine which is greater or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater or equal.</returns>
  public static Vector512<T> GreaterThanOrEqual<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine which is greater on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were greater.</returns>
  public static Vector512<T> GreaterThan<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector512<double> Hypot(Vector512<double> x, Vector512<double> y);

  /// <summary>Computes the hypotenuse given two vectors representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The vector to square and add to `y`.</param>
  /// <param name="y">The vector to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static Vector512<float> Hypot(Vector512<float> x, Vector512<float> y);

  /// <summary>Determines the index of the first element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The index into `vector` representing the first element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOf<T>(Vector512<T> vector, T value);

  /// <summary>Determines the index of the first element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The index into `vector` representing the first element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int IndexOfWhereAllBitsSet<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsEvenInteger(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsEvenInteger<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsFinite(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsFinite<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsInfinity(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsInfinity<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsInteger(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsInteger<T>(Vector512<T> vector);

  /// <summary>Determines which elements in a vector are NaN.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were NaN.</returns>
  public static Vector512<T> IsNaN<T>(Vector512<T> vector);

  /// <summary>Determines which elements in a vector represents negative real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were negative.</returns>
  public static Vector512<T> IsNegative<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsNegativeInfinity(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsNegativeInfinity<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsNormal(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsNormal<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsOddInteger(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsOddInteger<T>(Vector512<T> vector);

  /// <summary>Determines which elements in a vector represents positive real numbers.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive.</returns>
  public static Vector512<T> IsPositive<T>(Vector512<T> vector);

  /// <summary>Determines which elements in a vector are positive infinity.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were positive infinity.</returns>
  public static Vector512<T> IsPositiveInfinity<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.IsSubnormal(vector)` to obtain a `Vector512&lt;T&gt;` value.</summary>
  public static Vector512<T> IsSubnormal<T>(Vector512<T> vector);

  /// <summary>Determines which elements in a vector are zero.</summary>
  /// <param name="vector">The vector to be checked.</param>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if the corresponding elements in `vector` were zero.</returns>
  public static Vector512<T> IsZero<T>(Vector512<T> vector);

  /// <summary>Determines the index of the last element in a vector that is equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>The index into `vector` representing the last element that was equal to `value`; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOf<T>(Vector512<T> vector, T value);

  /// <summary>Determines the index of the last element in a vector that has all bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>The index into `vector` representing the last element that had all bits set; otherwise, `-1` if no such element exists.</returns>
  public static int LastIndexOfWhereAllBitsSet<T>(Vector512<T> vector);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector512<double> Lerp(Vector512<double> x, Vector512<double> y, Vector512<double> amount);

  /// <summary>Performs a linear interpolation between two vectors based on the given weighting.</summary>
  /// <param name="x">The first vector.</param>
  /// <param name="y">The second vector.</param>
  /// <param name="amount">A value between 0 and 1 that indicates the weight of `y`.</param>
  /// <returns>The interpolated vector.</returns>
  public static Vector512<float> Lerp(Vector512<float> x, Vector512<float> y, Vector512<float> amount);

  /// <summary>Compares two vectors to determine if all elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than the corresponding element in `right`.</returns>
  public static bool LessThanAll<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if any elements are less.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than the corresponding element in `right`.</returns>
  public static bool LessThanAny<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if all elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if all elements in `left` were less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAll<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine if any elements are less or equal.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>`true` if any elements in `left` was less than or equal to the corresponding element in `right`.</returns>
  public static bool LessThanOrEqualAny<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine which is less or equal on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less or equal.</returns>
  public static Vector512<T> LessThanOrEqual<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to determine which is less on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `left`.</param>
  /// <param name="right">The vector to compare with `right`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are all-bits-set or zero, depending on if which of the corresponding elements in `left` and `right` were less.</returns>
  public static Vector512<T> LessThan<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector512<T> Load<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector512<T> LoadAligned<T>(T* source);

  /// <summary>Loads a vector from the given aligned source.</summary>
  /// <param name="source">The aligned source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector512<T> LoadAlignedNonTemporal<T>(T* source);

  /// <summary>Loads a vector from the given source.</summary>
  /// <param name="source">The source from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source`.</returns>
  public static Vector512<T> LoadUnsafe<T>(in T source);

  /// <summary>Loads a vector from the given source and element offset.</summary>
  /// <param name="source">The source to which `elementOffset` will be added before loading the vector.</param>
  /// <param name="elementOffset">The element offset from `source` from which the vector will be loaded.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` (`T`) is not supported.</exception>
  /// <returns>The vector loaded from `source` plus `elementOffset`.</returns>
  public static Vector512<T> LoadUnsafe<T>(in T source, UIntPtr elementOffset);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector512<double> Log(Vector512<double> vector);

  /// <summary>Computes the log of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log computed.</param>
  /// <returns>A vector whose elements are the log of the elements in `vector`.</returns>
  public static Vector512<float> Log(Vector512<float> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector512<double> Log2(Vector512<double> vector);

  /// <summary>Computes the log2 of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its log2 computed.</param>
  /// <returns>A vector whose elements are the log2 of the elements in `vector`.</returns>
  public static Vector512<float> Log2(Vector512<float> vector);

  /// <summary>Computes the maximum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the maximum of the corresponding elements in `left` and `right`.</returns>
  public static Vector512<T> Max<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to compute which has the greater magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MaxMagnitude<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a greater magnitude than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MaxMagnitudeNumber<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compare two vectors to determine which is greater on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MaxNative<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is greater and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is greater than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MaxNumber<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Computes the minimum of two vectors on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the minimum of the corresponding elements in `left` and `right`.</returns>
  public static Vector512<T> Min<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors to compute which has the lesser magnitude on a per-element basis.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MinMagnitude<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it has a lesser magnitude than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MinMagnitudeNumber<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compare two vectors to determine which is lesser on a per-element basis using platform specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MinNative<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Compares two vectors, on a per-element basis, to compute which is lesser and returning the other value if an element is `NaN`.</summary>
  /// <param name="left">The vector to compare with `right`.</param>
  /// <param name="right">The vector to compare with `left`.</param>
  /// <returns>A vector where the corresponding element comes from `left` if it is lesser than `right`; otherwise, `right`.</returns>
  public static Vector512<T> MinNumber<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Multiplies two vectors to compute their element-wise product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The element-wise product of `left` and `right`.</returns>
  public static Vector512<T> Multiply<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The vector to multiply with `right`.</param>
  /// <param name="right">The scalar to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector512<T> Multiply<T>(Vector512<T> left, T right);

  /// <summary>Multiplies a vector by a scalar to compute their product.</summary>
  /// <param name="left">The scalar to multiply with `right`.</param>
  /// <param name="right">The vector to multiply with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The product of `left` and `right`.</returns>
  public static Vector512<T> Multiply<T>(T left, Vector512<T> right);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector512<double> MultiplyAddEstimate(Vector512<double> left, Vector512<double> right, Vector512<double> addend);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The vector to be multiplied with `right`.</param>
  /// <param name="right">The vector to be multiplied with `left`.</param>
  /// <param name="addend">The vector to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static Vector512<float> MultiplyAddEstimate(Vector512<float> left, Vector512<float> right, Vector512<float> addend);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector512` instances into one `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector512<float> Narrow(Vector512<double> lower, Vector512<double> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector512` instances into one `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector512<sbyte> Narrow(Vector512<short> lower, Vector512<short> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector512` instances into one `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector512<short> Narrow(Vector512<int> lower, Vector512<int> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector512` instances into one `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector512<int> Narrow(Vector512<long> lower, Vector512<long> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector512` instances into one `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector512<byte> Narrow(Vector512<ushort> lower, Vector512<ushort> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector512` instances into one `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector512<ushort> Narrow(Vector512<uint> lower, Vector512<uint> upper);

  /// <summary>Narrows two `System.Runtime.Intrinsics.Vector512` instances into one `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` containing elements narrowed from `lower` and `upper`.</returns>
  public static Vector512<uint> Narrow(Vector512<ulong> lower, Vector512<ulong> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector512<float> NarrowWithSaturation(Vector512<double> lower, Vector512<double> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector512<sbyte> NarrowWithSaturation(Vector512<short> lower, Vector512<short> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector512<short> NarrowWithSaturation(Vector512<int> lower, Vector512<int> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector512<int> NarrowWithSaturation(Vector512<long> lower, Vector512<long> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector512<byte> NarrowWithSaturation(Vector512<ushort> lower, Vector512<ushort> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector512<ushort> NarrowWithSaturation(Vector512<uint> lower, Vector512<uint> upper);

  /// <summary>Narrows two vector of `` instances into one vector of `` using a saturating conversion.</summary>
  /// <param name="lower">The vector that will be narrowed to the lower half of the result vector.</param>
  /// <param name="upper">The vector that will be narrowed to the upper half of the result vector.</param>
  /// <returns>A vector of `` containing elements narrowed with saturation from `lower` and `upper`.</returns>
  public static Vector512<uint> NarrowWithSaturation(Vector512<ulong> lower, Vector512<ulong> upper);

  /// <summary>Negates a vector.</summary>
  /// <param name="vector">The vector to negate.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the negation of the corresponding elements in `vector`.</returns>
  public static Vector512<T> Negate<T>(Vector512<T> vector);

  /// <summary>Determines if no elements of a vector are equal to a given value.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <param name="value">The value to check for in `vector`</param>
  /// <returns>`true` if no elements of `vector` are equal to `value`; otherwise, `false`.</returns>
  public static bool None<T>(Vector512<T> vector, T value);

  /// <summary>Determines if no elements of a vector have all their bits set.</summary>
  /// <param name="vector">The vector whose elements are being checked.</param>
  /// <returns>`true` if no elements of `vector` have all their bits set; otherwise, `false`.</returns>
  public static bool NoneWhereAllBitsSet<T>(Vector512<T> vector);

  /// <summary>Computes the ones-complement of a vector.</summary>
  /// <param name="vector">The vector whose ones-complement is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the ones-complement of the corresponding elements in `vector`.</returns>
  public static Vector512<T> OnesComplement<T>(Vector512<T> vector);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector512<double> RadiansToDegrees(Vector512<double> radians);

  /// <summary>Converts a given vector from radians to degrees.</summary>
  /// <param name="radians">The vector to convert to degrees.</param>
  /// <returns>The vector of `radians` converted to degrees.</returns>
  public static Vector512<float> RadiansToDegrees(Vector512<float> radians);

  /// <summary>Call `Vector512.Round(vector)` to obtain a `Vector512&lt;double&gt;` value.</summary>
  public static Vector512<double> Round(Vector512<double> vector);

  /// <summary>Call `Vector512.Round(vector)` to obtain a `Vector512&lt;float&gt;` value.</summary>
  public static Vector512<float> Round(Vector512<float> vector);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector512<double> Round(Vector512<double> vector, MidpointRounding mode);

  /// <summary>Rounds each element in a vector to the nearest integer using the specified rounding mode.</summary>
  /// <param name="vector">The vector to round.</param>
  /// <param name="mode">The mode under which `vector` should be rounded.</param>
  /// <returns>The result of rounding each element in `vector` to the nearest integer using `mode`.</returns>
  public static Vector512<float> Round(Vector512<float> vector, MidpointRounding mode);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<byte> ShiftLeft(Vector512<byte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<short> ShiftLeft(Vector512<short> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<int> ShiftLeft(Vector512<int> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<long> ShiftLeft(Vector512<long> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<IntPtr> ShiftLeft(Vector512<IntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<UIntPtr> ShiftLeft(Vector512<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<sbyte> ShiftLeft(Vector512<sbyte> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<ushort> ShiftLeft(Vector512<ushort> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<uint> ShiftLeft(Vector512<uint> vector, int shiftCount);

  /// <summary>Shifts each element of a vector left by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted left by `shiftCount`.</returns>
  public static Vector512<ulong> ShiftLeft(Vector512<ulong> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<short> ShiftRightArithmetic(Vector512<short> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<int> ShiftRightArithmetic(Vector512<int> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<long> ShiftRightArithmetic(Vector512<long> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<IntPtr> ShiftRightArithmetic(Vector512<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (signed) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<sbyte> ShiftRightArithmetic(Vector512<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<byte> ShiftRightLogical(Vector512<byte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<short> ShiftRightLogical(Vector512<short> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<int> ShiftRightLogical(Vector512<int> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<long> ShiftRightLogical(Vector512<long> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<IntPtr> ShiftRightLogical(Vector512<IntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<UIntPtr> ShiftRightLogical(Vector512<UIntPtr> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<sbyte> ShiftRightLogical(Vector512<sbyte> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<ushort> ShiftRightLogical(Vector512<ushort> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<uint> ShiftRightLogical(Vector512<uint> vector, int shiftCount);

  /// <summary>Shifts (unsigned) each element of a vector right by the specified amount.</summary>
  /// <param name="vector">The vector whose elements are to be shifted.</param>
  /// <param name="shiftCount">The number of bits by which to shift each element.</param>
  /// <returns>A vector whose elements where shifted right by `shiftCount`.</returns>
  public static Vector512<ulong> ShiftRightLogical(Vector512<ulong> vector, int shiftCount);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<byte> Shuffle(Vector512<byte> vector, Vector512<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<double> Shuffle(Vector512<double> vector, Vector512<long> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<short> Shuffle(Vector512<short> vector, Vector512<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<int> Shuffle(Vector512<int> vector, Vector512<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<long> Shuffle(Vector512<long> vector, Vector512<long> indices);

  /// <summary>Call `Vector512.Shuffle(vector, indices)` to obtain a `Vector512&lt;IntPtr&gt;` value.</summary>
  public static Vector512<IntPtr> Shuffle(Vector512<IntPtr> vector, Vector512<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<sbyte> Shuffle(Vector512<sbyte> vector, Vector512<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<float> Shuffle(Vector512<float> vector, Vector512<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<ushort> Shuffle(Vector512<ushort> vector, Vector512<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<uint> Shuffle(Vector512<uint> vector, Vector512<uint> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<ulong> Shuffle(Vector512<ulong> vector, Vector512<ulong> indices);

  /// <summary>Call `Vector512.Shuffle(vector, indices)` to obtain a `Vector512&lt;UIntPtr&gt;` value.</summary>
  public static Vector512<UIntPtr> Shuffle(Vector512<UIntPtr> vector, Vector512<UIntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices. Behavior is platform-dependent for out-of-range indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<byte> ShuffleNative(Vector512<byte> vector, Vector512<byte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<double> ShuffleNative(Vector512<double> vector, Vector512<long> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<short> ShuffleNative(Vector512<short> vector, Vector512<short> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<int> ShuffleNative(Vector512<int> vector, Vector512<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<long> ShuffleNative(Vector512<long> vector, Vector512<long> indices);

  /// <summary>Call `Vector512.ShuffleNative(vector, indices)` to obtain a `Vector512&lt;IntPtr&gt;` value.</summary>
  public static Vector512<IntPtr> ShuffleNative(Vector512<IntPtr> vector, Vector512<IntPtr> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices. Behavior is platform-dependent for out-of-range indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<sbyte> ShuffleNative(Vector512<sbyte> vector, Vector512<sbyte> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<float> ShuffleNative(Vector512<float> vector, Vector512<int> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<ushort> ShuffleNative(Vector512<ushort> vector, Vector512<ushort> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<uint> ShuffleNative(Vector512<uint> vector, Vector512<uint> indices);

  /// <summary>Creates a new vector by selecting values from an input vector using a set of indices.</summary>
  /// <param name="vector">The input vector from which values are selected.</param>
  /// <param name="indices">The per-element indices used to select a value from `vector`.</param>
  /// <returns>A new vector containing the values from `vector` selected by the given `indices`.</returns>
  public static Vector512<ulong> ShuffleNative(Vector512<ulong> vector, Vector512<ulong> indices);

  /// <summary>Call `Vector512.ShuffleNative(vector, indices)` to obtain a `Vector512&lt;UIntPtr&gt;` value.</summary>
  public static Vector512<UIntPtr> ShuffleNative(Vector512<UIntPtr> vector, Vector512<UIntPtr> indices);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector512<double> Sin(Vector512<double> vector);

  /// <summary>Computes the sin of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its Sin computed.</param>
  /// <returns>A vector whose elements are the sin of the elements in `vector`.</returns>
  public static Vector512<float> Sin(Vector512<float> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector512<double>,Vector512<double>> SinCos(Vector512<double> vector);

  /// <summary>Computes the sincos of each element in a vector.</summary>
  /// <param name="vector">The vector that will have its SinCos computed.</param>
  /// <returns>A vector whose elements are the sincos of the elements in `vector`.</returns>
  public static ValueTuple<Vector512<float>,Vector512<float>> SinCos(Vector512<float> vector);

  /// <summary>Computes the square root of a vector on a per-element basis.</summary>
  /// <param name="vector">The vector whose square root is to be computed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A vector whose elements are the square root of the corresponding elements in `vector`.</returns>
  public static Vector512<T> Sqrt<T>(Vector512<T> vector);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void Store<T>(Vector512<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreAligned<T>(Vector512<T> source, T* destination);

  /// <summary>Stores a vector at the given aligned destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The aligned destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreAlignedNonTemporal<T>(Vector512<T> source, T* destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination at which `source` will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector512<T> source, ref T destination);

  /// <summary>Stores a vector at the given destination.</summary>
  /// <param name="source">The vector that will be stored.</param>
  /// <param name="destination">The destination to which `elementOffset` will be added before the vector will be stored.</param>
  /// <param name="elementOffset">The element offset from `destination` from which the vector will be stored.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `source` and `destination` (`T`) is not supported.</exception>
  public static void StoreUnsafe<T>(Vector512<T> source, ref T destination, UIntPtr elementOffset);

  /// <summary>Subtracts two vectors to compute their difference.</summary>
  /// <param name="left">The vector from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The difference of `left` and `right`.</returns>
  public static Vector512<T> Subtract<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Subtracts two vectors to compute their element-wise saturated difference.</summary>
  /// <param name="left">The vector to from which `right` will be subtracted.</param>
  /// <param name="right">The vector to subtract from `left`.</param>
  /// <returns>The element-wise saturated difference of `left` and `right`.</returns>
  public static Vector512<T> SubtractSaturate<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Computes the sum of all elements in a vector.</summary>
  /// <param name="vector">The vector whose elements will be summed.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>The sum of all elements in `vector`.</returns>
  public static T Sum<T>(Vector512<T> vector);

  /// <summary>Converts the given vector to a scalar containing the value of the first element.</summary>
  /// <param name="vector">The vector to get the first element from.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A scalar `T` containing the value of the first element.</returns>
  public static T ToScalar<T>(Vector512<T> vector);

  /// <summary>Call `Vector512.Truncate(vector)` to obtain a `Vector512&lt;double&gt;` value.</summary>
  public static Vector512<double> Truncate(Vector512<double> vector);

  /// <summary>Call `Vector512.Truncate(vector)` to obtain a `Vector512&lt;float&gt;` value.</summary>
  public static Vector512<float> Truncate(Vector512<float> vector);

  /// <summary>Tries to copy a `System.Numerics.Vector` to a given span.</summary>
  /// <param name="vector">The vector to copy.</param>
  /// <param name="destination">The span to which `destination` is copied.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` and `destination` (`T`) is not supported.</exception>
  /// <returns>`true` if `vector` was successfully copied to `destination`; otherwise, `false` if the length of `destination` is less than `System.Runtime.Intrinsics.Vector512.Count`.</returns>
  public static bool TryCopyTo<T>(Vector512<T> vector, Span<T> destination);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector512` into two `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector512<ushort>,Vector512<ushort>> Widen(Vector512<byte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector512` into two `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector512<int>,Vector512<int>> Widen(Vector512<short> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector512` into two `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector512<long>,Vector512<long>> Widen(Vector512<int> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector512` into two `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector512<short>,Vector512<short>> Widen(Vector512<sbyte> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector512` into two `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector512<double>,Vector512<double>> Widen(Vector512<float> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector512` into two `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector512<uint>,Vector512<uint>> Widen(Vector512<ushort> source);

  /// <summary>Widens a `System.Runtime.Intrinsics.Vector512` into two `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A pair of vectors that contain the widened lower and upper halves of `source`.</returns>
  public static ValueTuple<Vector512<ulong>,Vector512<ulong>> Widen(Vector512<uint> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector512<ushort> WidenLower(Vector512<byte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector512<int> WidenLower(Vector512<short> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector512<long> WidenLower(Vector512<int> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector512<short> WidenLower(Vector512<sbyte> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector512<double> WidenLower(Vector512<float> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector512<uint> WidenLower(Vector512<ushort> source);

  /// <summary>Widens the lower half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened lower half of `source`.</returns>
  public static Vector512<ulong> WidenLower(Vector512<uint> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector512<ushort> WidenUpper(Vector512<byte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector512<int> WidenUpper(Vector512<short> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector512<long> WidenUpper(Vector512<int> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector512<short> WidenUpper(Vector512<sbyte> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector512<double> WidenUpper(Vector512<float> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector512<uint> WidenUpper(Vector512<ushort> source);

  /// <summary>Widens the upper half of a `System.Runtime.Intrinsics.Vector512` into a `System.Runtime.Intrinsics.Vector512`.</summary>
  /// <param name="source">The vector whose elements are to be widened.</param>
  /// <returns>A vector that contains the widened upper half of `source`.</returns>
  public static Vector512<ulong> WidenUpper(Vector512<uint> source);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` with the element at the specified index set to the specified value and the remaining elements set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the remaining elements from.</param>
  /// <param name="index">The index of the element to set.</param>
  /// <param name="value">The value to set the element to.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A `System.Runtime.Intrinsics.Vector512` with the value of the element at `index` set to `value` and the remaining elements set to the same value as that in `vector`.</returns>
  public static Vector512<T> WithElement<T>(Vector512<T> vector, int index, T value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` with the lower 256-bits set to the specified value and the upper 256-bits set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the upper 256-bits from.</param>
  /// <param name="value">The value of the lower 256-bits as a `System.Runtime.Intrinsics.Vector256`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` with the lower 256-bits set to `value` and the upper 256-bits set to the same value as that in `vector`.</returns>
  public static Vector512<T> WithLower<T>(Vector512<T> vector, Vector256<T> value);

  /// <summary>Creates a new `System.Runtime.Intrinsics.Vector512` with the upper 256-bits set to the specified value and the lower 256-bits set to the same value as that in the given vector.</summary>
  /// <param name="vector">The vector to get the lower 256-bits from.</param>
  /// <param name="value">The value of the upper 256-bits as a `System.Runtime.Intrinsics.Vector256`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `vector` (`T`) is not supported.</exception>
  /// <returns>A new `System.Runtime.Intrinsics.Vector512` with the upper 256-bits set to `value` and the lower 256-bits set to the same value as that in `vector`.</returns>
  public static Vector512<T> WithUpper<T>(Vector512<T> vector, Vector256<T> value);

  /// <summary>Computes the exclusive-or of two vectors.</summary>
  /// <param name="left">The vector to exclusive-or with `right`.</param>
  /// <param name="right">The vector to exclusive-or with `left`.</param>
  /// <exception cref="T:System.NotSupportedException">The type of `left` and `right` (`T`) is not supported.</exception>
  /// <returns>The exclusive-or of `left` and `right`.</returns>
  public static Vector512<T> Xor<T>(Vector512<T> left, Vector512<T> right);

  /// <summary>Read the E value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> E { get; }

  /// <summary>Read the Pi value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> Pi { get; }

  /// <summary>Read the Tau value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> Tau { get; }

  /// <summary>Read the Epsilon value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> Epsilon { get; }

  /// <summary>Read the NaN value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> NaN { get; }

  /// <summary>Read the NegativeInfinity value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> NegativeInfinity { get; }

  /// <summary>Read the NegativeZero value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> NegativeZero { get; }

  /// <summary>Read the PositiveInfinity value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> PositiveInfinity { get; }

  /// <summary>Read the NegativeOne value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> NegativeOne { get; }

  /// <summary>Read the SignSequence value for each element of a `Vector512&lt;T&gt;` vector. The element type must support this numeric constant.</summary>
  public static Vector512<T> SignSequence { get; }
}
