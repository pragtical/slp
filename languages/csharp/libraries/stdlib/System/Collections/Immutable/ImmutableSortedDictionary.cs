using System.Collections.Immutable;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Immutable.ImmutableSortedDictionary` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableSortedDictionary {

  /// <summary>Creates a new immutable sorted dictionary builder.</summary>
  /// <returns>The immutable collection builder.</returns>
  public static Builder<TKey,TValue> CreateBuilder<TKey,TValue>();

  /// <summary>Creates a new immutable sorted dictionary builder.</summary>
  /// <param name="keyComparer">The key comparer.</param>
  /// <returns>The immutable collection builder.</returns>
  public static Builder<TKey,TValue> CreateBuilder<TKey,TValue>(IComparer<TKey> keyComparer);

  /// <summary>Creates a new immutable sorted dictionary builder.</summary>
  /// <param name="keyComparer">The key comparer.</param>
  /// <param name="valueComparer">The value comparer.</param>
  /// <returns>The immutable collection builder.</returns>
  public static Builder<TKey,TValue> CreateBuilder<TKey,TValue>(IComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);

  /// <summary>Creates a new immutable sorted dictionary from the specified range of items with the specified key comparer.</summary>
  /// <param name="keyComparer">The comparer implementation to use to evaluate keys for equality and sorting.</param>
  /// <param name="items">The items to add to the sorted dictionary.</param>
  /// <returns>The new immutable sorted dictionary that contains the specified items and uses the specified key comparer.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> CreateRange<TKey,TValue>(IComparer<TKey> keyComparer, IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates a new immutable sorted dictionary from the specified range of items with the specified key and value comparers.</summary>
  /// <param name="keyComparer">The comparer implementation to use to compare keys for equality and sorting.</param>
  /// <param name="valueComparer">The comparer implementation to use to compare values for equality.</param>
  /// <param name="items">The items to add to the sorted dictionary before it's immutable.</param>
  /// <returns>An immutable sorted dictionary that contains the specified items and uses the specified comparers.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> CreateRange<TKey,TValue>(IComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer, IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates an immutable sorted dictionary that contains the specified items and uses the default comparer.</summary>
  /// <param name="items">The items to add to the sorted dictionary before it's immutable.</param>
  /// <returns>An immutable sorted dictionary that contains the specified items.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> CreateRange<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates an empty immutable sorted dictionary.</summary>
  /// <returns>An empty immutable sorted dictionary.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> Create<TKey,TValue>();

  /// <summary>Creates an empty immutable sorted dictionary that uses the specified key comparer.</summary>
  /// <param name="keyComparer">The implementation to use to determine the equality of keys in the dictionary.</param>
  /// <returns>An empty immutable sorted dictionary.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> Create<TKey,TValue>(IComparer<TKey> keyComparer);

  /// <summary>Creates an empty immutable sorted dictionary that uses the specified key and value comparers.</summary>
  /// <param name="keyComparer">The implementation to use to determine the equality of keys in the dictionary.</param>
  /// <param name="valueComparer">The implementation to use to determine the equality of values in the dictionary.</param>
  /// <returns>An empty immutable sorted dictionary.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> Create<TKey,TValue>(IComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);

  /// <summary>Enumerates a sequence of key/value pairs and produces an immutable sorted dictionary of its contents.</summary>
  /// <param name="source">The sequence of key/value pairs to enumerate.</param>
  /// <returns>An immutable sorted dictionary that contains the key/value pairs in the specified sequence.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> ToImmutableSortedDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source);

  /// <summary>Enumerates a sequence of key/value pairs and produces an immutable dictionary of its contents by using the specified key comparer.</summary>
  /// <param name="source">The sequence of key/value pairs to enumerate.</param>
  /// <param name="keyComparer">The key comparer to use when building the immutable dictionary.</param>
  /// <returns>An immutable sorted dictionary that contains the key/value pairs in the specified sequence.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> ToImmutableSortedDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source, IComparer<TKey> keyComparer);

  /// <summary>Enumerates a sequence of key/value pairs and produces an immutable sorted dictionary of its contents by using the specified key and value comparers.</summary>
  /// <param name="source">The sequence of key/value pairs to enumerate.</param>
  /// <param name="keyComparer">The key comparer to use when building the immutable dictionary.</param>
  /// <param name="valueComparer">The value comparer to use for the immutable dictionary.</param>
  /// <returns>An immutable sorted dictionary that contains the key/value pairs in the specified sequence.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> ToImmutableSortedDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source, IComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);

  /// <summary>Call `ImmutableSortedDictionary.ToImmutableSortedDictionary(builder)` to obtain a `ImmutableSortedDictionary&lt;TKey,TValue&gt;` value.</summary>
  public static ImmutableSortedDictionary<TKey,TValue> ToImmutableSortedDictionary<TKey,TValue>(Builder<TKey,TValue> builder);

  /// <summary>Enumerates and transforms a sequence, and produces an immutable sorted dictionary of its contents.</summary>
  /// <param name="source">The sequence to enumerate to generate the dictionary.</param>
  /// <param name="keySelector">The function that will produce the key for the dictionary from each sequence element.</param>
  /// <param name="elementSelector">The function that will produce the value for the dictionary from each sequence element.</param>
  /// <returns>An immutable sorted dictionary that contains the items in the specified sequence.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> ToImmutableSortedDictionary<TSource,TKey,TValue>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TValue> elementSelector);

  /// <summary>Enumerates and transforms a sequence, and produces an immutable sorted dictionary of its contents by using the specified key comparer.</summary>
  /// <param name="source">The sequence to enumerate to generate the dictionary.</param>
  /// <param name="keySelector">The function that will produce the key for the dictionary from each sequence element.</param>
  /// <param name="elementSelector">The function that will produce the value for the dictionary from each sequence element.</param>
  /// <param name="keyComparer">The key comparer to use for the dictionary.</param>
  /// <returns>An immutable dictionary that contains the items in the specified sequence.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> ToImmutableSortedDictionary<TSource,TKey,TValue>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TValue> elementSelector, IComparer<TKey> keyComparer);

  /// <summary>Enumerates and transforms a sequence, and produces an immutable sorted dictionary of its contents by using the specified key and value comparers.</summary>
  /// <param name="source">The sequence to enumerate to generate the dictionary.</param>
  /// <param name="keySelector">The function that will produce the key for the dictionary from each sequence element.</param>
  /// <param name="elementSelector">The function that will produce the value for the dictionary from each sequence element.</param>
  /// <param name="keyComparer">The key comparer to use for the dictionary.</param>
  /// <param name="valueComparer">The value comparer to use for the dictionary.</param>
  /// <returns>An immutable sorted dictionary that contains the items in the specified sequence.</returns>
  public static ImmutableSortedDictionary<TKey,TValue> ToImmutableSortedDictionary<TSource,TKey,TValue>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TValue> elementSelector, IComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);
}
