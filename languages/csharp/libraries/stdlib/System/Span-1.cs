using System;

/// <summary>Provides a type-safe and memory-safe representation of a contiguous region of arbitrary memory.</summary>
public struct Span<T> {

  /// <summary>Returns an empty `System.Span` object.</summary>
  /// <returns>An empty `System.Span` object.</returns>
  public static Span<T> Empty { get; }

  /// <summary>Returns a value that indicates whether the current `System.Span` is empty.</summary>
  /// <returns>`true` if the current span is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the element at the specified zero-based index.</summary>
  /// <param name="index">The zero-based index of the element.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is less than zero or greater than or equal to `System.Span.Length`.</exception>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; }

  /// <summary>Returns the length of the current span.</summary>
  /// <returns>The length of the current span.</returns>
  public int Length { get; }

  /// <summary>Creates a new `System.Span` object from a specified number of `T` elements starting at a specified memory address.</summary>
  /// <param name="pointer">A pointer to the starting address of a specified number of `T` elements in memory.</param>
  /// <param name="length">The number of `T` elements to be included in the `System.Span`.</param>
  /// <exception cref="T:System.ArgumentException">`T` is a reference type or contains pointers and therefore cannot be stored in unmanaged memory.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is negative.</exception>
  public Span(void* pointer, int length);

  /// <summary>Creates a new `System.Span` of length 1 around the specified reference.</summary>
  /// <param name="reference">A reference to data.</param>
  public Span(ref T reference);

  /// <summary>Creates a new `System.Span` object over the entirety of a specified array.</summary>
  /// <param name="array">The array from which to create the `System.Span` object.</param>
  /// <exception cref="T:System.ArrayTypeMismatchException">`T` is a reference type, and `array` is not an array of type `T`.</exception>
  public Span(T[] array);

  /// <summary>Creates a new `System.Span` object that includes a specified number of elements of an array starting at a specified index.</summary>
  /// <param name="array">The source array.</param>
  /// <param name="start">The zero-based index of the first element to include in the new `System.Span`.</param>
  /// <param name="length">The number of elements to include in the new `System.Span`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`array` is `null`, but `start` or `length` is non-zero. -or- `start` is outside the bounds of the array. -or- `start` and `length` exceeds the number of elements in the array.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">`T` is a reference type, and `array` is not an array of type `T`.</exception>
  public Span(T[] array, int start, int length);

  /// <summary>Clears the contents of this `System.Span` object.</summary>
  public void Clear();

  /// <summary>Copies the contents of this `System.Span` into a destination `System.Span`.</summary>
  /// <param name="destination">The destination `System.Span` object.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is shorter than the source `System.Span`.</exception>
  public void CopyTo(Span<T> destination);

  /// <summary>Calls to this method are not supported.</summary>
  /// <param name="obj">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">Calls to this method are not supported.</exception>
  /// <returns>Calls to this method are not supported.</returns>
  public bool Equals(object obj);

  /// <summary>Fills the elements of this span with a specified value.</summary>
  /// <param name="value">The value to assign to each element of the span.</param>
  public void Fill(T value);

  /// <summary>Returns an enumerator for this `System.Span`.</summary>
  /// <returns>An enumerator for this span.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Calls to this method are not supported.</exception>
  /// <returns>Calls to this method always throw a `System.NotSupportedException`.</returns>
  public int GetHashCode();

  /// <summary>Returns a reference to an object of type T that can be used for pinning. This method is intended to support .NET compilers and is not intended to be called by user code.</summary>
  /// <returns>A reference to the element of the span at index 0, or `null` if the span is empty.</returns>
  public T GetPinnableReference();

  /// <summary>Forms a slice out of the current span that begins at a specified index.</summary>
  /// <param name="start">The zero-based index at which to begin the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than zero or greater than `System.Span.Length`.</exception>
  /// <returns>A span that consists of all elements of the current span from `start` to the end of the span.</returns>
  public Span<T> Slice(int start);

  /// <summary>Forms a slice out of the current span starting at a specified index for a specified length.</summary>
  /// <param name="start">The zero-based index at which to begin this slice.</param>
  /// <param name="length">The desired length for the slice.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` or `start` + `length` is less than zero or greater than `System.Span.Length`.</exception>
  /// <returns>A span that consists of `length` elements from the current span starting at `start`.</returns>
  public Span<T> Slice(int start, int length);

  /// <summary>Copies the contents of this span into a new array.</summary>
  /// <returns>An array containing the data in the current span.</returns>
  public T[] ToArray();

  /// <summary>Returns the string representation of this `System.Span` object.</summary>
  /// <returns>The string representation of this `System.Span` object.</returns>
  public string ToString();

  /// <summary>Attempts to copy the current `System.Span` to a destination `System.Span` and returns a value that indicates whether the copy operation succeeded.</summary>
  /// <param name="destination">The target of the copy operation.</param>
  /// <returns>`true` if the copy operation succeeded; otherwise, `false`.</returns>
  public bool TryCopyTo(Span<T> destination);

  /// <summary>Provides an enumerator for the elements of a `System.Span`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets a reference to the item at the current position of the enumerator.</summary>
    /// <returns>The element in the `System.Span` at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Advances the enumerator to the next item of the `System.Span`.</summary>
    /// <returns>`true` if the enumerator successfully advanced to the next item; `false` if the end of the span has been passed.</returns>
    public bool MoveNext();
  }
}
