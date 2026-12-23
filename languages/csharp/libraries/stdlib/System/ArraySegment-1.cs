using System;

/// <summary>Delimits a section of a one-dimensional array.</summary>
public struct ArraySegment<T> {

  /// <summary>Gets the original array containing the range of elements that the array segment delimits.</summary>
  /// <returns>The original array that was passed to the constructor, and that contains the range delimited by the `System.ArraySegment`.</returns>
  public T[] Array { get; }

  /// <summary>Gets the number of elements in the range delimited by the array segment.</summary>
  /// <returns>The number of elements in the range delimited by the `System.ArraySegment`.</returns>
  public int Count { get; }

  /// <summary>Represents the empty array segment. This field is read-only.</summary>
  /// <returns>An array segment of type `T` containing zero elements.</returns>
  public static ArraySegment<T> Empty { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.ArraySegment`.</exception>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; set; }

  /// <summary>Gets the position of the first element in the range delimited by the array segment, relative to the start of the original array.</summary>
  /// <returns>The position of the first element in the range delimited by the `System.ArraySegment`, relative to the start of the original array.</returns>
  public int Offset { get; }

  /// <summary>Initializes a new instance of the `System.ArraySegment` structure that delimits all the elements in the specified array.</summary>
  /// <param name="array">The array to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  public ArraySegment(T[] array);

  /// <summary>Initializes a new instance of the `System.ArraySegment` structure that delimits the specified range of the elements in the specified array.</summary>
  /// <param name="array">The array containing the range of elements to delimit.</param>
  /// <param name="offset">The zero-based index of the first element in the range.</param>
  /// <param name="count">The number of elements in the range.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` and `count` do not specify a valid range in `array`.</exception>
  public ArraySegment(T[] array, int offset, int count);

  /// <summary>Copies the contents of this instance into the specified destination array segment of the same type `T`.</summary>
  /// <param name="destination">The array segment into which the contents of this instance will be copied.</param>
  /// <exception cref="T:System.InvalidOperationException">The underlying array of this instance is `null`. -or- The underlying array of `destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of the underlying array of this instance is larger than the length of the underlying array of `destination`.</exception>
  public void CopyTo(ArraySegment<T> destination);

  /// <summary>Copies the contents of this instance into the specified destination array of the same type `T`.</summary>
  /// <param name="destination">The array of type `T` into which the contents of this instance will be copied.</param>
  /// <exception cref="T:System.InvalidOperationException">The underlying array of this instance is `null`.</exception>
  public void CopyTo(T[] destination);

  /// <summary>Copies the contents of this instance into the specified destination array of the same type `T`, starting at the specified destination index.</summary>
  /// <param name="destination">The array of type `T` into which the contents of this instance will be copied.</param>
  /// <param name="destinationIndex">The index in `destination` at which storing begins.</param>
  /// <exception cref="T:System.InvalidOperationException">The underlying array of this instance is `null`.</exception>
  public void CopyTo(T[] destination, int destinationIndex);

  /// <summary>Determines whether the specified `System.ArraySegment` structure is equal to the current instance.</summary>
  /// <param name="obj">The structure to compare with the current instance.</param>
  /// <returns>`true` if the specified `System.ArraySegment` structure is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(ArraySegment<T> obj);

  /// <summary>Determines whether the specified object is equal to the current instance.</summary>
  /// <param name="obj">The object to be compared with the current instance.</param>
  /// <returns>`true` if the specified object is a `System.ArraySegment` structure and is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns an enumerator that can be used to iterate through the array segment.</summary>
  /// <exception cref="T:System.InvalidOperationException">The underlying array is `null`.</exception>
  /// <returns>An enumerator that can be used to iterate through the array segment.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns the hash code for the current instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Forms a slice out of the current array segment starting at the specified index.</summary>
  /// <param name="index">The index at which to begin the slice.</param>
  /// <exception cref="T:System.InvalidOperationException">The underlying array of this instance is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is greater than the length of the underlying array of this instance.</exception>
  /// <returns>An array segment that consists of all elements of the current array segment from `index` to the end of the array segment.</returns>
  public ArraySegment<T> Slice(int index);

  /// <summary>Forms a slice of the specified length out of the current array segment starting at the specified index.</summary>
  /// <param name="index">The index at which to begin the slice.</param>
  /// <param name="count">The desired length of the slice.</param>
  /// <exception cref="T:System.InvalidOperationException">The underlying array of this instance is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is greater than the length of the underlying array of this instance. -or- `count` is greater than the length of the underlying array of this instance - `index`.</exception>
  /// <returns>An array segment of `count` elements starting at `index`.</returns>
  public ArraySegment<T> Slice(int index, int count);

  /// <summary>Copies the contents of this array segment into a new array.</summary>
  /// <exception cref="T:System.InvalidOperationException">`default(ArraySegment&lt;T&gt;)` cannot be converted to an array.</exception>
  /// <returns>An array containing the data in the current array segment.</returns>
  public T[] ToArray();

  /// <summary>Provides an enumerator for the elements of an `System.ArraySegment`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets a reference to the item at the current position of the enumerator.</summary>
    /// <returns>The element of the `System.ArraySegment` at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases all resources used by this enumerator instance.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.ArraySegment`.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the array segment.</returns>
    public bool MoveNext();
  }
}
