using System.Collections.Immutable;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Immutable.ImmutableDictionary` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableDictionary {

  /// <summary>Determines whether the specified immutable dictionary contains the specified key/value pair.</summary>
  /// <param name="map">The immutable dictionary to search.</param>
  /// <param name="key">The key to locate in the immutable dictionary.</param>
  /// <param name="value">The value to locate on the specified key, if the key is found.</param>
  /// <returns>`true` if this map contains the specified key/value pair; otherwise, `false`.</returns>
  public static bool Contains<TKey,TValue>(IImmutableDictionary<TKey,TValue> map, TKey key, TValue value);

  /// <summary>Creates a new immutable dictionary builder.</summary>
  /// <returns>The new builder.</returns>
  public static Builder<TKey,TValue> CreateBuilder<TKey,TValue>();

  /// <summary>Creates a new immutable dictionary builder.</summary>
  /// <param name="keyComparer">The key comparer.</param>
  /// <returns>The new builder.</returns>
  public static Builder<TKey,TValue> CreateBuilder<TKey,TValue>(IEqualityComparer<TKey> keyComparer);

  /// <summary>Creates a new immutable dictionary builder.</summary>
  /// <param name="keyComparer">The key comparer.</param>
  /// <param name="valueComparer">The value comparer.</param>
  /// <returns>The new builder.</returns>
  public static Builder<TKey,TValue> CreateBuilder<TKey,TValue>(IEqualityComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);

  /// <summary>Creates a new immutable dictionary that contains the specified items.</summary>
  /// <param name="items">The items used to populate the dictionary before it's immutable.</param>
  /// <returns>A new immutable dictionary that contains the specified items.</returns>
  public static ImmutableDictionary<TKey,TValue> CreateRange<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates a new immutable dictionary that contains the specified items.</summary>
  /// <param name="items">The items used to populate the dictionary before it's immutable.</param>
  /// <returns>A new immutable dictionary that contains the specified items.</returns>
  public static ImmutableDictionary<TKey,TValue> CreateRangeWithOverwrite<TKey,TValue>(ReadOnlySpan<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates a new immutable dictionary that contains the specified items and uses the specified key comparer.</summary>
  /// <param name="keyComparer">The comparer implementation to use to compare keys for equality.</param>
  /// <param name="items">The items to add to the dictionary before it's immutable.</param>
  /// <returns>A new immutable dictionary that contains the specified items and uses the specified comparer.</returns>
  public static ImmutableDictionary<TKey,TValue> CreateRange<TKey,TValue>(IEqualityComparer<TKey> keyComparer, IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates a new immutable dictionary that contains the specified items and uses the specified key comparer.</summary>
  /// <param name="keyComparer">The comparer implementation to use to compare keys for equality.</param>
  /// <param name="items">The items to add to the dictionary before it's immutable.</param>
  /// <returns>A new immutable dictionary that contains the specified items and uses the specified comparer.</returns>
  public static ImmutableDictionary<TKey,TValue> CreateRangeWithOverwrite<TKey,TValue>(IEqualityComparer<TKey> keyComparer, ReadOnlySpan<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates a new immutable dictionary that contains the specified items and uses the specified key comparer.</summary>
  /// <param name="keyComparer">The comparer implementation to use to compare keys for equality.</param>
  /// <param name="valueComparer">The comparer implementation to use to compare values for equality.</param>
  /// <param name="items">The items to add to the dictionary before it's immutable.</param>
  /// <returns>A new immutable dictionary that contains the specified items and uses the specified comparer.</returns>
  public static ImmutableDictionary<TKey,TValue> CreateRange<TKey,TValue>(IEqualityComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer, IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates an empty immutable dictionary.</summary>
  /// <returns>An empty immutable dictionary.</returns>
  public static ImmutableDictionary<TKey,TValue> Create<TKey,TValue>();

  /// <summary>Creates an empty immutable dictionary that uses the specified key comparer.</summary>
  /// <param name="keyComparer">The implementation to use to determine the equality of keys in the dictionary.</param>
  /// <returns>An empty immutable dictionary.</returns>
  public static ImmutableDictionary<TKey,TValue> Create<TKey,TValue>(IEqualityComparer<TKey> keyComparer);

  /// <summary>Creates an empty immutable dictionary that uses the specified key and value comparers.</summary>
  /// <param name="keyComparer">The implementation to use to determine the equality of keys in the dictionary.</param>
  /// <param name="valueComparer">The implementation to use to determine the equality of values in the dictionary.</param>
  /// <returns>An empty immutable dictionary.</returns>
  public static ImmutableDictionary<TKey,TValue> Create<TKey,TValue>(IEqualityComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);

  /// <summary>Gets the value for a given key if a matching key exists in the dictionary.</summary>
  /// <param name="dictionary">The dictionary to retrieve the value from.</param>
  /// <param name="key">The key to search for.</param>
  /// <returns>The value for the key, or `default(TValue)` if no matching key was found.</returns>
  public static TValue GetValueOrDefault<TKey,TValue>(IImmutableDictionary<TKey,TValue> dictionary, TKey key);

  /// <summary>Gets the value for a given key if a matching key exists in the dictionary.</summary>
  /// <param name="dictionary">The dictionary to retrieve the value from.</param>
  /// <param name="key">The key to search for.</param>
  /// <param name="defaultValue">The default value to return if no matching key is found in the dictionary.</param>
  /// <returns>The value for the key, or `defaultValue` if no matching key was found.</returns>
  public static TValue GetValueOrDefault<TKey,TValue>(IImmutableDictionary<TKey,TValue> dictionary, TKey key, TValue defaultValue);

  /// <summary>Enumerates a sequence of key/value pairs and produces an immutable dictionary of its contents.</summary>
  /// <param name="source">The sequence of key/value pairs to enumerate.</param>
  /// <returns>An immutable dictionary that contains the key/value pairs in the specified sequence.</returns>
  public static ImmutableDictionary<TKey,TValue> ToImmutableDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source);

  /// <summary>Enumerates a sequence of key/value pairs and produces an immutable dictionary of its contents by using the specified key comparer.</summary>
  /// <param name="source">The sequence of key/value pairs to enumerate.</param>
  /// <param name="keyComparer">The key comparer to use when building the immutable dictionary.</param>
  /// <returns>An immutable dictionary that contains the key/value pairs in the specified sequence.</returns>
  public static ImmutableDictionary<TKey,TValue> ToImmutableDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source, IEqualityComparer<TKey> keyComparer);

  /// <summary>Enumerates a sequence of key/value pairs and produces an immutable dictionary of its contents by using the specified key and value comparers.</summary>
  /// <param name="source">The sequence of key/value pairs to enumerate.</param>
  /// <param name="keyComparer">The key comparer to use when building the immutable dictionary.</param>
  /// <param name="valueComparer">The value comparer to use for the immutable dictionary.</param>
  /// <returns>An immutable dictionary that contains the key/value pairs in the specified sequence.</returns>
  public static ImmutableDictionary<TKey,TValue> ToImmutableDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source, IEqualityComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);

  /// <summary>Constructs an immutable dictionary from an existing collection of elements, applying a transformation function to the source keys.</summary>
  /// <param name="source">The source collection used to generate the immutable dictionary.</param>
  /// <param name="keySelector">The function used to transform keys for the immutable dictionary.</param>
  /// <returns>The immutable dictionary that contains elements from `source`, with keys transformed by applying `keySelector`.</returns>
  public static ImmutableDictionary<TKey,TSource> ToImmutableDictionary<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Constructs an immutable dictionary based on some transformation of a sequence.</summary>
  /// <param name="source">The source collection used to generate the immutable dictionary.</param>
  /// <param name="keySelector">The function used to transform keys for the immutable dictionary.</param>
  /// <param name="keyComparer">The key comparer to use for the dictionary.</param>
  /// <returns>The immutable dictionary that contains elements from `source`, with keys transformed by applying `keySelector`.</returns>
  public static ImmutableDictionary<TKey,TSource> ToImmutableDictionary<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> keyComparer);

  /// <summary>Call `ImmutableDictionary.ToImmutableDictionary(builder)` to obtain a `ImmutableDictionary&lt;TKey,TValue&gt;` value.</summary>
  public static ImmutableDictionary<TKey,TValue> ToImmutableDictionary<TKey,TValue>(Builder<TKey,TValue> builder);

  /// <summary>Enumerates and transforms a sequence, and produces an immutable dictionary of its contents.</summary>
  /// <param name="source">The sequence to enumerate to generate the dictionary.</param>
  /// <param name="keySelector">The function that will produce the key for the dictionary from each sequence element.</param>
  /// <param name="elementSelector">The function that will produce the value for the dictionary from each sequence element.</param>
  /// <returns>An immutable dictionary that contains the items in the specified sequence.</returns>
  public static ImmutableDictionary<TKey,TValue> ToImmutableDictionary<TSource,TKey,TValue>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TValue> elementSelector);

  /// <summary>Enumerates and transforms a sequence, and produces an immutable dictionary of its contents by using the specified key comparer.</summary>
  /// <param name="source">The sequence to enumerate to generate the dictionary.</param>
  /// <param name="keySelector">The function that will produce the key for the dictionary from each sequence element.</param>
  /// <param name="elementSelector">The function that will produce the value for the dictionary from each sequence element.</param>
  /// <param name="keyComparer">The key comparer to use for the dictionary.</param>
  /// <returns>An immutable dictionary that contains the items in the specified sequence.</returns>
  public static ImmutableDictionary<TKey,TValue> ToImmutableDictionary<TSource,TKey,TValue>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TValue> elementSelector, IEqualityComparer<TKey> keyComparer);

  /// <summary>Enumerates and transforms a sequence, and produces an immutable dictionary of its contents by using the specified key and value comparers.</summary>
  /// <param name="source">The sequence to enumerate to generate the dictionary.</param>
  /// <param name="keySelector">The function that will produce the key for the dictionary from each sequence element.</param>
  /// <param name="elementSelector">The function that will produce the value for the dictionary from each sequence element.</param>
  /// <param name="keyComparer">The key comparer to use for the dictionary.</param>
  /// <param name="valueComparer">The value comparer to use for the dictionary.</param>
  /// <returns>An immutable dictionary that contains the items in the specified sequence.</returns>
  public static ImmutableDictionary<TKey,TValue> ToImmutableDictionary<TSource,TKey,TValue>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TValue> elementSelector, IEqualityComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);
}
