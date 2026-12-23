using System.Collections.Generic;

/// <summary>Provides extension methods for generic collections.</summary>
public class CollectionExtensions {

  /// <summary>Adds the elements of the specified span to the end of the `System.Collections.Generic.List`.</summary>
  /// <param name="list">The list to which the elements should be added.</param>
  /// <param name="source">The span whose elements should be added to the end of the `System.Collections.Generic.List`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `list` is `null`.</exception>
  public static void AddRange<T>(List<T> list, ReadOnlySpan<T> source);

  /// <summary>Copies the entire `System.Collections.Generic.List` to a span.</summary>
  /// <param name="list">The list from which the elements are copied.</param>
  /// <param name="destination">The span that is the destination of the elements copied from `list`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `list` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.List` is greater than the number of elements that the destination span can contain.</exception>
  public static void CopyTo<T>(List<T> list, Span<T> destination);

  /// <summary>Tries to get the value associated with the specified `key` in the `dictionary`.</summary>
  /// <param name="dictionary">A dictionary with keys of type `TKey` and values of type `TValue`.</param>
  /// <param name="key">The key of the value to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <returns>A `TValue` instance. When the method is successful, the returned object is the value associated with the specified `key`. When the method fails, it returns the `default` value for `TValue`.</returns>
  public static TValue GetValueOrDefault<TKey,TValue>(IReadOnlyDictionary<TKey,TValue> dictionary, TKey key);

  /// <summary>Tries to get the value associated with the specified `key` in the `dictionary`.</summary>
  /// <param name="dictionary">A dictionary with keys of type `TKey` and values of type `TValue`.</param>
  /// <param name="key">The key of the value to get.</param>
  /// <param name="defaultValue">The default value to return when the `dictionary` cannot find a value associated with the specified `key`.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <returns>A `TValue` instance. When the method is successful, the returned object is the value associated with the specified `key`. When the method fails, it returns `defaultValue`.</returns>
  public static TValue GetValueOrDefault<TKey,TValue>(IReadOnlyDictionary<TKey,TValue> dictionary, TKey key, TValue defaultValue);

  /// <summary>Inserts the elements of a span into the `System.Collections.Generic.List` at the specified index.</summary>
  /// <param name="list">The list into which the elements should be inserted.</param>
  /// <param name="index">The zero-based index at which the new elements should be inserted.</param>
  /// <param name="source">The span whose elements should be added to the `System.Collections.Generic.List`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `list` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than `list`'s `System.Collections.Generic.List.Count`.</exception>
  public static void InsertRange<T>(List<T> list, int index, ReadOnlySpan<T> source);

  /// <summary>Tries to remove the value with the specified `key` from the `dictionary`.</summary>
  /// <param name="dictionary">A dictionary with keys of type `TKey` and values of type `TValue`.</param>
  /// <param name="key">The key of the value to remove.</param>
  /// <param name="value">When this method returns `true`, the removed value; when this method returns `false`, the `default` value for `TValue`.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <returns>`true` when a value is found in the `dictionary` with the specified `key`; `false` when the `dictionary` cannot find a value associated with the specified `key`.</returns>
  public static bool Remove<TKey,TValue>(IDictionary<TKey,TValue> dictionary, TKey key, out TValue value);

  /// <summary>Tries to add the specified `key` and `value` to the `dictionary`.</summary>
  /// <param name="dictionary">A dictionary with keys of type `TKey` and values of type `TValue`.</param>
  /// <param name="key">The key of the value to add.</param>
  /// <param name="value">The value to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <returns>`true` when the `key` and `value` are successfully added to the `dictionary`; `false` when the `dictionary` already contains the specified `key`, in which case nothing gets added.</returns>
  public static bool TryAdd<TKey,TValue>(IDictionary<TKey,TValue> dictionary, TKey key, TValue value);

  /// <summary>Returns a read-only `System.Collections.ObjectModel.ReadOnlyCollection` wrapper for the specified list.</summary>
  /// <param name="list">The list to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>An object that acts as a read-only wrapper around the current `System.Collections.Generic.IList`.</returns>
  public static ReadOnlyCollection<T> AsReadOnly<T>(IList<T> list);

  /// <summary>Returns a read-only `System.Collections.ObjectModel.ReadOnlySet` wrapper for the specified set.</summary>
  /// <param name="set">The set to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`set` is `null`.</exception>
  /// <returns>An object that acts as a read-only wrapper around the current `System.Collections.Generic.ISet`.</returns>
  public static ReadOnlySet<T> AsReadOnly<T>(ISet<T> set);

  /// <summary>Returns a read-only `System.Collections.ObjectModel.ReadOnlyDictionary` wrapper for the current dictionary.</summary>
  /// <param name="dictionary">The dictionary to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <returns>An object that acts as a read-only wrapper around the current `System.Collections.Generic.IDictionary`.</returns>
  public static ReadOnlyDictionary<TKey,TValue> AsReadOnly<TKey,TValue>(IDictionary<TKey,TValue> dictionary);
}
