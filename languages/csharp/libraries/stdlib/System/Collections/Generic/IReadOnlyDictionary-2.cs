using System.Collections.Generic;

/// <summary>Represents a generic read-only collection of key/value pairs.</summary>
public interface IReadOnlyDictionary<TKey,TValue> {

  /// <summary>Gets the element that has the specified key in the read-only dictionary.</summary>
  /// <param name="key">The key to locate.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` is not found.</exception>
  /// <returns>The element that has the specified key in the read-only dictionary.</returns>
  public TValue Item { get; }

  /// <summary>Gets an enumerable collection that contains the keys in the read-only dictionary.</summary>
  /// <returns>An enumerable collection that contains the keys in the read-only dictionary.</returns>
  public IEnumerable<TKey> Keys { get; }

  /// <summary>Gets an enumerable collection that contains the values in the read-only dictionary.</summary>
  /// <returns>An enumerable collection that contains the values in the read-only dictionary.</returns>
  public IEnumerable<TValue> Values { get; }

  /// <summary>Determines whether the read-only dictionary contains an element that has the specified key.</summary>
  /// <param name="key">The key to locate.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the read-only dictionary contains an element that has the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Gets the value that is associated with the specified key.</summary>
  /// <param name="key">The key to locate.</param>
  /// <param name="value">When this method returns, the value associated with the specified key, if the key is found; otherwise, the default value for the type of the `value` parameter. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the object that implements the `System.Collections.Generic.IReadOnlyDictionary` interface contains an element that has the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);
}
