using System.Collections.Generic;

/// <summary>Represents a collection of key/value pairs that are sorted on the key.</summary>
public class SortedDictionary<TKey,TValue> {

  /// <summary>Gets the `System.Collections.Generic.IComparer` used to order the elements of the `System.Collections.Generic.SortedDictionary`.</summary>
  /// <returns>The `System.Collections.Generic.IComparer` used to order the elements of the `System.Collections.Generic.SortedDictionary`</returns>
  public IComparer<TKey> Comparer { get; }

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Generic.SortedDictionary`.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Generic.SortedDictionary`.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` does not exist in the collection.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, a get operation throws a `System.Collections.Generic.KeyNotFoundException`, and a set operation creates a new element with the specified key.</returns>
  public TValue Item { get; set; }

  /// <summary>Gets a collection containing the keys in the `System.Collections.Generic.SortedDictionary`.</summary>
  /// <returns>A `System.Collections.Generic.SortedDictionary.KeyCollection` containing the keys in the `System.Collections.Generic.SortedDictionary`.</returns>
  public KeyCollection<TKey,TValue> Keys { get; }

  /// <summary>Gets a collection containing the values in the `System.Collections.Generic.SortedDictionary`.</summary>
  /// <returns>A `System.Collections.Generic.SortedDictionary.ValueCollection` containing the values in the `System.Collections.Generic.SortedDictionary`.</returns>
  public ValueCollection<TKey,TValue> Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedDictionary` class that is empty and uses the default `System.Collections.Generic.IComparer` implementation for the key type.</summary>
  public SortedDictionary();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedDictionary` class that is empty and uses the specified `System.Collections.Generic.IComparer` implementation to compare keys.</summary>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.Comparer` for the type of the key.</param>
  public SortedDictionary(IComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedDictionary` class that contains elements copied from the specified `System.Collections.Generic.IDictionary` and uses the default `System.Collections.Generic.IComparer` implementation for the key type.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.SortedDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`dictionary` contains one or more duplicate keys.</exception>
  public SortedDictionary(IDictionary<TKey,TValue> dictionary);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedDictionary` class that contains elements copied from the specified `System.Collections.Generic.IDictionary` and uses the specified `System.Collections.Generic.IComparer` implementation to compare keys.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.SortedDictionary`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.Comparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`dictionary` contains one or more duplicate keys.</exception>
  public SortedDictionary(IDictionary<TKey,TValue> dictionary, IComparer<TKey> comparer);

  /// <summary>Adds an element with the specified key and value into the `System.Collections.Generic.SortedDictionary`.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Generic.SortedDictionary`.</exception>
  public void Add(TKey key, TValue value);

  /// <summary>Removes all elements from the `System.Collections.Generic.SortedDictionary`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Generic.SortedDictionary` contains an element with the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Generic.SortedDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedDictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Determines whether the `System.Collections.Generic.SortedDictionary` contains an element with the specified value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.SortedDictionary`. The value can be `null` for reference types.</param>
  /// <returns>`true` if the `System.Collections.Generic.SortedDictionary` contains an element with the specified value; otherwise, `false`.</returns>
  public bool ContainsValue(TValue value);

  /// <summary>Copies the elements of the `System.Collections.Generic.SortedDictionary` to the specified array of `System.Collections.Generic.KeyValuePair` structures, starting at the specified index.</summary>
  /// <param name="array">The one-dimensional array of `System.Collections.Generic.KeyValuePair` structures that is the destination of the elements copied from the current `System.Collections.Generic.SortedDictionary` The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.SortedDictionary` is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(KeyValuePair<TKey,TValue>[] array, int index);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.SortedDictionary`.</summary>
  /// <returns>A `System.Collections.Generic.SortedDictionary.Enumerator` for the `System.Collections.Generic.SortedDictionary`.</returns>
  public Enumerator<TKey,TValue> GetEnumerator();

  /// <summary>Removes the element with the specified key from the `System.Collections.Generic.SortedDictionary`.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the element is successfully removed; otherwise, `false`. This method also returns `false` if `key` is not found in the `System.Collections.Generic.SortedDictionary`.</returns>
  public bool Remove(TKey key);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get.</param>
  /// <param name="value">When this method returns, the value associated with the specified key, if the key is found; otherwise, the default value for the type of the `value` parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.SortedDictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Enumerates the elements of a `System.Collections.Generic.SortedDictionary`.</summary>
  public struct Enumerator<TKey,TValue> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element in the `System.Collections.Generic.SortedDictionary` at the current position of the enumerator.</returns>
    public KeyValuePair<TKey,TValue> Current { get; }

    /// <summary>Releases all resources used by the `System.Collections.Generic.SortedDictionary.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.SortedDictionary`.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }

  /// <summary>Represents the collection of keys in a `System.Collections.Generic.SortedDictionary`. This class cannot be inherited.</summary>
  public class KeyCollection<TKey,TValue> {

    /// <summary>Gets the number of elements contained in the `System.Collections.Generic.SortedDictionary.KeyCollection`.</summary>
    /// <returns>The number of elements contained in the `System.Collections.Generic.SortedDictionary.KeyCollection`.</returns>
    public int Count { get; }

    /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedDictionary.KeyCollection` class that reflects the keys in the specified `System.Collections.Generic.SortedDictionary`.</summary>
    /// <param name="dictionary">The `System.Collections.Generic.SortedDictionary` whose keys are reflected in the new `System.Collections.Generic.SortedDictionary.KeyCollection`.</param>
    /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
    public KeyCollection(SortedDictionary<TKey,TValue> dictionary);

    /// <summary>Copies the `System.Collections.Generic.SortedDictionary.KeyCollection` elements to an existing one-dimensional array, starting at the specified array index.</summary>
    /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.SortedDictionary.KeyCollection`. The array must have zero-based indexing.</param>
    /// <param name="index">The zero-based index in `array` at which copying begins.</param>
    /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0.</exception>
    /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.SortedDictionary.KeyCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
    public void CopyTo(TKey[] array, int index);

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.SortedDictionary.KeyCollection`.</summary>
    /// <returns>A `System.Collections.Generic.SortedDictionary.KeyCollection.Enumerator` structure for the `System.Collections.Generic.SortedDictionary.KeyCollection`.</returns>
    public Enumerator<TKey,TValue> GetEnumerator();

    /// <summary>Determines whether the `System.Collections.Generic.ICollection` contains a specific value.</summary>
    /// <param name="item">The object to locate in the `System.Collections.Generic.ICollection`.</param>
    /// <returns>`true` if `item` is found in the `System.Collections.Generic.ICollection`; otherwise, `false`.</returns>
    public bool Contains(TKey item);

    /// <summary>Enumerates the elements of a `System.Collections.Generic.SortedDictionary.KeyCollection`.</summary>
    public struct Enumerator<TKey,TValue> {

      /// <summary>Gets the element at the current position of the enumerator.</summary>
      /// <returns>The element in the `System.Collections.Generic.SortedDictionary.KeyCollection` at the current position of the enumerator.</returns>
      public TKey Current { get; }

      /// <summary>Releases all resources used by the `System.Collections.Generic.SortedDictionary.KeyCollection.Enumerator`.</summary>
      public void Dispose();

      /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.SortedDictionary.KeyCollection`.</summary>
      /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
      /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
      public bool MoveNext();
    }
  }

  /// <summary>Represents the collection of values in a `System.Collections.Generic.SortedDictionary`. This class cannot be inherited.</summary>
  public class ValueCollection<TKey,TValue> {

    /// <summary>Gets the number of elements contained in the `System.Collections.Generic.SortedDictionary.ValueCollection`.</summary>
    /// <returns>The number of elements contained in the `System.Collections.Generic.SortedDictionary.ValueCollection`.</returns>
    public int Count { get; }

    /// <summary>Initializes a new instance of the `System.Collections.Generic.SortedDictionary.ValueCollection` class that reflects the values in the specified `System.Collections.Generic.SortedDictionary`.</summary>
    /// <param name="dictionary">The `System.Collections.Generic.SortedDictionary` whose values are reflected in the new `System.Collections.Generic.SortedDictionary.ValueCollection`.</param>
    /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
    public ValueCollection(SortedDictionary<TKey,TValue> dictionary);

    /// <summary>Copies the `System.Collections.Generic.SortedDictionary.ValueCollection` elements to an existing one-dimensional array, starting at the specified array index.</summary>
    /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `System.Collections.Generic.SortedDictionary.ValueCollection`. The array must have zero-based indexing.</param>
    /// <param name="index">The zero-based index in `array` at which copying begins.</param>
    /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0.</exception>
    /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.SortedDictionary.ValueCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
    public void CopyTo(TValue[] array, int index);

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.SortedDictionary.ValueCollection`.</summary>
    /// <returns>A `System.Collections.Generic.SortedDictionary.ValueCollection.Enumerator` structure for the `System.Collections.Generic.SortedDictionary.ValueCollection`.</returns>
    public Enumerator<TKey,TValue> GetEnumerator();

    /// <summary>Enumerates the elements of a `System.Collections.Generic.SortedDictionary.ValueCollection`.</summary>
    public struct Enumerator<TKey,TValue> {

      /// <summary>Gets the element at the current position of the enumerator.</summary>
      /// <returns>The element in the `System.Collections.Generic.SortedDictionary.ValueCollection` at the current position of the enumerator.</returns>
      public TValue Current { get; }

      /// <summary>Releases all resources used by the `System.Collections.Generic.SortedDictionary.ValueCollection.Enumerator`.</summary>
      public void Dispose();

      /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.SortedDictionary.ValueCollection`.</summary>
      /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
      /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
      public bool MoveNext();
    }
  }
}
