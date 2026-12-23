using System.Collections.Generic;

/// <summary>Defines a key/value pair that can be set or retrieved.</summary>
public struct KeyValuePair<TKey,TValue> {

  /// <summary>Gets the key in the key/value pair.</summary>
  /// <returns>A `TKey` that is the key of the `System.Collections.Generic.KeyValuePair`.</returns>
  public TKey Key { get; }

  /// <summary>Gets the value in the key/value pair.</summary>
  /// <returns>A `TValue` that is the value of the `System.Collections.Generic.KeyValuePair`.</returns>
  public TValue Value { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.KeyValuePair` structure with the specified key and value.</summary>
  /// <param name="key">The object defined in each key/value pair.</param>
  /// <param name="value">The definition associated with `key`.</param>
  public KeyValuePair(TKey key, TValue value);

  /// <summary>Deconstructs the current `System.Collections.Generic.KeyValuePair`.</summary>
  /// <param name="key">The key of the current `System.Collections.Generic.KeyValuePair`.</param>
  /// <param name="value">The value of the current `System.Collections.Generic.KeyValuePair`.</param>
  public void Deconstruct(out TKey key, out TValue value);

  /// <summary>Returns a string representation of the `System.Collections.Generic.KeyValuePair`, using the string representations of the key and value.</summary>
  /// <returns>A string representation of the `System.Collections.Generic.KeyValuePair`, which includes the string representations of the key and value.</returns>
  public string ToString();
}
