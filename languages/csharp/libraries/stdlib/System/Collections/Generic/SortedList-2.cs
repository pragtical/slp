using System.Collections.Generic;

/// <summary>Represents a collection of key/value pairs that are sorted by key based on the associated `System.Collections.Generic.IComparer` implementation.</summary>
public class SortedList<TKey,TValue> {

  /// <summary>Gets or sets the number of elements that the `System.Collections.Generic.SortedList` can contain.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`System.Collections.Generic.SortedList.Capacity` is set to a value that is less than `System.Collections.Generic.SortedList.Count`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available on the system.</exception>
  /// <returns>The number of elements that the `System.Collections.Generic.SortedList` can contain.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the `System.Collections.Generic.IComparer` for the sorted list.</summary>
  /// <returns>The `System.IComparable` for the current `System.Collections.Generic.SortedList`.</returns>
  public IComparer<TKey> Comparer { get; }

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Generic.SortedList`.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Generic.SortedList`.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` does not exist in the collection.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, a get operation throws a `System.Collections.Generic.KeyNotFoundException` and a set operation creates a new element using the specified key.</returns>
  public TValue Item { get; set; }

  /// <summary>Gets a collection containing the keys in the `System.Collections.Generic.SortedList`, in sorted order.</summary>
  /// <returns>A `System.Collections.Generic.IList` containing the keys in the `System.Collections.Generic.SortedList`.</returns>
  public IList<TKey> Keys { get; }

  /// <summary>Gets a collection containing the values in the `System.Collections.Generic.SortedList`.</summary>
  /// <returns>A `System.Collections.Generic.IList` containing the values in the `System.Collections.Generic.SortedList`.</returns>
  public IList<TValue> Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedList` class that is empty, has the default initial capacity, and uses the default `System.Collections.Generic.IComparer`.</summary>
  public SortedList();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedList` class that is empty, has the default initial capacity, and uses the specified `System.Collections.Generic.IComparer`.</summary>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing keys. -or- `null` to use the default `System.Collections.Generic.Comparer` for the type of the key.</param>
  public SortedList(IComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedList` class that contains elements copied from the specified `System.Collections.Generic.IDictionary`, has sufficient capacity to accommodate the number of elements copied, and uses the default `System.Collections.Generic.IComparer`.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.SortedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`dictionary` contains one or more duplicate keys.</exception>
  public SortedList(IDictionary<TKey,TValue> dictionary);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedList` class that contains elements copied from the specified `System.Collections.Generic.IDictionary`, has sufficient capacity to accommodate the number of elements copied, and uses the specified `System.Collections.Generic.IComparer`.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.SortedList`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing keys. -or- `null` to use the default `System.Collections.Generic.Comparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`dictionary` contains one or more duplicate keys.</exception>
  public SortedList(IDictionary<TKey,TValue> dictionary, IComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedList` class that is empty, has the specified initial capacity, and uses the default `System.Collections.Generic.IComparer`.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.SortedList` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public SortedList(int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedList` class that is empty, has the specified initial capacity, and uses the specified `System.Collections.Generic.IComparer`.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.SortedList` can contain.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing keys. -or- `null` to use the default `System.Collections.Generic.Comparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public SortedList(int capacity, IComparer<TKey> comparer);

  /// <summary>Adds an element with the specified key and value into the `System.Collections.Generic.SortedList`.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Generic.SortedList`.</exception>
  public void Add(TKey key, TValue value);

  /// <summary>Removes all elements from the `System.Collections.Generic.SortedList`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Generic.SortedList` contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Generic.SortedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedList` contains an element with the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Determines whether the `System.Collections.Generic.SortedList` contains a specific value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.SortedList`. The value can be `null` for reference types.</param>
  /// <returns>`true` if the `System.Collections.Generic.SortedList` contains an element with the specified value; otherwise, `false`.</returns>
  public bool ContainsValue(TValue value);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.SortedList`.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerator` of type `System.Collections.Generic.KeyValuePair` for the `System.Collections.Generic.SortedList`.</returns>
  public IEnumerator<KeyValuePair<TKey,TValue>> GetEnumerator();

  /// <summary>Gets the key corresponding to the specified index.</summary>
  /// <param name="index">The zero-based index of the key within the entire `System.Collections.Generic.SortedList`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified index is out of range.</exception>
  /// <returns>The key corresponding to the specified index.</returns>
  public TKey GetKeyAtIndex(int index);

  /// <summary>Gets the value corresponding to the specified index.</summary>
  /// <param name="index">The zero-based index of the value within the entire `System.Collections.Generic.SortedList`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified index was out of range.</exception>
  /// <returns>The value corresponding to the specified index.</returns>
  public TValue GetValueAtIndex(int index);

  /// <summary>Searches for the specified key and returns the zero-based index within the entire `System.Collections.Generic.SortedList`.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Generic.SortedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>The zero-based index of `key` within the entire `System.Collections.Generic.SortedList`, if found; otherwise, -1.</returns>
  public int IndexOfKey(TKey key);

  /// <summary>Searches for the specified value and returns the zero-based index of the first occurrence within the entire `System.Collections.Generic.SortedList`.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.SortedList`. The value can be `null` for reference types.</param>
  /// <returns>The zero-based index of the first occurrence of `value` within the entire `System.Collections.Generic.SortedList`, if found; otherwise, -1.</returns>
  public int IndexOfValue(TValue value);

  /// <summary>Removes the element with the specified key from the `System.Collections.Generic.SortedList`.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the element is successfully removed; otherwise, `false`. This method also returns `false` if `key` was not found in the original `System.Collections.Generic.SortedList`.</returns>
  public bool Remove(TKey key);

  /// <summary>Removes the element at the specified index of the `System.Collections.Generic.SortedList`.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.Generic.SortedList.Count`.</exception>
  public void RemoveAt(int index);

  /// <summary>Updates the value corresponding to the specified index.</summary>
  /// <param name="index">The zero-based index of the value within the entire `System.Collections.Generic.SortedList`.</param>
  /// <param name="value">The value with which to replace the entry at the specified index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified index was out of range.</exception>
  public void SetValueAtIndex(int index, TValue value);

  /// <summary>Sets the capacity to the actual number of elements in the `System.Collections.Generic.SortedList`, if that number is less than 90 percent of current capacity.</summary>
  public void TrimExcess();

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get.</param>
  /// <param name="value">When this method returns, the value associated with the specified key, if the key is found; otherwise, the default value for the type of the `value` parameter. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedList` contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);
}
