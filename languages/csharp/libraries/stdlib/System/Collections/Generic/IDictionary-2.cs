using System.Collections.Generic;

/// <summary>Represents a generic collection of key/value pairs.</summary>
public interface IDictionary<TKey,TValue> {

  /// <summary>Gets or sets the element with the specified key.</summary>
  /// <param name="key">The key of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` is not found.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set and the `System.Collections.Generic.IDictionary` is read-only.</exception>
  /// <returns>The element with the specified key.</returns>
  public TValue Item { get; set; }

  /// <summary>Gets an `System.Collections.Generic.ICollection` containing the keys of the `System.Collections.Generic.IDictionary`.</summary>
  /// <returns>An `System.Collections.Generic.ICollection` containing the keys of the object that implements `System.Collections.Generic.IDictionary`.</returns>
  public ICollection<TKey> Keys { get; }

  /// <summary>Gets an `System.Collections.Generic.ICollection` containing the values in the `System.Collections.Generic.IDictionary`.</summary>
  /// <returns>An `System.Collections.Generic.ICollection` containing the values in the object that implements `System.Collections.Generic.IDictionary`.</returns>
  public ICollection<TValue> Values { get; }

  /// <summary>Adds an element with the provided key and value to the `System.Collections.Generic.IDictionary`.</summary>
  /// <param name="key">The object to use as the key of the element to add.</param>
  /// <param name="value">The object to use as the value of the element to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Generic.IDictionary`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Generic.IDictionary` is read-only.</exception>
  public void Add(TKey key, TValue value);

  /// <summary>Determines whether the `System.Collections.Generic.IDictionary` contains an element with the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Generic.IDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.IDictionary` contains an element with the key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Removes the element with the specified key from the `System.Collections.Generic.IDictionary`.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Generic.IDictionary` is read-only.</exception>
  /// <returns>`true` if the element is successfully removed; otherwise, `false`. This method also returns `false` if `key` was not found in the original `System.Collections.Generic.IDictionary`.</returns>
  public bool Remove(TKey key);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get.</param>
  /// <param name="value">When this method returns, the value associated with the specified key, if the key is found; otherwise, the default value for the type of the `value` parameter. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the object that implements `System.Collections.Generic.IDictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);
}
