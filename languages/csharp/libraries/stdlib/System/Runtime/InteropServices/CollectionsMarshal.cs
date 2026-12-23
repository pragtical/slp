using System.Runtime.InteropServices;

/// <summary>An unsafe class that provides a set of methods to access the underlying data representations of collections.</summary>
public class CollectionsMarshal {

  /// <summary>Gets a `System.Span` view over a `System.Collections.BitArray`'s data.</summary>
  /// <param name="array">The `System.Collections.BitArray` whose backing storage should be viewed.</param>
  public static Span<byte> AsBytes(BitArray array);

  /// <summary>Gets a `System.Span` view over the data in a list. Items should not be added or removed from the `System.Collections.Generic.List` while the `System.Span` is in use.</summary>
  /// <param name="list">List from which to create the `System.Span`.</param>
  /// <returns>A `System.Span` instance over the `System.Collections.Generic.List`.</returns>
  public static Span<T> AsSpan<T>(List<T> list);

  /// <summary>Gets either a reference to a `TValue` in the `System.Collections.Generic.Dictionary` or a reference `null` if it does not exist in the `dictionary`.</summary>
  /// <param name="dictionary">The dictionary to get the ref to `TValue` from.</param>
  /// <param name="key">The key used for lookup.</param>
  /// <returns>A reference to a `TValue` in the `System.Collections.Generic.Dictionary` or a reference `null` if it does not exist in the `dictionary`..</returns>
  public static TValue GetValueRefOrNullRef<TKey,TValue>(Dictionary<TKey,TValue> dictionary, TKey key);

  /// <summary>Call `CollectionsMarshal.GetValueRefOrNullRef(dictionary, key)` to obtain a `TValue` value.</summary>
  public static TValue GetValueRefOrNullRef<TKey,TValue,TAlternateKey>(AlternateLookup<TKey,TValue,TAlternateKey> dictionary, TAlternateKey key);

  /// <summary>Gets a reference to a `TValue` in the specified dictionary, adding a new entry with a default value if the key does not exist.</summary>
  /// <param name="dictionary">The dictionary to get the reference to `TValue` from.</param>
  /// <param name="key">The key used for lookup.</param>
  /// <param name="exists">When this method returns, contains `true` if `key` already existed in the dictionary, and `false` if a new entry was added.</param>
  /// <returns>A reference to a `TValue` in the specified dictionary.</returns>
  public static TValue GetValueRefOrAddDefault<TKey,TValue>(Dictionary<TKey,TValue> dictionary, TKey key, out bool exists);

  /// <summary>Call `CollectionsMarshal.GetValueRefOrAddDefault(dictionary, key, exists)` to obtain a `TValue` value.</summary>
  public static TValue GetValueRefOrAddDefault<TKey,TValue,TAlternateKey>(AlternateLookup<TKey,TValue,TAlternateKey> dictionary, TAlternateKey key, out bool exists);

  /// <summary>Sets the count of the `System.Collections.Generic.List` to the specified value.</summary>
  /// <param name="list">The list to set the count of.</param>
  /// <param name="count">The value to set the list's count to.</param>
  /// <exception cref="T:System.NullReferenceException">`list` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative.</exception>
  public static void SetCount<T>(List<T> list, int count);
}
