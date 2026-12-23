using System.Collections;

/// <summary>Defines a dictionary key/value pair that can be set or retrieved.</summary>
public struct DictionaryEntry {

  /// <summary>Gets or sets the key in the key/value pair.</summary>
  /// <returns>The key in the key/value pair.</returns>
  public object Key { get; set; }

  /// <summary>Gets or sets the value in the key/value pair.</summary>
  /// <returns>The value in the key/value pair.</returns>
  public object Value { get; set; }

  /// <summary>Initializes an instance of the `System.Collections.DictionaryEntry` type with the specified key and value.</summary>
  /// <param name="key">The object defined in each key/value pair.</param>
  /// <param name="value">The definition associated with `key`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null` and the .NET Framework version is 1.0 or 1.1.</exception>
  public DictionaryEntry(object key, object value);

  /// <summary>Deconstructs the current `System.Collections.DictionaryEntry`.</summary>
  /// <param name="key">The key of the current `System.Collections.DictionaryEntry`.</param>
  /// <param name="value">The value of the current `System.Collections.DictionaryEntry`.</param>
  public void Deconstruct(out object key, out object value);
}
