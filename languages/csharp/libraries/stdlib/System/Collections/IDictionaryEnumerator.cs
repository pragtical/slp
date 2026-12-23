using System.Collections;

/// <summary>Enumerates the elements of a nongeneric dictionary.</summary>
public interface IDictionaryEnumerator {

  /// <summary>Gets both the key and the value of the current dictionary entry.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.IDictionaryEnumerator` is positioned before the first entry of the dictionary or after the last entry.</exception>
  /// <returns>A `System.Collections.DictionaryEntry` containing both the key and the value of the current dictionary entry.</returns>
  public DictionaryEntry Entry { get; }

  /// <summary>Gets the key of the current dictionary entry.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.IDictionaryEnumerator` is positioned before the first entry of the dictionary or after the last entry.</exception>
  /// <returns>The key of the current element of the enumeration.</returns>
  public object Key { get; }

  /// <summary>Gets the value of the current dictionary entry.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.IDictionaryEnumerator` is positioned before the first entry of the dictionary or after the last entry.</exception>
  /// <returns>The value of the current element of the enumeration.</returns>
  public object Value { get; }
}
