using System.Collections.Frozen;

/// <summary>Provides an immutable, read-only dictionary optimized for fast lookup and enumeration.</summary>
public class FrozenDictionary<TKey,TValue> {

  /// <summary>Gets the comparer used by this dictionary.</summary>
  public IEqualityComparer<TKey> Comparer { get; }

  /// <summary>Gets the number of key/value pairs contained in the dictionary.</summary>
  public int Count { get; }

  /// <summary>Gets an empty `System.Collections.Frozen.FrozenDictionary`.</summary>
  public static FrozenDictionary<TKey,TValue> Empty { get; }

  /// <summary>Gets a reference to the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get.</param>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">`key` does not exist in the collection.</exception>
  /// <returns>A reference to the value associated with the specified key.</returns>
  public TValue Item { get; }

  /// <summary>Gets a collection containing the keys in the dictionary.</summary>
  public ImmutableArray<TKey> Keys { get; }

  /// <summary>Gets a collection containing the values in the dictionary.</summary>
  public ImmutableArray<TValue> Values { get; }

  /// <summary>Determines whether the dictionary contains the specified key.</summary>
  /// <param name="key">The key to locate in the dictionary.</param>
  /// <returns>`true` if the dictionary contains an element with the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Copies the elements of the dictionary to an array of type `System.Collections.Generic.KeyValuePair`, starting at the specified `destinationIndex`.</summary>
  /// <param name="destination">The array that is the destination of the elements copied from the dictionary.</param>
  /// <param name="destinationIndex">The zero-based index in `destination` at which copying begins.</param>
  public void CopyTo(KeyValuePair<TKey,TValue>[] destination, int destinationIndex);

  /// <summary>Copies the elements of the dictionary to a span of type `System.Collections.Generic.KeyValuePair`.</summary>
  /// <param name="destination">The span that is the destination of the elements copied from the dictionary.</param>
  public void CopyTo(Span<KeyValuePair<TKey,TValue>> destination);

  /// <summary>Returns an enumerator that iterates through the dictionary.</summary>
  /// <returns>An enumerator that iterates through the dictionary.</returns>
  public Enumerator<TKey,TValue> GetEnumerator();

  /// <summary>Gets either a reference to a `TValue` in the dictionary or a `null` reference if the key does not exist in the dictionary.</summary>
  /// <param name="key">The key used for lookup.</param>
  /// <returns>A reference to a `TValue` in the dictionary or a `null` reference if the key does not exist in the dictionary.</returns>
  public TValue GetValueRefOrNullRef(TKey key);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get.</param>
  /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of `value`.</param>
  /// <returns>`true` if the dictionary contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Gets an instance of a type that may be used to perform operations on a `System.Collections.Frozen.FrozenDictionary` using a `TAlternateKey` as a key instead of a `TKey`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance's comparer is not compatible with `TAlternateKey`.</exception>
  /// <returns>The created lookup instance.</returns>
  public AlternateLookup<TKey,TValue,TAlternateKey> GetAlternateLookup<TAlternateKey>();

  /// <summary>Call `TryGetAlternateLookup(lookup)` to obtain a `bool` value.</summary>
  public bool TryGetAlternateLookup<TAlternateKey>(out AlternateLookup<TKey,TValue,TAlternateKey> lookup);

  /// <summary>Enumerates the elements of a `System.Collections.Frozen.FrozenDictionary`.</summary>
  public struct Enumerator<TKey,TValue> {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public KeyValuePair<TKey,TValue> Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }

  /// <summary>Provides a type that may be used to perform operations on a `System.Collections.Frozen.FrozenDictionary` using a `TAlternateKey` as a key instead of a `TKey`.</summary>
  public struct AlternateLookup<TKey,TValue,TAlternateKey> {

    /// <summary>Gets the `System.Collections.Frozen.FrozenDictionary` against which this instance performs operations.</summary>
    public FrozenDictionary<TKey,TValue> Dictionary { get; }

    /// <summary>Gets or sets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get or set.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The alternate key does not exist in the collection.</exception>
    /// <returns>The value associated with the specified alternate key. If the specified alternate key is not found, a get operation throws a `System.Collections.Generic.KeyNotFoundException`, and a set operation creates a new element with the specified key.</returns>
    public TValue Item { get; }

    /// <summary>Determines whether the `System.Collections.Frozen.FrozenDictionary` contains the specified alternate key.</summary>
    /// <param name="key">The alternate key to check.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the key is in the dictionary; otherwise, `false`.</returns>
    public bool ContainsKey(TAlternateKey key);

    /// <summary>Gets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get.</param>
    /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of the value parameter.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if an entry was found; otherwise, `false`.</returns>
    public bool TryGetValue(TAlternateKey key, out TValue value);
  }
}
