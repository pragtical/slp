using System.Collections.Frozen;

/// <summary>Provides an immutable, read-only set optimized for fast lookup and enumeration.</summary>
public class FrozenSet<T> {

  /// <summary>Gets the comparer used by this set.</summary>
  public IEqualityComparer<T> Comparer { get; }

  /// <summary>Gets the number of values contained in the set.</summary>
  public int Count { get; }

  /// <summary>Gets an empty `System.Collections.Frozen.FrozenSet`.</summary>
  public static FrozenSet<T> Empty { get; }

  /// <summary>Gets a collection containing the values in the set.</summary>
  public ImmutableArray<T> Items { get; }

  /// <summary>Determines whether the set contains the specified element.</summary>
  /// <param name="item">The element to locate.</param>
  /// <returns>`true` if the set contains the specified element; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the values in the set to a span.</summary>
  /// <param name="destination">The span that is the destination of the values copied from the set.</param>
  public void CopyTo(Span<T> destination);

  /// <summary>Copies the values in the set to an array, starting at the specified `destinationIndex`.</summary>
  /// <param name="destination">The array that is the destination of the values copied from the set.</param>
  /// <param name="destinationIndex">The zero-based index in `destination` at which copying begins.</param>
  public void CopyTo(T[] destination, int destinationIndex);

  /// <summary>Returns an enumerator that iterates through the set.</summary>
  /// <returns>An enumerator that iterates through the set.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Determines whether the current set is a proper (strict) subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a proper subset of `other`; otherwise, `false`.</returns>
  public bool IsProperSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set is a proper (strict) superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a proper superset of `other`; otherwise, `false`.</returns>
  public bool IsProperSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether a set is a subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a subset of `other`; otherwise, `false`.</returns>
  public bool IsSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set is a superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a superset of `other`; otherwise, `false`.</returns>
  public bool IsSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current set overlaps with the specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set and `other` share at least one common element; otherwise, `false`.</returns>
  public bool Overlaps(IEnumerable<T> other);

  /// <summary>Determines whether the current set and the specified collection contain the same elements.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is equal to `other`; otherwise, `false`.</returns>
  public bool SetEquals(IEnumerable<T> other);

  /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
  /// <param name="equalValue">The value to search for.</param>
  /// <param name="actualValue">The value from the set that the search found, or the default value of T when the search yielded no match.</param>
  /// <returns>A value indicating whether the search was successful.</returns>
  public bool TryGetValue(T equalValue, out T actualValue);

  /// <summary>Gets an instance of a type that may be used to perform operations on a `System.Collections.Frozen.FrozenSet` using a `TAlternate` instead of a `T`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance's comparer is not compatible with `TAlternate`.</exception>
  /// <returns>The created lookup instance.</returns>
  public AlternateLookup<T,TAlternate> GetAlternateLookup<TAlternate>();

  /// <summary>Call `TryGetAlternateLookup(lookup)` to obtain a `bool` value.</summary>
  public bool TryGetAlternateLookup<TAlternate>(out AlternateLookup<T,TAlternate> lookup);

  /// <summary>Enumerates the values of a `System.Collections.Frozen.FrozenSet`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }

  /// <summary>Provides a type that may be used to perform operations on a `System.Collections.Frozen.FrozenSet` using a `TAlternate` as a key instead of a `T`.</summary>
  public struct AlternateLookup<T,TAlternate> {

    /// <summary>Gets the `System.Collections.Frozen.FrozenSet` against which this instance performs operations.</summary>
    public FrozenSet<T> Set { get; }

    /// <summary>Determines whether a set contains the specified element.</summary>
    /// <param name="item">The element to locate in the set.</param>
    /// <returns>`true` if the set contains the specified element; otherwise, `false`.</returns>
    public bool Contains(TAlternate item);

    /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
    /// <param name="equalValue">The value to search for.</param>
    /// <param name="actualValue">The value from the set that the search found, or the default value of `T` when the search yielded no match.</param>
    /// <returns>A value indicating whether the search was successful.</returns>
    public bool TryGetValue(TAlternate equalValue, out T actualValue);
  }
}
