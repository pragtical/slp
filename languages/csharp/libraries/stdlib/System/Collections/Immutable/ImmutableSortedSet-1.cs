using System.Collections.Immutable;

/// <summary>Represents an immutable sorted set implementation. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableSortedSet<T> {

  /// <summary>Gets an empty immutable sorted set.</summary>
  public static ImmutableSortedSet<T> Empty;

  /// <summary>Gets the number of elements in the immutable sorted set.</summary>
  /// <returns>The number of elements in the immutable sorted set.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether this immutable sorted set is empty.</summary>
  /// <returns>`true` if this set is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the element of the immutable sorted set at the given index.</summary>
  /// <param name="index">The index of the element to retrieve from the sorted set.</param>
  /// <returns>The element at the given index.</returns>
  public T Item { get; }

  /// <summary>Gets the comparer used to sort keys in the immutable sorted set.</summary>
  /// <returns>The comparer used to sort keys.</returns>
  public IComparer<T> KeyComparer { get; }

  /// <summary>Gets the maximum value in the immutable sorted set, as defined by the comparer.</summary>
  /// <returns>The maximum value in the set.</returns>
  public T Max { get; }

  /// <summary>Gets the minimum value in the immutable sorted set, as defined by the comparer.</summary>
  /// <returns>The minimum value in the set.</returns>
  public T Min { get; }

  /// <summary>Adds the specified value to this immutable sorted set.</summary>
  /// <param name="value">The value to add.</param>
  /// <returns>A new set with the element added, or this set if the element is already in this set.</returns>
  public ImmutableSortedSet<T> Add(T value);

  /// <summary>Removes all elements from the immutable sorted set.</summary>
  /// <returns>An empty set with the elements removed.</returns>
  public ImmutableSortedSet<T> Clear();

  /// <summary>Determines whether this immutable sorted set contains the specified value.</summary>
  /// <param name="value">The value to check for.</param>
  /// <returns>`true` if the set contains the specified value; otherwise, `false`.</returns>
  public bool Contains(T value);

  /// <summary>Removes a specified set of items from this immutable sorted set.</summary>
  /// <param name="other">The items to remove from this set.</param>
  /// <returns>A new set with the items removed; or the original set if none of the items were in the set.</returns>
  public ImmutableSortedSet<T> Except(IEnumerable<T> other);

  /// <summary>Returns an enumerator that iterates through the immutable sorted set.</summary>
  /// <returns>An enumerator that can be used to iterate through the set.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Gets the position within this immutable sorted set that the specified value appears in.</summary>
  /// <param name="item">The value whose position is being sought.</param>
  /// <returns>The index of the specified `item` in the sorted set, if `item` is found. If `item` is not found and is less than one or more elements in this set, this method returns a negative number that is the bitwise complement of the index of the first element that is larger than value. If `item` is not found and is greater than any of the elements in the set, this method returns a negative number that is the bitwise complement of the index of the last element plus 1.</returns>
  public int IndexOf(T item);

  /// <summary>Creates an immutable sorted set that contains elements that exist both in this set and in the specified set.</summary>
  /// <param name="other">The set to intersect with this one.</param>
  /// <returns>A new immutable sorted set that contains any elements that exist in both sets.</returns>
  public ImmutableSortedSet<T> Intersect(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable sorted set is a proper (strict) subset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a proper subset of `other`; otherwise, `false`.</returns>
  public bool IsProperSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable sorted set is a proper superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a proper superset of `other`; otherwise, `false`.</returns>
  public bool IsProperSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable sorted set is a subset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a subset of `other`; otherwise, `false`.</returns>
  public bool IsSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether the current immutable sorted set is a superset of a specified collection.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set is a superset of `other`; otherwise, `false`.</returns>
  public bool IsSupersetOf(IEnumerable<T> other);

  /// <summary>Gets a read-only reference of the element of the set at the given `index`.</summary>
  /// <param name="index">The 0-based index of the element in the set to return.</param>
  /// <returns>A read-only reference of the element at the given position.</returns>
  public T ItemRef(int index);

  /// <summary>Determines whether the current immutable sorted set and a specified collection share common elements.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the current set and `other` share at least one common element; otherwise, `false`.</returns>
  public bool Overlaps(IEnumerable<T> other);

  /// <summary>Removes the specified value from this immutable sorted set.</summary>
  /// <param name="value">The element to remove.</param>
  /// <returns>A new immutable sorted set with the element removed, or this set if the element was not found in the set.</returns>
  public ImmutableSortedSet<T> Remove(T value);

  /// <summary>Returns an `System.Collections.Generic.IEnumerable` that iterates over this immutable sorted set in reverse order.</summary>
  /// <returns>An enumerator that iterates over the immutable sorted set in reverse order.</returns>
  public IEnumerable<T> Reverse();

  /// <summary>Determines whether the current immutable sorted set and the specified collection contain the same elements.</summary>
  /// <param name="other">The collection to compare to the current set.</param>
  /// <returns>`true` if the sets are equal; otherwise, `false`.</returns>
  public bool SetEquals(IEnumerable<T> other);

  /// <summary>Creates an immutable sorted set that contains elements that exist either in this set or in a given sequence, but not both.</summary>
  /// <param name="other">The other sequence of items.</param>
  /// <returns>The new immutable sorted set.</returns>
  public ImmutableSortedSet<T> SymmetricExcept(IEnumerable<T> other);

  /// <summary>Creates a collection that has the same contents as this immutable sorted set that can be efficiently manipulated by using standard mutable interfaces.</summary>
  /// <returns>The sorted set builder.</returns>
  public Builder<T> ToBuilder();

  /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
  /// <param name="equalValue">The value to search for.</param>
  /// <param name="actualValue">The value from the set that the search found, or the original value if the search yielded no match.</param>
  /// <returns>A value indicating whether the search was successful.</returns>
  public bool TryGetValue(T equalValue, out T actualValue);

  /// <summary>Adds a given set of items to this immutable sorted set.</summary>
  /// <param name="other">The items to add.</param>
  /// <returns>The new set with the items added; or the original set if all the items were already in the set.</returns>
  public ImmutableSortedSet<T> Union(IEnumerable<T> other);

  /// <summary>Returns the immutable sorted set that has the specified key comparer.</summary>
  /// <param name="comparer">The comparer to check for.</param>
  /// <returns>The immutable sorted set that has the specified key comparer.</returns>
  public ImmutableSortedSet<T> WithComparer(IComparer<T> comparer);

  /// <summary>Represents a sorted set that enables changes with little or no memory allocations, and efficiently manipulates or builds immutable sorted sets. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public class Builder<T> {

    /// <summary>Gets the number of elements in the immutable sorted set.</summary>
    /// <returns>The number of elements in this set.</returns>
    public int Count { get; }

    /// <summary>Gets the element of the set at the given index.</summary>
    /// <param name="index">The 0-based index of the element in the set to return.</param>
    /// <returns>The element at the given position.</returns>
    public T Item { get; }

    /// <summary>Gets or sets the object that is used to determine equality for the values in the immutable sorted set.</summary>
    /// <returns>The comparer that is used to determine equality for the values in the set.</returns>
    public IComparer<T> KeyComparer { get; set; }

    /// <summary>Gets the maximum value in the immutable sorted set, as defined by the comparer.</summary>
    /// <returns>The maximum value in the set.</returns>
    public T Max { get; }

    /// <summary>Gets the minimum value in the immutable sorted set, as defined by the comparer.</summary>
    /// <returns>The minimum value in the set.</returns>
    public T Min { get; }

    /// <summary>Adds an element to the current set and returns a value to indicate whether the element was successfully added.</summary>
    /// <param name="item">The element to add to the set.</param>
    /// <returns>`true` if the element is added to the set; `false` if the element is already in the set.</returns>
    public bool Add(T item);

    /// <summary>Removes all elements from this set.</summary>
    public void Clear();

    /// <summary>Determines whether the set contains the specified object.</summary>
    /// <param name="item">The object to locate in the set.</param>
    /// <returns>`true` if `item` is found in the set; otherwise, `false`.</returns>
    public bool Contains(T item);

    /// <summary>Removes the specified set of items from the current set.</summary>
    /// <param name="other">The collection of items to remove from the set.</param>
    public void ExceptWith(IEnumerable<T> other);

    /// <summary>Returns an enumerator that iterates through the set.</summary>
    /// <returns>A enumerator that can be used to iterate through the set.</returns>
    public Enumerator<T> GetEnumerator();

    /// <summary>Modifies the current set so that it contains only elements that are also in a specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    public void IntersectWith(IEnumerable<T> other);

    /// <summary>Searches for the first index within this set that the specified value is contained.</summary>
    /// <param name="item">The value to locate within the set.</param>
    /// <returns>The index of the specified `item` in the sorted set, if `item` is found. If `item` is not found and `item` is less than one or more elements in this set, returns a negative number that is the bitwise complement of the index of the first element that's larger than `item`. If `item` is not found and `item` is greater than any of the elements in the set, returns a negative number that is the bitwise complement of (the index of the last element plus 1).</returns>
    public int IndexOf(T item);

    /// <summary>Determines whether the current set is a proper (strict) subset of a specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    /// <returns>`true` if the current set is a proper subset of `other`; otherwise, `false`.</returns>
    public bool IsProperSubsetOf(IEnumerable<T> other);

    /// <summary>Determines whether the current set is a proper (strict) superset of a specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    /// <returns>`true` if the current set is a proper superset of `other`; otherwise, `false`.</returns>
    public bool IsProperSupersetOf(IEnumerable<T> other);

    /// <summary>Determines whether the current set is a subset of a specified collection.</summary>
    /// <param name="other">The collection is compare to the current set.</param>
    /// <returns>`true` if the current set is a subset of `other`; otherwise, `false`.</returns>
    public bool IsSubsetOf(IEnumerable<T> other);

    /// <summary>Determines whether the current set is a superset of a specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    /// <returns>`true` if the current set is a superset of `other`; otherwise, `false`.</returns>
    public bool IsSupersetOf(IEnumerable<T> other);

    /// <summary>Gets a read-only reference to the element of the set at the given `index`.</summary>
    /// <param name="index">The 0-based index of the element in the set to return.</param>
    /// <returns>A read-only reference to the element at the given position.</returns>
    public T ItemRef(int index);

    /// <summary>Determines whether the current set overlaps with the specified collection.</summary>
    /// <param name="other">The collection to compare to the current set.</param>
    /// <returns>`true` if the current set and `other` share at least one common element; otherwise, `false`.</returns>
    public bool Overlaps(IEnumerable<T> other);

    /// <summary>Removes the first occurrence of the specified object from the set.</summary>
    /// <param name="item">The object to remove from the set.</param>
    /// <returns>`true` if `item` was removed from the set; `false` if `item` was not found in the set.</returns>
    public bool Remove(T item);

    /// <summary>Returns an enumerator that iterates over the immutable sorted set in reverse order.</summary>
    /// <returns>An enumerator that iterates over the set in reverse order.</returns>
    public IEnumerable<T> Reverse();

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

    /// <summary>Creates an immutable sorted set based on the contents of this instance.</summary>
    /// <returns>An immutable set.</returns>
    public ImmutableSortedSet<T> ToImmutable();

    /// <summary>Modifies the current set so that it contains all elements that are present in both the current set and in the specified collection.</summary>
    /// <param name="other">The collection to compare to the current state.</param>
    public void UnionWith(IEnumerable<T> other);
  }

  /// <summary>Enumerates the contents of a binary tree. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
    /// <returns>The element at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases the resources used by the current instance of the `System.Collections.Immutable.ImmutableSortedSet.Enumerator` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the immutable sorted set. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the sorted set.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the immutable sorted set. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
    public void Reset();
  }
}
