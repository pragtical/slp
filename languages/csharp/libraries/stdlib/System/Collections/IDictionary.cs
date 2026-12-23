using System.Collections;

/// <summary>Represents a nongeneric collection of key/value pairs.</summary>
public interface IDictionary {

  /// <summary>Gets a value indicating whether the `System.Collections.IDictionary` object has a fixed size.</summary>
  /// <returns>`true` if the `System.Collections.IDictionary` object has a fixed size; otherwise, `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.IDictionary` object is read-only.</summary>
  /// <returns>`true` if the `System.Collections.IDictionary` object is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the element with the specified key.</summary>
  /// <param name="key">The key of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set and the `System.Collections.IDictionary` object is read-only. -or- The property is set, `key` does not exist in the collection, and the `System.Collections.IDictionary` has a fixed size.</exception>
  /// <returns>The element with the specified key, or `null` if the key does not exist.</returns>
  public object Item { get; set; }

  /// <summary>Gets an `System.Collections.ICollection` object containing the keys of the `System.Collections.IDictionary` object.</summary>
  /// <returns>An `System.Collections.ICollection` object containing the keys of the `System.Collections.IDictionary` object.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an `System.Collections.ICollection` object containing the values in the `System.Collections.IDictionary` object.</summary>
  /// <returns>An `System.Collections.ICollection` object containing the values in the `System.Collections.IDictionary` object.</returns>
  public ICollection Values { get; }

  /// <summary>Adds an element with the provided key and value to the `System.Collections.IDictionary` object.</summary>
  /// <param name="key">The `System.Object` to use as the key of the element to add.</param>
  /// <param name="value">The `System.Object` to use as the value of the element to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.IDictionary` object.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IDictionary` is read-only. -or- The `System.Collections.IDictionary` has a fixed size.</exception>
  public void Add(object key, object value);

  /// <summary>Removes all elements from the `System.Collections.IDictionary` object.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IDictionary` object is read-only.</exception>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.IDictionary` object contains an element with the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.IDictionary` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.IDictionary` contains an element with the key; otherwise, `false`.</returns>
  public bool Contains(object key);

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` object for the `System.Collections.IDictionary` object.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` object for the `System.Collections.IDictionary` object.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Removes the element with the specified key from the `System.Collections.IDictionary` object.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.IDictionary` object is read-only. -or- The `System.Collections.IDictionary` has a fixed size.</exception>
  public void Remove(object key);
}
