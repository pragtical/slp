using System;

/// <summary>Represents a contiguous region of memory, similar to `System.ReadOnlySpan`. Unlike `System.ReadOnlySpan`, it is not a byref-like type.</summary>
public struct ReadOnlyMemory<T> {

  /// <summary>Gets an empty `System.ReadOnlyMemory`.</summary>
  /// <returns>An empty read-only memory region.</returns>
  public static ReadOnlyMemory<T> Empty { get; }

  /// <summary>Gets a value that indicates whether this read-only memory region is empty.</summary>
  /// <returns>`true` if the read-only memory region is empty (that is, its `System.ReadOnlyMemory.Length` is 0); otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the number of items in the memory region.</summary>
  /// <returns>The number of items in the memory region.</returns>
  public int Length { get; }

  /// <summary>Gets a span from the memory region.</summary>
  /// <returns>A memory span.</returns>
  public ReadOnlySpan<T> Span { get; }

  /// <summary>Creates a new memory region over the entirety of the target array.</summary>
  /// <param name="array">The target array.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`array` is covariant, and the type of array is not exactly `T[]`.</exception>
  public ReadOnlyMemory(T[] array);

  /// <summary>Creates a new memory region over the portion of the target array beginning at a specified position and including a specified number of elements.</summary>
  /// <param name="array">The target array.</param>
  /// <param name="start">The index at which to begin the memory region.</param>
  /// <param name="length">The number of items in the memory region.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`array` is covariant, and the type of array is not exactly `T[]`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` identify a position outside the range of the array.</exception>
  public ReadOnlyMemory(T[] array, int start, int length);

  /// <summary>Copies the contents of the read-only memory region into a destination memory region.</summary>
  /// <param name="destination">The memory region to copy items into.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is smaller than the source memory region.</exception>
  public void CopyTo(Memory<T> destination);

  /// <summary>Determines whether the specified object is equal to the current read-only memory region.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the current instance and a specified `System.ReadOnlyMemory` objects are equal.</summary>
  /// <param name="other">The read-only memory to compare.</param>
  /// <returns>`true` if the current instance and `other` are equal; otherwise, `false`.</returns>
  public bool Equals(ReadOnlyMemory<T> other);

  /// <summary>Returns the hash code for this `System.ReadOnlyMemory`.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Creates a handle for the memory.</summary>
  /// <exception cref="T:System.ArgumentException">An instance with nonprimitive (non-blittable) members cannot be pinned.</exception>
  /// <returns>A handle for the memory.</returns>
  public MemoryHandle Pin();

  /// <summary>Forms a slice out of the given memory region, beginning at a specified position and continuing to its end.</summary>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than 0 or greater than `System.ReadOnlyMemory.Length`.</exception>
  /// <returns>A read-only memory region representing the desired slice.</returns>
  public ReadOnlyMemory<T> Slice(int start);

  /// <summary>Forms a slice out of the given memory region starting at `start` position for `length` elements.</summary>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="length">The desired length for the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start`, `length`, or `start` + `length` are outside the range of the current instance.</exception>
  /// <returns>A read-only memory region representing the desired slice.</returns>
  public ReadOnlyMemory<T> Slice(int start, int length);

  /// <summary>Copies the contents from the memory region into a new array.</summary>
  /// <returns>An array.</returns>
  public T[] ToArray();

  /// <summary>Returns the string representation of this read-only memory instance.</summary>
  /// <returns>For `System.ReadOnlyMemory` with char elements, returns an instance of string that represents the characters pointed to by the memory. Otherwise, returns a `System.String` with the name of the type and the number of elements.</returns>
  public string ToString();

  /// <summary>Tries to copy the contents of the readonly-only memory into the destination and returns a value that indicates whether the copy operation succeeded.</summary>
  /// <param name="destination">The memory region to copy items into.</param>
  /// <returns>`true` if the copy operation succeeded. `false` if `destination` is smaller than the current instance, and no data is written to `destination`.</returns>
  public bool TryCopyTo(Memory<T> destination);
}
