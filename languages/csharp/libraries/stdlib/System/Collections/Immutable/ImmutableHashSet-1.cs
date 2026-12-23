using System.Collections.Immutable;

/// <summary>Represents an immutable, unordered hash set. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableHashSet<T> {

  /// <summary>Gets an immutable hash set for this type that uses the default `System.Collections.Generic.IEqualityComparer`.</summary>
  public static ImmutableHashSet<T> Empty;

  /// <summary>Gets the number of elements in the immutable hash set.</summary>
  /// <returns>The number of elements in the hash set.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the current immutable hash set is empty.</summary>
  /// <returns>`true` if this instance is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the object that is used to obtain hash codes for the keys and to check the equality of values in the immutable hash set.</summary>
  /// <returns>The comparer used to obtain hash codes for the keys and check equality.</returns>
  public IEqualityComparer<T> KeyComparer { get; }

  /// <summary>Adds the specified element to the hash set.</summary>
  /// <param name="item">The element to add to the set.</param>
  /// <returns>A hash set that contains the added value and any values previously held by the `System.Collections.Immutable.ImmutableHashSet` object.</returns>
  public ImmutableHashSet<T> Add(T item);

  /// <summary>Retrieves an empty immutable hash set that has the same sorting and ordering semantics as this instance.</summary>
  /// <returns>An empty hash set that has the same sorting and ordering semantics as this instance.</returns>
  public ImmutableHashSet<T> Clear();

  /// <summary>Determines whether this immutable hash set contains the specified element.</summary>
  /// <param name="item">The object to locate in the immutable hash set.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.Immutable.ImmutableHashSet`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Removes the elements in the specified collection from the current immutable hash set.</summary>
  /// <param name="other">The collection of items to remove from this set.</param>
  /// <returns>A new set with the items removed; or the original set if none of the items were in the set.</returns>
  public ImmutableHashSet<T> Except(IEnumerable<T> other);

  /// <summary>Returns an enumerator that iterates through the collection.</summary>
  /// <returns>An enumerator that can be used to iterate through the collection.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Creates an immutable hash set that contains elements that exist in both this set and the specified set.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>A new immutable set that contains any elements that exist in both sets.</returns>
  public ImmutableHashSet<T> Intersect(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable hash set is a proper (strict) subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a proper subset of the specified collection; otherwise, `false`.</returns>
  public bool IsProperSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable hash set is a proper (strict) superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a proper superset of the specified collection; otherwise, `false`.</returns>
  public bool IsProperSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable hash set is a subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a subset of the specified collection; otherwise, `false`.</returns>
  public bool IsSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable hash set is a superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a superset of the specified collection; otherwise, `false`.</returns>
  public bool IsSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable hash set overlaps with the specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set and the specified collection share at least one common element; otherwise, `false`.</returns>
  public bool Overlaps(IEnumerable<T> other);

  /// <summary>Removes the specified element from this immutable hash set.</summary>
  /// <param name="item">The element to remove.</param>
  /// <returns>A new set with the specified element removed, or the current set if the element cannot be found in the set.</returns>
  public ImmutableHashSet<T> Remove(T item);

  /// <summary>Determines whether the current immutable hash set and the specified collection contain the same elements.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the sets are equal; otherwise, `false`.</returns>
  public bool SetEquals(IEnumerable<T> other);

  /// <summary>Creates an immutable hash set that contains only elements that are present either in the current set or in the specified collection, but not both.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>A new set that contains the elements that are present only in the current set or in the specified collection, but not both.</returns>
  public ImmutableHashSet<T> SymmetricExcept(IEnumerable<T> other);

  /// <summary>Creates an immutable hash set that has the same contents as this set and can be efficiently mutated across multiple operations by using standard mutable interfaces.</summary>
  /// <returns>A set with the same contents as this set that can be efficiently mutated across multiple operations by using standard mutable interfaces.</returns>
  public Builder<T> ToBuilder();

  /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
  /// <param name="equalValue">The value to search for.</param>
  /// <param name="actualValue">The value from the set that the search found, or the original value if the search yielded no match.</param>
  /// <returns>A value indicating whether the search was successful.</returns>
  public bool TryGetValue(T equalValue, out T actualValue);

  /// <summary>Creates a new immutable hash set that contains all elements that are present in either the current set or in the specified collection.</summary>
  /// <param name="other">The collection to add elements from.</param>
  /// <returns>A new immutable hash set with the items added; or the original set if all the items were already in the set.</returns>
  public ImmutableHashSet<T> Union(IEnumerable<T> other);

  /// <summary>Gets an instance of the immutable hash set that uses the specified equality comparer for its search methods.</summary>
  /// <param name="equalityComparer">The equality comparer to use.</param>
  /// <returns>An instance of this immutable hash set that uses the given comparer.</returns>
  public ImmutableHashSet<T> WithComparer(IEqualityComparer<T> equalityComparer);

  /// <summary>Represents a hash set that mutates with little or no memory allocations and that can produce or build on immutable hash set instances very efficiently. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public class Builder<T> {

    /// <summary>Gets the number of elements contained in the immutable hash set.</summary>
    /// <returns>The number of elements contained in the immutable hash set.</returns>
    public int Count { get; }

    /// <summary>Gets or sets the key comparer.</summary>
    /// <returns>The key comparer.</returns>
    public IEqualityComparer<T> KeyComparer { get; set; }

    /// <summary>Adds the specified item to the immutable hash set.</summary>
    /// <param name="item">The item to add.</param>
    /// <returns>`true` if the item did not already belong to the collection; otherwise, `false`.</returns>
    public bool Add(T item);

    /// <summary>Removes all items from the immutable hash set.</summary>
    /// <exception cref="T:System.NotSupportedException">The hash set is read-only.</exception>
    public void Clear();

    /// <summary>Determines whether the immutable hash set contains a specific value.</summary>
    /// <param name="item">The object to locate in the hash set.</param>
    /// <returns>`true` if `item` is found in the hash set ; otherwise, `false`.</returns>
    public bool Contains(T item);

    /// <summary>Removes all elements in the specified collection from the current hash set.</summary>
    /// <param name="other">The collection of items to remove from the set.</param>
    public void ExceptWith(IEnumerable<T> other);

    /// <summary>Returns an enumerator that iterates through the immutable hash set.</summary>
    /// <returns>An enumerator that can be used to iterate through the set.</returns>
    public Enumerator<T> GetEnumerator();

    /// <summary>Modifies the current set so that it contains only elements that are also in a specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    public void IntersectWith(IEnumerable<T> other);

    /// <summary>Determines whether the current set is a proper (strict) subset of a specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    /// <returns>`true` if the current set is a proper subset of `other`; otherwise, `false`.</returns>
    public bool IsProperSubsetOf(IEnumerable<T> other);

    /// <summary>Determines whether the current set is a proper (strict) superset of a specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    /// <returns>`true` if the current set is a proper superset of `other`; otherwise, `false`.</returns>
    public bool IsProperSupersetOf(IEnumerable<T> other);

    /// <summary>Determines whether the current set is a subset of a specified collection.</summary>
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

    /// <summary>Removes the first occurrence of a specific object from the immutable hash set.</summary>
    /// <param name="item">The object to remove from the set.</param>
    /// <exception cref="T:System.NotSupportedException">The set is read-only.</exception>
    /// <returns>`true` if `item` was successfully removed from the set ; otherwise, `false`. This method also returns `false` if `item` is not found in the original set.</returns>
    public bool Remove(T item);

    /// <summary>Determines whether the current set and the specified collection contain the same elements.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    /// <returns>`true` if the current set is equal to `other`; otherwise, `false`.</returns>
    public bool SetEquals(IEnumerable<T> other);

    /// <summary>Modifies the current set so that it contains only elements that are present either in the current set or in the specified collection, but not both.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    public void SymmetricExceptWith(IEnumerable<T> other);

    /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
    /// <param name="equalValue">The value for which to search.</param>
    /// <param name="actualValue">The value from the set that the search found, or the original value if the search yielded no match.</param>
    /// <returns>A value indicating whether the search was successful.</returns>
    public bool TryGetValue(T equalValue, out T actualValue);

    /// <summary>Creates an immutable hash set based on the contents of this instance.</summary>
    /// <returns>An immutable set.</returns>
    public ImmutableHashSet<T> ToImmutable();

    /// <summary>Modifies the current set so that it contains all elements that are present in both the current set and in the specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    public void UnionWith(IEnumerable<T> other);
  }

  /// <summary>Enumerates the contents of the immutable hash set without allocating any memory. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases the resources used by the current instance of the `System.Collections.Immutable.ImmutableHashSet.Enumerator` class.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the immutable hash set.</summary>
    /// <exception cref="T:System.InvalidOperationException">The hash set was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the hash set.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the hash set.</summary>
    /// <exception cref="T:System.InvalidOperationException">The hash set was modified after the enumerator was created.</exception>
    public void Reset();
  }
}
