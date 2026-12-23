using System.Collections.Generic;

/// <summary>Creates instances of the `System.Collections.Generic.KeyValuePair` struct.</summary>
public class KeyValuePair {

  /// <summary>Creates a new key/value pair instance using provided values.</summary>
  /// <param name="key">The key of the new `System.Collections.Generic.KeyValuePair` to be created.</param>
  /// <param name="value">The value of the new `System.Collections.Generic.KeyValuePair` to be created.</param>
  /// <returns>A key/value pair containing the provided arguments as values.</returns>
  public static KeyValuePair<TKey,TValue> Create<TKey,TValue>(TKey key, TValue value);
}
