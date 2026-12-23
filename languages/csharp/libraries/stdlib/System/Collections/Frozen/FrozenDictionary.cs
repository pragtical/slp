using System.Collections.Frozen;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Frozen.FrozenDictionary` class.</summary>
public class FrozenDictionary {

  /// <summary>Creates a `System.Collections.Frozen.FrozenDictionary` with the specified key/value pairs.</summary>
  /// <param name="source">The key/value pairs to use to populate the dictionary.</param>
  /// <returns>A `System.Collections.Frozen.FrozenDictionary` that contains the specified keys and values.</returns>
  public static FrozenDictionary<TKey,TValue> Create<TKey,TValue>(ReadOnlySpan<KeyValuePair<TKey,TValue>> source);

  /// <summary>Creates a `System.Collections.Frozen.FrozenDictionary` with the specified key/value pairs.</summary>
  /// <param name="comparer">The comparer implementation to use to compare keys for equality. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
  /// <param name="source">The key/value pairs to use to populate the dictionary.</param>
  /// <returns>A `System.Collections.Frozen.FrozenDictionary` that contains the specified keys and values.</returns>
  public static FrozenDictionary<TKey,TValue> Create<TKey,TValue>(IEqualityComparer<TKey> comparer, ReadOnlySpan<KeyValuePair<TKey,TValue>> source);

  /// <summary>Creates a `System.Collections.Frozen.FrozenDictionary` with the specified key/value pairs.</summary>
  /// <param name="source">The key/value pairs to use to populate the dictionary.</param>
  /// <param name="comparer">The comparer implementation to use to compare keys for equality. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
  /// <returns>A `System.Collections.Frozen.FrozenDictionary` that contains the specified keys and values.</returns>
  public static FrozenDictionary<TKey,TValue> ToFrozenDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source, IEqualityComparer<TKey> comparer = default);

  /// <summary>Creates a `System.Collections.Frozen.FrozenDictionary` from an `System.Collections.Generic.IEnumerable` according to specified key selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` from which to create a `System.Collections.Frozen.FrozenDictionary`.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A `System.Collections.Frozen.FrozenDictionary` that contains the keys and values selected from the input sequence.</returns>
  public static FrozenDictionary<TKey,TSource> ToFrozenDictionary<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Creates a `System.Collections.Frozen.FrozenDictionary` from an `System.Collections.Generic.IEnumerable` according to specified key selector and element selector functions.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` from which to create a `System.Collections.Frozen.FrozenDictionary`.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A `System.Collections.Frozen.FrozenDictionary` that contains the keys and values selected from the input sequence.</returns>
  public static FrozenDictionary<TKey,TElement> ToFrozenDictionary<TSource,TKey,TElement>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer = default);
}
