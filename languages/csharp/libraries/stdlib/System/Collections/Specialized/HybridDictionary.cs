using System.Collections.Specialized;

/// <summary>Implements `IDictionary` by using a `System.Collections.Specialized.ListDictionary` while the collection is small, and then switching to a `System.Collections.Hashtable` when the collection gets large.</summary>
public class HybridDictionary {

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Specialized.HybridDictionary`.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Specialized.HybridDictionary`. Retrieving the value of this property is an O(1) operation.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.HybridDictionary` has a fixed size.</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.HybridDictionary` is read-only.</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.HybridDictionary` is synchronized (thread safe).</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, attempting to get it returns `null`, and attempting to set it creates a new entry using the specified key.</returns>
  public object Item { get; set; }

  /// <summary>Gets an `System.Collections.ICollection` containing the keys in the `System.Collections.Specialized.HybridDictionary`.</summary>
  /// <returns>An `System.Collections.ICollection` containing the keys in the `System.Collections.Specialized.HybridDictionary`.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.Specialized.HybridDictionary`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.Specialized.HybridDictionary`.</returns>
  public object SyncRoot { get; }

  /// <summary>Gets an `System.Collections.ICollection` containing the values in the `System.Collections.Specialized.HybridDictionary`.</summary>
  /// <returns>An `System.Collections.ICollection` containing the values in the `System.Collections.Specialized.HybridDictionary`.</returns>
  public ICollection Values { get; }

  /// <summary>Creates an empty case-sensitive `System.Collections.Specialized.HybridDictionary`.</summary>
  public HybridDictionary();

  /// <summary>Creates an empty `System.Collections.Specialized.HybridDictionary` with the specified case sensitivity.</summary>
  /// <param name="caseInsensitive">A Boolean that denotes whether the `System.Collections.Specialized.HybridDictionary` is case-insensitive.</param>
  public HybridDictionary(bool caseInsensitive);

  /// <summary>Creates a case-sensitive `System.Collections.Specialized.HybridDictionary` with the specified initial size.</summary>
  /// <param name="initialSize">The approximate number of entries that the `System.Collections.Specialized.HybridDictionary` can initially contain.</param>
  public HybridDictionary(int initialSize);

  /// <summary>Creates a `System.Collections.Specialized.HybridDictionary` with the specified initial size and case sensitivity.</summary>
  /// <param name="initialSize">The approximate number of entries that the `System.Collections.Specialized.HybridDictionary` can initially contain.</param>
  /// <param name="caseInsensitive">A Boolean that denotes whether the `System.Collections.Specialized.HybridDictionary` is case-insensitive.</param>
  public HybridDictionary(int initialSize, bool caseInsensitive);

  /// <summary>Adds an entry with the specified key and value into the `System.Collections.Specialized.HybridDictionary`.</summary>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The value of the entry to add. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An entry with the same key already exists in the `System.Collections.Specialized.HybridDictionary`.</exception>
  public void Add(object key, object value);

  /// <summary>Removes all entries from the `System.Collections.Specialized.HybridDictionary`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Specialized.HybridDictionary` contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Specialized.HybridDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Specialized.HybridDictionary` contains an entry with the specified key; otherwise, `false`.</returns>
  public bool Contains(object key);

  /// <summary>Copies the `System.Collections.Specialized.HybridDictionary` entries to a one-dimensional `System.Array` instance at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the `System.Collections.DictionaryEntry` objects copied from `System.Collections.Specialized.HybridDictionary`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.Specialized.HybridDictionary` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.Specialized.HybridDictionary` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` that iterates through the `System.Collections.Specialized.HybridDictionary`.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` for the `System.Collections.Specialized.HybridDictionary`.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Removes the entry with the specified key from the `System.Collections.Specialized.HybridDictionary`.</summary>
  /// <param name="key">The key of the entry to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void Remove(object key);
}
