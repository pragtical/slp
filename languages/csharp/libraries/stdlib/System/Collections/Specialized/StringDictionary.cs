using System.Collections.Specialized;

/// <summary>Implements a hash table with the key and the value strongly typed to be strings rather than objects.</summary>
public class StringDictionary {

  /// <summary>Gets the number of key/value pairs in the `System.Collections.Specialized.StringDictionary`.</summary>
  /// <returns>The number of key/value pairs in the `System.Collections.Specialized.StringDictionary`. Retrieving the value of this property is an O(1) operation.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.Specialized.StringDictionary` is synchronized (thread safe).</summary>
  /// <returns>`true` if access to the `System.Collections.Specialized.StringDictionary` is synchronized (thread safe); otherwise, `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, Get returns `null`, and Set creates a new entry with the specified key.</returns>
  public string Item { get; set; }

  /// <summary>Gets a collection of keys in the `System.Collections.Specialized.StringDictionary`.</summary>
  /// <returns>An `System.Collections.ICollection` that provides the keys in the `System.Collections.Specialized.StringDictionary`.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.Specialized.StringDictionary`.</summary>
  /// <returns>An `System.Object` that can be used to synchronize access to the `System.Collections.Specialized.StringDictionary`.</returns>
  public object SyncRoot { get; }

  /// <summary>Gets a collection of values in the `System.Collections.Specialized.StringDictionary`.</summary>
  /// <returns>An `System.Collections.ICollection` that provides the values in the `System.Collections.Specialized.StringDictionary`.</returns>
  public ICollection Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.StringDictionary` class.</summary>
  public StringDictionary();

  /// <summary>Adds an entry with the specified key and value into the `System.Collections.Specialized.StringDictionary`.</summary>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The value of the entry to add. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An entry with the same key already exists in the `System.Collections.Specialized.StringDictionary`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.StringDictionary` is read-only.</exception>
  public void Add(string key, string value);

  /// <summary>Removes all entries from the `System.Collections.Specialized.StringDictionary`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.StringDictionary` is read-only.</exception>
  public void Clear();

  /// <summary>Determines if the `System.Collections.Specialized.StringDictionary` contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Specialized.StringDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">The key is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Specialized.StringDictionary` contains an entry with the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(string key);

  /// <summary>Determines if the `System.Collections.Specialized.StringDictionary` contains a specific value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Specialized.StringDictionary`. The value can be `null`.</param>
  /// <returns>`true` if the `System.Collections.Specialized.StringDictionary` contains an element with the specified value; otherwise, `false`.</returns>
  public bool ContainsValue(string value);

  /// <summary>Copies the string dictionary values to a one-dimensional `System.Array` instance at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the values copied from the `System.Collections.Specialized.StringDictionary`.</param>
  /// <param name="index">The index in the array where copying begins.</param>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the `System.Collections.Specialized.StringDictionary` is greater than the available space from `index` to the end of `array`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Returns an enumerator that iterates through the string dictionary.</summary>
  /// <returns>An `System.Collections.IEnumerator` that iterates through the string dictionary.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Removes the entry with the specified key from the string dictionary.</summary>
  /// <param name="key">The key of the entry to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The key is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Specialized.StringDictionary` is read-only.</exception>
  public void Remove(string key);
}
