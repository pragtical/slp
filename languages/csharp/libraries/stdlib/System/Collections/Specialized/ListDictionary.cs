using System.Collections.Specialized;

/// <summary>Implements `IDictionary` using a singly linked list. Recommended for collections that typically include fewer than 10 items.</summary>
public class ListDictionary {

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Specialized.ListDictionary`.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Specialized.ListDictionary`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.ListDictionary` has a fixed size.</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.ListDictionary` is read-only.</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.ListDictionary` is synchronized (thread safe).</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, attempting to get it returns `null`, and attempting to set it creates a new entry using the specified key.</returns>
  public object Item { get; set; }

  /// <summary>Gets an `System.Collections.ICollection` containing the keys in the `System.Collections.Specialized.ListDictionary`.</summary>
  /// <returns>An `System.Collections.ICollection` containing the keys in the `System.Collections.Specialized.ListDictionary`.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.Specialized.ListDictionary`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.Specialized.ListDictionary`.</returns>
  public object SyncRoot { get; }

  /// <summary>Gets an `System.Collections.ICollection` containing the values in the `System.Collections.Specialized.ListDictionary`.</summary>
  /// <returns>An `System.Collections.ICollection` containing the values in the `System.Collections.Specialized.ListDictionary`.</returns>
  public ICollection Values { get; }

  /// <summary>Creates an empty `System.Collections.Specialized.ListDictionary` using the default comparer.</summary>
  public ListDictionary();

  /// <summary>Creates an empty `System.Collections.Specialized.ListDictionary` using the specified comparer.</summary>
  /// <param name="comparer">The `System.Collections.IComparer` to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  public ListDictionary(IComparer comparer);

  /// <summary>Adds an entry with the specified key and value into the `System.Collections.Specialized.ListDictionary`.</summary>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The value of the entry to add. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An entry with the same key already exists in the `System.Collections.Specialized.ListDictionary`.</exception>
  public void Add(object key, object value);

  /// <summary>Removes all entries from the `System.Collections.Specialized.ListDictionary`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Specialized.ListDictionary` contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Specialized.ListDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Specialized.ListDictionary` contains an entry with the specified key; otherwise, `false`.</returns>
  public bool Contains(object key);

  /// <summary>Copies the `System.Collections.Specialized.ListDictionary` entries to a one-dimensional `System.Array` instance at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the `System.Collections.DictionaryEntry` objects copied from `System.Collections.Specialized.ListDictionary`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.Specialized.ListDictionary` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.Specialized.ListDictionary` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` that iterates through the `System.Collections.Specialized.ListDictionary`.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` for the `System.Collections.Specialized.ListDictionary`.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Removes the entry with the specified key from the `System.Collections.Specialized.ListDictionary`.</summary>
  /// <param name="key">The key of the entry to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void Remove(object key);
}
