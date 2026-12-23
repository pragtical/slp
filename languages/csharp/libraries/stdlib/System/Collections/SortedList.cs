using System.Collections;

/// <summary>Represents a collection of key/value pairs that are sorted by the keys and are accessible by key and by index.</summary>
public class SortedList {

  /// <summary>Gets or sets the capacity of a `System.Collections.SortedList` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value assigned is less than the current number of elements in the `System.Collections.SortedList` object.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available on the system.</exception>
  /// <returns>The number of elements that the `System.Collections.SortedList` object can contain.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the number of elements contained in a `System.Collections.SortedList` object.</summary>
  /// <returns>The number of elements contained in the `System.Collections.SortedList` object.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether a `System.Collections.SortedList` object has a fixed size.</summary>
  /// <returns>`true` if the `System.Collections.SortedList` object has a fixed size; otherwise, `false`. The default is `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether a `System.Collections.SortedList` object is read-only.</summary>
  /// <returns>`true` if the `System.Collections.SortedList` object is read-only; otherwise, `false`. The default is `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether access to a `System.Collections.SortedList` object is synchronized (thread safe).</summary>
  /// <returns>`true` if access to the `System.Collections.SortedList` object is synchronized (thread safe); otherwise, `false`. The default is `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the value associated with a specific key in a `System.Collections.SortedList` object.</summary>
  /// <param name="key">The key associated with the value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set and the `System.Collections.SortedList` object is read-only. -or- The property is set, `key` does not exist in the collection, and the `System.Collections.SortedList` has a fixed size.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough available memory to add the element to the `System.Collections.SortedList`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The comparer throws an exception.</exception>
  /// <returns>The value associated with the `key` parameter in the `System.Collections.SortedList` object, if `key` is found; otherwise, `null`.</returns>
  public object Item { get; set; }

  /// <summary>Gets the keys in a `System.Collections.SortedList` object.</summary>
  /// <returns>An `System.Collections.ICollection` object containing the keys in the `System.Collections.SortedList` object.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an object that can be used to synchronize access to a `System.Collections.SortedList` object.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.SortedList` object.</returns>
  public object SyncRoot { get; }

  /// <summary>Gets the values in a `System.Collections.SortedList` object.</summary>
  /// <returns>An `System.Collections.ICollection` object containing the values in the `System.Collections.SortedList` object.</returns>
  public ICollection Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.SortedList` class that is empty, has the default initial capacity, and is sorted according to the `System.IComparable` interface implemented by each key added to the `System.Collections.SortedList` object.</summary>
  public SortedList();

  /// <summary>Initializes a new instance of the `System.Collections.SortedList` class that is empty, has the default initial capacity, and is sorted according to the specified `System.Collections.IComparer` interface.</summary>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing keys. -or- `null` to use the `System.IComparable` implementation of each key.</param>
  public SortedList(IComparer comparer);

  /// <summary>Initializes a new instance of the `System.Collections.SortedList` class that is empty, has the specified initial capacity, and is sorted according to the specified `System.Collections.IComparer` interface.</summary>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing keys. -or- `null` to use the `System.IComparable` implementation of each key.</param>
  /// <param name="capacity">The initial number of elements that the `System.Collections.SortedList` object can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough available memory to create a `System.Collections.SortedList` object with the specified `capacity`.</exception>
  public SortedList(IComparer comparer, int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.SortedList` class that contains elements copied from the specified dictionary, has the same initial capacity as the number of elements copied, and is sorted according to the `System.IComparable` interface implemented by each key.</summary>
  /// <param name="d">The `System.Collections.IDictionary` implementation to copy to a new `System.Collections.SortedList` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">One or more elements in `d` do not implement the `System.IComparable` interface.</exception>
  public SortedList(IDictionary d);

  /// <summary>Initializes a new instance of the `System.Collections.SortedList` class that contains elements copied from the specified dictionary, has the same initial capacity as the number of elements copied, and is sorted according to the specified `System.Collections.IComparer` interface.</summary>
  /// <param name="d">The `System.Collections.IDictionary` implementation to copy to a new `System.Collections.SortedList` object.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing keys. -or- `null` to use the `System.IComparable` implementation of each key.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`comparer` is `null`, and one or more elements in `d` do not implement the `System.IComparable` interface.</exception>
  public SortedList(IDictionary d, IComparer comparer);

  /// <summary>Initializes a new instance of the `System.Collections.SortedList` class that is empty, has the specified initial capacity, and is sorted according to the `System.IComparable` interface implemented by each key added to the `System.Collections.SortedList` object.</summary>
  /// <param name="initialCapacity">The initial number of elements that the `System.Collections.SortedList` object can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`initialCapacity` is less than zero.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough available memory to create a `System.Collections.SortedList` object with the specified `initialCapacity`.</exception>
  public SortedList(int initialCapacity);

  /// <summary>Adds an element with the specified key and value to a `System.Collections.SortedList` object.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the specified `key` already exists in the `System.Collections.SortedList` object. -or- The `System.Collections.SortedList` is set to use the `System.IComparable` interface, and `key` does not implement the `System.IComparable` interface.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.SortedList` is read-only. -or- The `System.Collections.SortedList` has a fixed size.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough available memory to add the element to the `System.Collections.SortedList`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The comparer throws an exception.</exception>
  public void Add(object key, object value);

  /// <summary>Removes all elements from a `System.Collections.SortedList` object.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.SortedList` object is read-only. -or- The `System.Collections.SortedList` has a fixed size.</exception>
  public void Clear();

  /// <summary>Creates a shallow copy of a `System.Collections.SortedList` object.</summary>
  /// <returns>A shallow copy of the `System.Collections.SortedList` object.</returns>
  public object Clone();

  /// <summary>Determines whether a `System.Collections.SortedList` object contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.SortedList` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The comparer throws an exception.</exception>
  /// <returns>`true` if the `System.Collections.SortedList` object contains an element with the specified `key`; otherwise, `false`.</returns>
  public bool Contains(object key);

  /// <summary>Determines whether a `System.Collections.SortedList` object contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.SortedList` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The comparer throws an exception.</exception>
  /// <returns>`true` if the `System.Collections.SortedList` object contains an element with the specified `key`; otherwise, `false`.</returns>
  public bool ContainsKey(object key);

  /// <summary>Determines whether a `System.Collections.SortedList` object contains a specific value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.SortedList` object. The value can be `null`.</param>
  /// <returns>`true` if the `System.Collections.SortedList` object contains an element with the specified `value`; otherwise, `false`.</returns>
  public bool ContainsValue(object value);

  /// <summary>Copies `System.Collections.SortedList` elements to a one-dimensional `System.Array` object, starting at the specified index in the array.</summary>
  /// <param name="array">The one-dimensional `System.Array` object that is the destination of the `System.Collections.DictionaryEntry` objects copied from `System.Collections.SortedList`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.SortedList` object is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.SortedList` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int arrayIndex);

  /// <summary>Gets the value at the specified index of a `System.Collections.SortedList` object.</summary>
  /// <param name="index">The zero-based index of the value to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.SortedList` object.</exception>
  /// <returns>The value at the specified index of the `System.Collections.SortedList` object.</returns>
  public object GetByIndex(int index);

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` object that iterates through a `System.Collections.SortedList` object.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` object for the `System.Collections.SortedList` object.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Gets the key at the specified index of a `System.Collections.SortedList` object.</summary>
  /// <param name="index">The zero-based index of the key to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.SortedList` object.</exception>
  /// <returns>The key at the specified index of the `System.Collections.SortedList` object.</returns>
  public object GetKey(int index);

  /// <summary>Gets the keys in a `System.Collections.SortedList` object.</summary>
  /// <returns>An `System.Collections.IList` object containing the keys in the `System.Collections.SortedList` object.</returns>
  public IList GetKeyList();

  /// <summary>Gets the values in a `System.Collections.SortedList` object.</summary>
  /// <returns>An `System.Collections.IList` object containing the values in the `System.Collections.SortedList` object.</returns>
  public IList GetValueList();

  /// <summary>Returns the zero-based index of the specified key in a `System.Collections.SortedList` object.</summary>
  /// <param name="key">The key to locate in the `System.Collections.SortedList` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The comparer throws an exception.</exception>
  /// <returns>The zero-based index of the `key` parameter, if `key` is found in the `System.Collections.SortedList` object; otherwise, -1.</returns>
  public int IndexOfKey(object key);

  /// <summary>Returns the zero-based index of the first occurrence of the specified value in a `System.Collections.SortedList` object.</summary>
  /// <param name="value">The value to locate in the `System.Collections.SortedList` object. The value can be `null`.</param>
  /// <returns>The zero-based index of the first occurrence of the `value` parameter, if `value` is found in the `System.Collections.SortedList` object; otherwise, -1.</returns>
  public int IndexOfValue(object value);

  /// <summary>Removes the element with the specified key from a `System.Collections.SortedList` object.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.SortedList` object is read-only. -or- The `System.Collections.SortedList` has a fixed size.</exception>
  public void Remove(object key);

  /// <summary>Removes the element at the specified index of a `System.Collections.SortedList` object.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.SortedList` object.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.SortedList` is read-only. -or- The `System.Collections.SortedList` has a fixed size.</exception>
  public void RemoveAt(int index);

  /// <summary>Replaces the value at a specific index in a `System.Collections.SortedList` object.</summary>
  /// <param name="index">The zero-based index at which to save `value`.</param>
  /// <param name="value">The `System.Object` to save into the `System.Collections.SortedList` object. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.SortedList` object.</exception>
  public void SetByIndex(int index, object value);

  /// <summary>Returns a synchronized (thread-safe) wrapper for a `System.Collections.SortedList` object.</summary>
  /// <param name="list">The `System.Collections.SortedList` object to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>A synchronized (thread-safe) wrapper for the `System.Collections.SortedList` object.</returns>
  public static SortedList Synchronized(SortedList list);

  /// <summary>Sets the capacity to the actual number of elements in a `System.Collections.SortedList` object.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.SortedList` object is read-only. -or- The `System.Collections.SortedList` has a fixed size.</exception>
  public void TrimToSize();
}
