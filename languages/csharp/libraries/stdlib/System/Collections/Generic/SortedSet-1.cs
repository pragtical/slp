using System.Collections.Generic;

/// <summary>Represents a collection of objects that is maintained in sorted order.</summary>
public class SortedSet<T> {

  /// <summary>Gets the `System.Collections.Generic.IComparer` object that is used to order the values in the `System.Collections.Generic.SortedSet`.</summary>
  /// <returns>The comparer that is used to order the values in the `System.Collections.Generic.SortedSet`.</returns>
  public IComparer<T> Comparer { get; }

  /// <summary>Gets the number of elements in the `System.Collections.Generic.SortedSet`.</summary>
  /// <returns>The number of elements in the `System.Collections.Generic.SortedSet`.</returns>
  public int Count { get; }

  /// <summary>Gets the maximum value in the `System.Collections.Generic.SortedSet`, as defined by the comparer.</summary>
  /// <returns>The maximum value in the set.</returns>
  public T Max { get; }

  /// <summary>Gets the minimum value in the `System.Collections.Generic.SortedSet`, as defined by the comparer.</summary>
  /// <returns>The minimum value in the set.</returns>
  public T Min { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedSet` class.</summary>
  public SortedSet();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedSet` class that uses a specified comparer.</summary>
  /// <param name="comparer">The default comparer to use for comparing objects.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparer` is `null`.</exception>
  public SortedSet(IComparer<T> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedSet` class that contains elements copied from a specified enumerable collection.</summary>
  /// <param name="collection">The enumerable collection to be copied.</param>
  public SortedSet(IEnumerable<T> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedSet` class that contains elements copied from a specified enumerable collection and that uses a specified comparer.</summary>
  /// <param name="collection">The enumerable collection to be copied.</param>
  /// <param name="comparer">The default comparer to use for comparing objects.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public SortedSet(IEnumerable<T> collection, IComparer<T> comparer);

  /// <summary>Adds an element to the set and returns a value that indicates if it was successfully added.</summary>
  /// <param name="item">The element to add to the set.</param>
  /// <returns>`true` if `item` is added to the set; otherwise, `false`.</returns>
  public bool Add(T item);

  /// <summary>Removes all elements from the set.</summary>
  public void Clear();

  /// <summary>Determines whether the set contains a specific element.</summary>
  /// <param name="item">The element to locate in the set.</param>
  /// <returns>`true` if the set contains `item`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the complete `System.Collections.Generic.SortedSet` to a compatible one-dimensional array, starting at the beginning of the target array.</summary>
  /// <param name="array">A one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.SortedSet`.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.SortedSet` exceeds the number of elements that the destination array can contain.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  public void CopyTo(T[] array);

  /// <summary>Copies the complete `System.Collections.Generic.SortedSet` to a compatible one-dimensional array, starting at the specified array index.</summary>
  /// <param name="array">A one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.SortedSet`. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source array is greater than the available space from `index` to the end of the destination array.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Copies a specified number of elements from `System.Collections.Generic.SortedSet` to a compatible one-dimensional array, starting at the specified array index.</summary>
  /// <param name="array">A one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.SortedSet`. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <param name="count">The number of elements to copy.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source array is greater than the available space from `index` to the end of the destination array.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  public void CopyTo(T[] array, int index, int count);

  /// <summary>Returns an `System.Collections.IEqualityComparer` object that can be used to create a collection that contains individual sets.</summary>
  /// <returns>A comparer for creating a collection of sets.</returns>
  public static IEqualityComparer<SortedSet<T>> CreateSetComparer();

  /// <summary>Returns an `System.Collections.IEqualityComparer` object, according to a specified comparer, that can be used to create a collection that contains individual sets.</summary>
  /// <param name="memberEqualityComparer">The comparer to use for creating the returned comparer.</param>
  /// <returns>A comparer for creating a collection of sets.</returns>
  public static IEqualityComparer<SortedSet<T>> CreateSetComparer(IEqualityComparer<T> memberEqualityComparer);

  /// <summary>Removes all elements that are in a specified collection from the current `System.Collections.Generic.SortedSet` object.</summary>
  /// <param name="other">The collection of items to remove from the `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void ExceptWith(IEnumerable<T> other);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.SortedSet`.</summary>
  /// <returns>An enumerator that iterates through the `System.Collections.Generic.SortedSet` in sorted order.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns a view of a subset in a `System.Collections.Generic.SortedSet`.</summary>
  /// <param name="lowerValue">The lowest desired value in the view.</param>
  /// <param name="upperValue">The highest desired value in the view.</param>
  /// <exception cref="T:System.ArgumentException">`lowerValue` is more than `upperValue` according to the comparer.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">A tried operation on the view was outside the range specified by `lowerValue` and `upperValue`.</exception>
  /// <returns>A subset view that contains only the values in the specified range.</returns>
  public SortedSet<T> GetViewBetween(T lowerValue, T upperValue);

  /// <summary>Modifies the current `System.Collections.Generic.SortedSet` object so that it contains only elements that are also in a specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void IntersectWith(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.SortedSet` object is a proper subset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedSet` object is a proper subset of `other`; otherwise, `false`.</returns>
  public bool IsProperSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.SortedSet` object is a proper superset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedSet` object is a proper superset of `other`; otherwise, `false`.</returns>
  public bool IsProperSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.SortedSet` object is a subset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the current `System.Collections.Generic.SortedSet` object is a subset of `other`; otherwise, `false`.</returns>
  public bool IsSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.SortedSet` object is a superset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedSet` object is a superset of `other`; otherwise, `false`.</returns>
  public bool IsSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current `System.Collections.Generic.SortedSet` object and a specified collection share common elements.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedSet` object and `other` share at least one common element; otherwise, `false`.</returns>
  public bool Overlaps(IEnumerable<T> other);

  /// <summary>Removes a specified item from the `System.Collections.Generic.SortedSet`.</summary>
  /// <param name="item">The element to remove.</param>
  /// <returns>`true` if the element is found and successfully removed; otherwise, `false`.</returns>
  public bool Remove(T item);

  /// <summary>Removes all elements that match the conditions defined by the specified predicate from a `System.Collections.Generic.SortedSet`.</summary>
  /// <param name="match">The delegate that defines the conditions of the elements to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The number of elements that were removed from the `System.Collections.Generic.SortedSet` collection.</returns>
  public int RemoveWhere(Predicate<T> match);

  /// <summary>Returns an `System.Collections.Generic.IEnumerable` that iterates over the `System.Collections.Generic.SortedSet` in reverse order.</summary>
  /// <returns>An enumerator that iterates over the `System.Collections.Generic.SortedSet` in reverse order.</returns>
  public IEnumerable<T> Reverse();

  /// <summary>Determines whether the current `System.Collections.Generic.SortedSet` object and the specified collection contain the same elements.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the current `System.Collections.Generic.SortedSet` object is equal to `other`; otherwise, `false`.</returns>
  public bool SetEquals(IEnumerable<T> other);

  /// <summary>Modifies the current `System.Collections.Generic.SortedSet` object so that it contains only elements that are present either in the current object or in the specified collection, but not both.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void SymmetricExceptWith(IEnumerable<T> other);

  /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
  /// <param name="equalValue">The value to search for.</param>
  /// <param name="actualValue">The value from the set that the search found, or the default value of T when the search yielded no match.</param>
  /// <returns>A value indicating whether the search was successful.</returns>
  public bool TryGetValue(T equalValue, out T actualValue);

  /// <summary>Modifies the current `System.Collections.Generic.SortedSet` object so that it contains all elements that are present in either the current object or the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.SortedSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void UnionWith(IEnumerable<T> other);

  /// <summary>Enumerates the elements of a `System.Collections.Generic.SortedSet` object.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases all resources used by the `System.Collections.Generic.SortedSet.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.SortedSet` collection.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
