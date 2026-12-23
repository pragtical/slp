using System;

/// <summary>Represents a contiguous region of memory.</summary>
public struct Memory<T> {

  /// <summary>Returns an empty `System.Memory` object.</summary>
  /// <returns>An empty object.</returns>
  public static Memory<T> Empty { get; }

  /// <summary>Indicates whether the current instance is empty.</summary>
  /// <returns>`true` if the current instance is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the number of items in the current instance.</summary>
  /// <returns>The number of items in the current instance.</returns>
  public int Length { get; }

  /// <summary>Returns a span from the current instance.</summary>
  /// <returns>A span created from the current `System.Memory` object.</returns>
  public Span<T> Span { get; }

  /// <summary>Creates a new `System.Memory` object over the entirety of a specified array.</summary>
  /// <param name="array">The array from which to create the `System.Memory` object.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`T` is a reference type, and `array` is not an array of type `T`. -or- The array is covariant.</exception>
  public Memory(T[] array);

  /// <summary>Creates a new `System.Memory` object that includes a specified number of elements of an array beginning at a specified index.</summary>
  /// <param name="array">The source array.</param>
  /// <param name="start">The index of the first element to include in the new `System.Memory`.</param>
  /// <param name="length">The number of elements to include in the new `System.Memory`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`array` is `null`, but `start` or `length` is non-zero. -or- `start` is outside the bounds of the array. -or- `start` and `length` exceeds the number of elements in the array.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">`T` is a reference type, and `array` is not an array of type `T`.</exception>
  public Memory(T[] array, int start, int length);

  /// <summary>Copies the contents of a `System.Memory` object into a destination `System.Memory` object.</summary>
  /// <param name="destination">The destination `System.Memory` object.</param>
  /// <exception cref="T:System.ArgumentException">The length of `destination` is less than the length of the current instance.</exception>
  public void CopyTo(Memory<T> destination);

  /// <summary>Determines whether the specified `System.Memory` object is equal to the current object.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `other` are equal; otherwise, `false`.</returns>
  public bool Equals(Memory<T> other);

  /// <summary>Determines whether the specified object is equal to the current object.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Creates a handle for the `System.Memory` object.</summary>
  /// <exception cref="T:System.ArgumentException">An instance with non-primitive (non-blittable) members cannot be pinned.</exception>
  /// <returns>A handle for the `System.Memory` object.</returns>
  public MemoryHandle Pin();

  /// <summary>Forms a slice out of the current memory that begins at a specified index.</summary>
  /// <param name="start">The index at which to begin the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than zero or greater than `System.Memory.Length`.</exception>
  /// <returns>An object that contains all elements of the current instance from `start` to the end of the instance.</returns>
  public Memory<T> Slice(int start);

  /// <summary>Forms a slice out of the current memory starting at a specified index for a specified length.</summary>
  /// <param name="start">The index at which to begin the slice.</param>
  /// <param name="length">The number of elements to include in the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than zero or greater than `System.Memory.Length`. -or- `length` is greater than `System.Memory.Length` - `start`</exception>
  /// <returns>An object that contains `length` elements from the current instance starting at `start`.</returns>
  public Memory<T> Slice(int start, int length);

  /// <summary>Copies the contents from the memory into a new array.</summary>
  /// <returns>An array containing the elements in the current memory.</returns>
  public T[] ToArray();

  /// <summary>Returns the string representation of this `System.Memory` object.</summary>
  /// <returns>the string representation of this `System.Memory` object.</returns>
  public string ToString();

  /// <summary>Copies the contents of the memory into a destination `System.Memory` instance.</summary>
  /// <param name="destination">The destination `System.Memory` object.</param>
  /// <returns>`true` if the copy operation succeeds; otherwise, `false`.</returns>
  public bool TryCopyTo(Memory<T> destination);
}
