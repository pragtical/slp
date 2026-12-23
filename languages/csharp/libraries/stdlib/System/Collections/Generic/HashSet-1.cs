using System.Collections.Generic;

/// <summary>Represents a set of values.</summary>
public class HashSet<T> {

  /// <summary>Gets the `System.Collections.Generic.IEqualityComparer` object that is used to determine equality for the values in the set.</summary>
  /// <returns>The `System.Collections.Generic.IEqualityComparer` object that is used to determine equality for the values in the set.</returns>
  public IEqualityComparer<T> Comparer { get; }

  /// <summary>Gets the number of elements that are contained in a set.</summary>
  /// <returns>The number of elements that are contained in the set.</returns>
  public int Count { get; }

  /// <summary>Gets the total numbers of elements the internal data structure can hold without resizing.</summary>
  public int Capacity { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.HashSet` class that is empty and uses the default equality comparer for the set type.</summary>
  public HashSet();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.HashSet` class that uses the default equality comparer for the set type, contains elements copied from the specified collection, and has sufficient capacity to accommodate the number of elements copied.</summary>
  /// <param name="collection">The collection whose elements are copied to the new set.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public HashSet(IEnumerable<T> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.HashSet` class that uses the specified equality comparer for the set type, contains elements copied from the specified collection, and has sufficient capacity to accommodate the number of elements copied.</summary>
  /// <param name="collection">The collection whose elements are copied to the new set.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing values in the set, or `null` to use the default `System.Collections.Generic.EqualityComparer` implementation for the set type.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public HashSet(IEnumerable<T> collection, IEqualityComparer<T> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.HashSet` class that is empty and uses the specified equality comparer for the set type.</summary>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing values in the set, or `null` to use the default `System.Collections.Generic.EqualityComparer` implementation for the set type.</param>
  public HashSet(IEqualityComparer<T> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.HashSet` class that is empty, but has reserved space for `capacity` items and uses the default equality comparer for the set type.</summary>
  /// <param name="capacity">The initial size of the `System.Collections.Generic.HashSet`.</param>
  public HashSet(int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.HashSet` class that uses the specified equality comparer for the set type, and has sufficient capacity to accommodate `capacity` elements.</summary>
  /// <param name="capacity">The initial size of the `System.Collections.Generic.HashSet`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing values in the set, or null (Nothing in Visual Basic) to use the default `System.Collections.Generic.IEqualityComparer` implementation for the set type.</param>
  public HashSet(int capacity, IEqualityComparer<T> comparer);

  /// <summary>Adds the specified element to a set.</summary>
  /// <param name="item">The element to add to the set.</param>
  /// <returns>`true` if the element is added to the `System.Collections.Generic.HashSet` object; `false` if the element is already present.</returns>
  public bool Add(T item);

  /// <summary>Removes all elements from a `System.Collections.Generic.HashSet` object.</summary>
  public void Clear();

  /// <summary>Determines whether a `System.Collections.Generic.HashSet` object contains the specified element.</summary>
  /// <param name="item">The element to locate in the `System.Collections.Generic.HashSet` object.</param>
  /// <returns>`true` if the `System.Collections.Generic.HashSet` object contains the specified element; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the elements of a `System.Collections.Generic.HashSet` object to an array.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.HashSet` object. The array must have zero-based indexing.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  public void CopyTo(T[] array);

  /// <summary>Copies the elements of a `System.Collections.Generic.HashSet` object to an array, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.HashSet` object. The array must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`arrayIndex` is greater than the length of the destination `array`.</exception>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Copies the specified number of elements of a `System.Collections.Generic.HashSet` object to an array, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.HashSet` object. The array must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <param name="count">The number of elements to copy to `array`.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`arrayIndex` is greater than the length of the destination `array`. -or- `count` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int arrayIndex, int count);

  /// <summary>Returns an `System.Collections.IEqualityComparer` object that can be used for equality testing of a `System.Collections.Generic.HashSet` object.</summary>
  /// <returns>An `System.Collections.IEqualityComparer` object that can be used for deep equality testing of the `System.Collections.Generic.HashSet` object.</returns>
  public static IEqualityComparer<HashSet<T>> CreateSetComparer();

  /// <summary>Ensures that this hash set can hold the specified number of elements without any further expansion of its backing storage.</summary>
  /// <param name="capacity">The minimum capacity to ensure.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  /// <returns>The new capacity of this instance.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Removes all elements in the specified collection from the current `System.Collections.Generic.HashSet` object.</summary>
  /// <param name="other">The collection of items to remove from the `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void ExceptWith(IEnumerable<T> other);

  /// <summary>Gets an instance of a type that can be used to perform operations on the current `System.Collections.Generic.HashSet` using a `TAlternate` instead of a `T`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The set's comparer is not compatible with `TAlternate`.</exception>
  /// <returns>The created lookup instance.</returns>
  public AlternateLookup<T,TAlternate> GetAlternateLookup<TAlternate>();

  /// <summary>Returns an enumerator that iterates through a `System.Collections.Generic.HashSet` object.</summary>
  /// <returns>A `System.Collections.Generic.HashSet.Enumerator` object for the `System.Collections.Generic.HashSet` object.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and returns the data needed to serialize a `System.Collections.Generic.HashSet` object.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object that contains the information required to serialize the `System.Collections.Generic.HashSet` object.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` structure that contains the source and destination of the serialized stream associated with the `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Modifies the current `System.Collections.Generic.HashSet` object to contain only elements that are present in that object and in the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void IntersectWith(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.HashSet` object is a proper subset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.HashSet` object is a proper subset of `other`; otherwise, `false`.</returns>
  public bool IsProperSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.HashSet` object is a proper superset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.HashSet` object is a proper superset of `other`; otherwise, `false`.</returns>
  public bool IsProperSupersetOf(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.HashSet` object is a subset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.HashSet` object is a subset of `other`; otherwise, `false`.</returns>
  public bool IsSubsetOf(IEnumerable<T> other);

  /// <summary>Determines whether a `System.Collections.Generic.HashSet` object is a superset of the specified collection.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.HashSet` object is a superset of `other`; otherwise, `false`.</returns>
  public bool IsSupersetOf(IEnumerable<T> other);

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and raises the deserialization event when the deserialization is complete.</summary>
  /// <param name="sender">The source of the deserialization event.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `System.Runtime.Serialization.SerializationInfo` object associated with the current `System.Collections.Generic.HashSet` object is invalid.</exception>
  public void OnDeserialization(object sender);

  /// <summary>Determines whether the current `System.Collections.Generic.HashSet` object and a specified collection share common elements.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.HashSet` object and `other` share at least one common element; otherwise, `false`.</returns>
  public bool Overlaps(IEnumerable<T> other);

  /// <summary>Removes the specified element from a `System.Collections.Generic.HashSet` object.</summary>
  /// <param name="item">The element to remove.</param>
  /// <returns>`true` if the element is successfully found and removed; otherwise, `false`. This method returns `false` if `item` is not found in the `System.Collections.Generic.HashSet` object.</returns>
  public bool Remove(T item);

  /// <summary>Removes all elements that match the conditions defined by the specified predicate from a `System.Collections.Generic.HashSet` collection.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the elements to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The number of elements that were removed from the `System.Collections.Generic.HashSet` collection.</returns>
  public int RemoveWhere(Predicate<T> match);

  /// <summary>Determines whether a `System.Collections.Generic.HashSet` object and the specified collection contain the same elements.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.HashSet` object is equal to `other`; otherwise, `false`.</returns>
  public bool SetEquals(IEnumerable<T> other);

  /// <summary>Modifies the current `System.Collections.Generic.HashSet` object to contain only elements that are present either in that object or in the specified collection, but not both.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void SymmetricExceptWith(IEnumerable<T> other);

  /// <summary>Sets the capacity of a `System.Collections.Generic.HashSet` object to the actual number of elements it contains, rounded up to a nearby, implementation-specific value.</summary>
  public void TrimExcess();

  /// <summary>Sets the capacity of a `System.Collections.Generic.HashSet` object to the specified number of entries, rounded up to a nearby, implementation-specific value.</summary>
  /// <param name="capacity">The new capacity.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified capacity is lower than the count of entries.</exception>
  public void TrimExcess(int capacity);

  /// <summary>Call `TryGetAlternateLookup(lookup)` to obtain a `bool` value.</summary>
  public bool TryGetAlternateLookup<TAlternate>(out AlternateLookup<T,TAlternate> lookup);

  /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
  /// <param name="equalValue">The value to search for.</param>
  /// <param name="actualValue">The value from the set that the search found, or the default value of T when the search yielded no match.</param>
  /// <returns>A value indicating whether the search was successful.</returns>
  public bool TryGetValue(T equalValue, out T actualValue);

  /// <summary>Modifies the current `System.Collections.Generic.HashSet` object to contain all elements that are present in itself, the specified collection, or both.</summary>
  /// <param name="other">The collection to compare to the current `System.Collections.Generic.HashSet` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  public void UnionWith(IEnumerable<T> other);

  /// <summary>Provides a type that can be used to perform operations on a `System.Collections.Generic.HashSet` using a `TAlternate` instead of a `T`.</summary>
  public struct AlternateLookup<T,TAlternate> {

    /// <summary>Gets the `System.Collections.Generic.HashSet` against which this instance performs operations.</summary>
    public HashSet<T> Set { get; }

    /// <summary>Adds the specified element to a set.</summary>
    /// <param name="item">The element to add to the set.</param>
    /// <returns>`true` if the element is added to the set; `false` if the element is already present.</returns>
    public bool Add(TAlternate item);

    /// <summary>Determines whether a set contains the specified element.</summary>
    /// <param name="item">The element to locate in the set.</param>
    /// <returns>`true` if the set contains the specified element; otherwise, `false`.</returns>
    public bool Contains(TAlternate item);

    /// <summary>Removes the specified element from a set.</summary>
    /// <param name="item">The element to remove.</param>
    /// <returns>`true` if the element is successfully found and removed; otherwise, `false`.</returns>
    public bool Remove(TAlternate item);

    /// <summary>Searches the set for a given value and returns the equal value it finds, if any.</summary>
    /// <param name="equalValue">The value to search for.</param>
    /// <param name="actualValue">When this method returns, contains the value from the set that the search found, or the default value of `T` if the search yielded no match.</param>
    /// <returns>`true` if the search was successful; otherwise, `false`.</returns>
    public bool TryGetValue(TAlternate equalValue, out T actualValue);
  }

  /// <summary>Enumerates the elements of a `System.Collections.Generic.HashSet` object.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element in the `System.Collections.Generic.HashSet` collection at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases all resources used by a `System.Collections.Generic.HashSet.Enumerator` object.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.HashSet` collection.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
