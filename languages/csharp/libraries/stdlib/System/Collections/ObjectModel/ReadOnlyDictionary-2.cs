using System.Collections.ObjectModel;

/// <summary>Represents a read-only, generic collection of key/value pairs.</summary>
public class ReadOnlyDictionary<TKey,TValue> {

  /// <summary>Gets the number of items in the dictionary.</summary>
  /// <returns>The number of items in the dictionary.</returns>
  public int Count { get; }

  /// <summary>Gets an empty `System.Collections.ObjectModel.ReadOnlyDictionary`.</summary>
  /// <returns>An empty `System.Collections.ObjectModel.ReadOnlyDictionary`.</returns>
  public static ReadOnlyDictionary<TKey,TValue> Empty { get; }

  /// <summary>Gets the element that has the specified key.</summary>
  /// <param name="key">The key of the element to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` is not found.</exception>
  /// <returns>The element that has the specified key.</returns>
  public TValue Item { get; }

  /// <summary>Gets a key collection that contains the keys of the dictionary.</summary>
  /// <returns>A key collection that contains the keys of the dictionary.</returns>
  public KeyCollection<TKey,TValue> Keys { get; }

  /// <summary>Gets a collection that contains the values in the dictionary.</summary>
  /// <returns>A collection that contains the values in the object that implements `System.Collections.ObjectModel.ReadOnlyDictionary`.</returns>
  public ValueCollection<TKey,TValue> Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.ReadOnlyDictionary` class that is a wrapper around the specified dictionary.</summary>
  /// <param name="dictionary">The dictionary to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  public ReadOnlyDictionary(IDictionary<TKey,TValue> dictionary);

  /// <summary>Determines whether the dictionary contains an element that has the specified key.</summary>
  /// <param name="key">The key to locate in the dictionary.</param>
  /// <returns>`true` if the dictionary contains an element that has the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.ObjectModel.ReadOnlyDictionary`.</summary>
  /// <returns>An enumerator that can be used to iterate through the collection.</returns>
  public IEnumerator<KeyValuePair<TKey,TValue>> GetEnumerator();

  /// <summary>Retrieves the value that is associated with the specified key.</summary>
  /// <param name="key">The key whose value will be retrieved.</param>
  /// <param name="value">When this method returns, the value associated with the specified key, if the key is found; otherwise, the default value for the type of the `value` parameter. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the object that implements `System.Collections.ObjectModel.ReadOnlyDictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Represents a read-only collection of the keys of a `System.Collections.ObjectModel.ReadOnlyDictionary` object.</summary>
  public class KeyCollection<TKey,TValue> {

    /// <summary>Gets the number of elements in the collection.</summary>
    /// <returns>The number of elements in the collection.</returns>
    public int Count { get; }

    /// <summary>Determines whether the `System.Collections.Generic.ICollection` contains a specific value.</summary>
    /// <param name="item">The object to locate in the `System.Collections.Generic.ICollection`.</param>
    /// <returns>`true` if `item` is found in the `System.Collections.Generic.ICollection`; otherwise, `false`.</returns>
    public bool Contains(TKey item);

    /// <summary>Copies the elements of the collection to an array, starting at a specific array index.</summary>
    /// <param name="array">The one-dimensional array that is the destination of the elements copied from the collection. The array must have zero-based indexing.</param>
    /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
    /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0.</exception>
    /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source collection is greater than the available space from `arrayIndex` to the end of the destination `array`. -or- Type `T` cannot be cast automatically to the type of the destination `array`.</exception>
    public void CopyTo(TKey[] array, int arrayIndex);

    /// <summary>Returns an enumerator that iterates through the collection.</summary>
    /// <returns>An enumerator that can be used to iterate through the collection.</returns>
    public IEnumerator<TKey> GetEnumerator();
  }

  /// <summary>Represents a read-only collection of the values of a `System.Collections.ObjectModel.ReadOnlyDictionary` object.</summary>
  public class ValueCollection<TKey,TValue> {

    /// <summary>Gets the number of elements in the collection.</summary>
    /// <returns>The number of elements in the collection.</returns>
    public int Count { get; }

    /// <summary>Copies the elements of the collection to an array, starting at a specific array index.</summary>
    /// <param name="array">The one-dimensional array that is the destination of the elements copied from the collection. The array must have zero-based indexing.</param>
    /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
    /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0.</exception>
    /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source collection is greater than the available space from `arrayIndex` to the end of the destination `array`. -or- Type `T` cannot be cast automatically to the type of the destination `array`.</exception>
    public void CopyTo(TValue[] array, int arrayIndex);

    /// <summary>Returns an enumerator that iterates through the collection.</summary>
    /// <returns>An enumerator that can be used to iterate through the collection.</returns>
    public IEnumerator<TValue> GetEnumerator();
  }
}
