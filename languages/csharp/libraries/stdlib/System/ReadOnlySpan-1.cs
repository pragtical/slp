using System;

/// <summary>Provides a type-safe and memory-safe read-only representation of a contiguous region of arbitrary memory.</summary>
public struct ReadOnlySpan<T> {

  /// <summary>Returns an empty `System.ReadOnlySpan`.</summary>
  /// <returns>An empty `System.ReadOnlySpan`.</returns>
  public static ReadOnlySpan<T> Empty { get; }

  /// <summary>Returns a value that indicates the current read-only span is empty.</summary>
  /// <returns>`true` when the current span is empty; otherwise `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets an item from the read-only span at the specified zero-based index.</summary>
  /// <param name="index">The zero-based index of the element to get.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is less then zero or greater than or equal to `System.ReadOnlySpan.Length`.</exception>
  /// <returns>The element from the read-only span.</returns>
  public T Item { get; }

  /// <summary>The number of items in the read-only span.</summary>
  /// <returns>The number of items.</returns>
  public int Length { get; }

  /// <summary>Creates a new `System.ReadOnlySpan` from a specified number of `T` elements starting at a specified memory address.</summary>
  /// <param name="pointer">A pointer to the starting address of a specified number of `T` elements in memory.</param>
  /// <param name="length">The number of `T` elements to be included in the `System.ReadOnlySpan`.</param>
  /// <exception cref="T:System.ArgumentException">`T` is a reference type or contains references and therefore cannot be stored in unmanaged memory.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is negative.</exception>
  public ReadOnlySpan(void* pointer, int length);

  /// <summary>Creates a new `System.ReadOnlySpan` of length 1 around the specified reference.</summary>
  /// <param name="reference">A reference to data.</param>
  public ReadOnlySpan(in T reference);

  /// <summary>Creates a new `System.ReadOnlySpan` over the entirety of a specified array.</summary>
  /// <param name="array">The array from which to create the `System.ReadOnlySpan`.</param>
  public ReadOnlySpan(T[] array);

  /// <summary>Creates a new `System.ReadOnlySpan` that includes a specified number of elements of an array starting at a specified index.</summary>
  /// <param name="array">The array from which to create the `System.ReadOnlySpan`.</param>
  /// <param name="start">The zero-based index of the first element to include.</param>
  /// <param name="length">The number of elements to include.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`array` is `null`, but `start` or `length` is non-zero. -or- `start` is outside the bounds of the array. -or- `start` and `length` exceeds the number of elements in the array.</exception>
  public ReadOnlySpan(T[] array, int start, int length);

  /// <summary>Casts a read-only span of `TDerived` to a read-only span of `T`.</summary>
  /// <param name="items">The source read-only span. No copy is made.</param>
  /// <returns>A read-only span with elements cast to the new type.</returns>
  public static ReadOnlySpan<T> CastUp<TDerived>(ReadOnlySpan<TDerived> items);

  /// <summary>Copies the contents of this `System.ReadOnlySpan` into a destination `System.Span`.</summary>
  /// <param name="destination">The span to copy items into.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is shorter than the source `System.ReadOnlySpan`.</exception>
  public void CopyTo(Span<T> destination);

  /// <summary>Not supported. Throws a `System.NotSupportedException`.</summary>
  /// <param name="obj">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">Always thrown by this method.</exception>
  /// <returns>Not supported.</returns>
  public bool Equals(object obj);

  /// <summary>Returns an enumerator for this `System.ReadOnlySpan`.</summary>
  /// <returns>An enumerator for this read-only span.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Not supported. Throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Always thrown by this method.</exception>
  /// <returns>Not supported.</returns>
  public int GetHashCode();

  /// <summary>Returns a read-only reference to an object of type T that can be used for pinning. This method is intended to support .NET compilers and is not intended to be called by user code.</summary>
  /// <returns>A reference to the element of the span at index 0, or `null` if the span is empty.</returns>
  public T GetPinnableReference();

  /// <summary>Forms a slice out of the current read-only span that begins at a specified index.</summary>
  /// <param name="start">The zero-based index at which to begin the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is greater than the number of items in the read-only span.</exception>
  /// <returns>A span that consists of all elements of the current span from `start` to the end of the span.</returns>
  public ReadOnlySpan<T> Slice(int start);

  /// <summary>Forms a slice out of the current read-only span starting at a specified index for a specified length.</summary>
  /// <param name="start">The zero-based index at which to begin this slice.</param>
  /// <param name="length">The desired length for the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than zero or greater than `System.Span.Length`.</exception>
  /// <returns>A read-only span that consists of `length` elements from the current span starting at `start`.</returns>
  public ReadOnlySpan<T> Slice(int start, int length);

  /// <summary>Copies the contents of this read-only span into a new array.</summary>
  /// <returns>An array containing the data in the current span.</returns>
  public T[] ToArray();

  /// <summary>Returns the string representation of this `System.ReadOnlySpan`.</summary>
  /// <returns>The string representation of this instance.</returns>
  public string ToString();

  /// <summary>Attempts to copy the contents of this `System.ReadOnlySpan` into a `System.Span` and returns a value to indicate whether or not the operation succeeded.</summary>
  /// <param name="destination">The target of the copy operation.</param>
  /// <returns>`true` if the copy operation succeeded; otherwise, `false`.</returns>
  public bool TryCopyTo(Span<T> destination);

  /// <summary>Provides an enumerator for the elements of a `System.ReadOnlySpan`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets a reference to the item at the current position of the enumerator.</summary>
    /// <returns>The element in the `System.ReadOnlySpan` at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Advances the enumerator to the next item of the `System.ReadOnlySpan`.</summary>
    /// <returns>`true` if the enumerator successfully advanced to the next item; `false` if the end of the span has been passed.</returns>
    public bool MoveNext();
  }
}
