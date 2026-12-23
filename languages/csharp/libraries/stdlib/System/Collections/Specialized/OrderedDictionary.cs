using System.Collections.Specialized;

/// <summary>Represents a collection of key/value pairs that are accessible by the key or index.</summary>
public class OrderedDictionary {

  /// <summary>Gets the number of key/values pairs contained in the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Specialized.OrderedDictionary` collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.OrderedDictionary` collection is read-only.</summary>
  /// <returns>`true` if the `System.Collections.Specialized.OrderedDictionary` collection is read-only; otherwise, `false`. The default is `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the value at the specified index.</summary>
  /// <param name="index">The zero-based index of the value to get or set.</param>
  /// <exception cref="T:System.NotSupportedException">The property is being set and the `System.Collections.Specialized.OrderedDictionary` collection is read-only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.Specialized.OrderedDictionary.Count`.</exception>
  /// <returns>The value of the item at the specified index.</returns>
  public object Item { get; set; }

  /// <summary>Gets or sets the value with the specified key.</summary>
  /// <param name="key">The key of the value to get or set.</param>
  /// <exception cref="T:System.NotSupportedException">The property is being set and the `System.Collections.Specialized.OrderedDictionary` collection is read-only.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, attempting to get it returns `null`, and attempting to set it creates a new element using the specified key.</returns>
  public object Item { get; set; }

  /// <summary>Gets an `System.Collections.ICollection` object containing the keys in the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <returns>An `System.Collections.ICollection` object containing the keys in the `System.Collections.Specialized.OrderedDictionary` collection.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an `System.Collections.ICollection` object containing the values in the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <returns>An `System.Collections.ICollection` object containing the values in the `System.Collections.Specialized.OrderedDictionary` collection.</returns>
  public ICollection Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.OrderedDictionary` class.</summary>
  public OrderedDictionary();

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.OrderedDictionary` class using the specified comparer.</summary>
  /// <param name="comparer">The `System.Collections.IComparer` to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  public OrderedDictionary(IEqualityComparer comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.OrderedDictionary` class using the specified initial capacity.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Specialized.OrderedDictionary` collection can contain.</param>
  public OrderedDictionary(int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.OrderedDictionary` class using the specified initial capacity and comparer.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Specialized.OrderedDictionary` collection can contain.</param>
  /// <param name="comparer">The `System.Collections.IComparer` to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  public OrderedDictionary(int capacity, IEqualityComparer comparer);

  /// <summary>Adds an entry with the specified key and value into the `System.Collections.Specialized.OrderedDictionary` collection with the lowest available index.</summary>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The value of the entry to add. This value can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.OrderedDictionary` collection is read-only.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Specialized.OrderedDictionary` collection.</exception>
  public void Add(object key, object value);

  /// <summary>Returns a read-only copy of the current `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <returns>A read-only copy of the current `System.Collections.Specialized.OrderedDictionary` collection.</returns>
  public OrderedDictionary AsReadOnly();

  /// <summary>Removes all elements from the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.OrderedDictionary` collection is read-only.</exception>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Specialized.OrderedDictionary` collection contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Specialized.OrderedDictionary` collection.</param>
  /// <returns>`true` if the `System.Collections.Specialized.OrderedDictionary` collection contains an element with the specified key; otherwise, `false`.</returns>
  public bool Contains(object key);

  /// <summary>Copies the `System.Collections.Specialized.OrderedDictionary` elements to a one-dimensional `System.Array` object at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` object that is the destination of the `System.Collections.DictionaryEntry` objects copied from `System.Collections.Specialized.OrderedDictionary` collection. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` object that iterates through the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` object for the `System.Collections.Specialized.OrderedDictionary` collection.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and returns the data needed to serialize the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object containing the information required to serialize the `System.Collections.Specialized.OrderedDictionary` collection.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` object containing the source and destination of the serialized stream associated with the `System.Collections.Specialized.OrderedDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Inserts a new entry into the `System.Collections.Specialized.OrderedDictionary` collection with the specified key and value at the specified index.</summary>
  /// <param name="index">The zero-based index at which the element should be inserted.</param>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The value of the entry to add. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is out of range.</exception>
  /// <exception cref="T:System.NotSupportedException">This collection is read-only.</exception>
  public void Insert(int index, object key, object value);

  /// <summary>Removes the entry with the specified key from the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <param name="key">The key of the entry to remove.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.OrderedDictionary` collection is read-only.</exception>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void Remove(object key);

  /// <summary>Removes the entry at the specified index from the `System.Collections.Specialized.OrderedDictionary` collection.</summary>
  /// <param name="index">The zero-based index of the entry to remove.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.OrderedDictionary` collection is read-only.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.Specialized.OrderedDictionary.Count`.</exception>
  public void RemoveAt(int index);
}
