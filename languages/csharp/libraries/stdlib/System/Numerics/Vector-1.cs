using System.Numerics;

/// <summary>Represents a single vector of a specified numeric type that is suitable for low-level optimization of parallel algorithms.</summary>
public struct Vector<T> {

  /// <summary>Gets a new `System.Numerics.Vector` with all bits set to 1.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the current instance (`T`) is not supported.</exception>
  public static Vector<T> AllBitsSet { get; }

  /// <summary>Returns the number of elements stored in the vector.</summary>
  /// <exception cref="T:System.NotSupportedException">Access to the property getter via reflection is not supported. -or- .NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>The number of elements stored in the vector.</returns>
  public static int Count { get; }

  /// <summary>Gets a new `System.Numerics.Vector` with the elements set to their index.</summary>
  /// <exception cref="T:System.NotSupportedException">The type of the vector (`T`) is not supported.</exception>
  public static Vector<T> Indices { get; }

  /// <summary>Gets a value that indicates whether `T` is supported.</summary>
  /// <returns>`true` if `T` is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Gets the element at a specified index.</summary>
  /// <param name="index">The index of the element to return.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is less than zero. -or- `index` is greater than or equal to `System.Numerics.Vector.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The element at index `index`.</returns>
  public T Item { get; }

  /// <summary>Returns a vector containing all ones.</summary>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>A vector containing all ones.</returns>
  public static Vector<T> One { get; }

  /// <summary>Returns a vector containing all zeroes.</summary>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>A vector containing all zeroes.</returns>
  public static Vector<T> Zero { get; }

  /// <summary>Constructs a vector from the given read-only span of bytes.</summary>
  /// <param name="values">A read-only span of bytes that contains the values to add to the vector. The span must contain at least `System.Numerics.Vector.Count` elements and only the first `System.Numerics.Vector.Count` elements are used.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`values` did not contain at least `System.Numerics.Vector.Count` elements.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `sizeof(`System.Numerics.Vector`)`.</exception>
  public Vector(ReadOnlySpan<byte> values);

  /// <summary>Constructs a vector from the given `System.ReadOnlySpan`.</summary>
  /// <param name="values">The values to add to the vector, as a read-only span of objects of type `T`. The span must contain at least `System.Numerics.Vector.Count` elements and only the first `System.Numerics.Vector.Count` elements are used.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`values` did not contain at least `System.Numerics.Vector.Count` elements.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Numerics.Vector.Count`.</exception>
  public Vector(ReadOnlySpan<T> values);

  /// <summary>Constructs a vector from the given `System.Span`.</summary>
  /// <param name="values">The values to add to the vector, as a span of objects of type T. The span must contain at least `System.Numerics.Vector.Count` elements and only the first `System.Numerics.Vector.Count` elements are used.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`values` did not contain at least `System.Numerics.Vector.Count` elements.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Numerics.Vector.Count`.</exception>
  public Vector(Span<T> values);

  /// <summary>Creates a vector whose components are of a specified type.</summary>
  /// <param name="value">The numeric type that defines the type of the components in the vector.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  public Vector(T value);

  /// <summary>Creates a vector from a specified array.</summary>
  /// <param name="values">The values to add to the vector, as an array of objects of type T. The array must contain at least `System.Numerics.Vector.Count` elements and only the first `System.Numerics.Vector.Count` elements are used.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values` is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  public Vector(T[] values);

  /// <summary>Creates a vector from a specified array starting at a specified index position.</summary>
  /// <param name="values">The values to add to the vector, as an array of objects of type T. The array must contain at least `System.Numerics.Vector.Count` elements from the specified index and only the first `System.Numerics.Vector.Count` elements are used.</param>
  /// <param name="index">The starting index position from which to create the vector.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is less than zero. -or- The length of `values` minus `index` is less than `System.Numerics.Vector.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`values` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `values`, starting from `index`, is less than `System.Runtime.Intrinsics.Vector128.Count`.</exception>
  public Vector(T[] values, int index);

  /// <summary>Copies the vector to the given `System.Span`.</summary>
  /// <param name="destination">The destination span to which the values are copied. The destination span must be at least size `System.Numerics.Vector.Count`.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source vector is greater than those available in the destination span.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  public void CopyTo(Span<byte> destination);

  /// <summary>Copies the vector to the given span. .</summary>
  /// <param name="destination">The destination span to which the values are copied. The destination span must be at least size `System.Numerics.Vector.Count`.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source vector is greater than those available in the destination span.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  public void CopyTo(Span<T> destination);

  /// <summary>Copies the vector instance to a specified destination array.</summary>
  /// <param name="destination">The array to receive a copy of the vector values.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the current vector is greater than the number of elements available in the `destination` array.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  public void CopyTo(T[] destination);

  /// <summary>Copies the vector instance to a specified destination array starting at a specified index position.</summary>
  /// <param name="destination">The array to receive a copy of the vector values.</param>
  /// <param name="startIndex">The starting index in `destination` at which to begin the copy operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the current instance is greater than the number of elements available from `startIndex` to the end of the `destination` array.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last index in `destination`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <exception cref="T:System.NullReferenceException">`destination` is `null`.</exception>
  public void CopyTo(T[] destination, int startIndex);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified vector.</summary>
  /// <param name="other">The vector to compare with this instance.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>`true` if the current instance and `other` are equal; otherwise, `false`.</returns>
  public bool Equals(Vector<T> other);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. The method returns `false` if `obj` is null, or if `obj` is a vector of a different type than the current instance.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the string representation of this vector using default formatting.</summary>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>The string representation of this vector.</returns>
  public string ToString();

  /// <summary>Returns the string representation of this vector using the specified format string to format individual elements.</summary>
  /// <param name="format">The format of individual elements.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>The string representation of the current instance.</returns>
  public string ToString(string format);

  /// <summary>Returns the string representation of this vector using the specified format string to format individual elements and the specified format provider to define culture-specific formatting.</summary>
  /// <param name="format">The format of individual elements.</param>
  /// <param name="formatProvider">A format provider that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>The string representation of the current instance.</returns>
  public string ToString(string format, IFormatProvider formatProvider);

  /// <summary>Attempts to copy the vector to the given byte span.</summary>
  /// <param name="destination">The destination span to which the values are copied. The destination span must be at least size `System.Numerics.Vector.Count`.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>`true` if the source vector was successfully copied to `destination`. `false` if `destination` is not large enough to hold the source vector.</returns>
  public bool TryCopyTo(Span<byte> destination);

  /// <summary>Attempts to copy the vector to the given `System.Span`.</summary>
  /// <param name="destination">The destination span to which the values are copied. The destination span must be at least size `System.Numerics.Vector.Count`.</param>
  /// <exception cref="T:System.NotSupportedException">.NET 5 and later: Type `T` is not supported.</exception>
  /// <returns>`true` if the source vector was successfully copied to `destination`. `false` if `destination` is not large enough to hold the source vector.</returns>
  public bool TryCopyTo(Span<T> destination);
}
