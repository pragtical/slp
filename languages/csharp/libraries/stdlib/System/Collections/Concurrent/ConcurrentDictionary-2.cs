using System.Collections.Concurrent;

/// <summary>Represents a thread-safe collection of key/value pairs that can be accessed by multiple threads concurrently.</summary>
public class ConcurrentDictionary<TKey,TValue> {

  /// <summary>Gets the `System.Collections.Generic.IEqualityComparer` that is used to determine equality of keys for the dictionary.</summary>
  /// <returns>The `System.Collections.Generic.IEqualityComparer` generic interface implementation that is used to determine equality of keys for the current `System.Collections.Concurrent.ConcurrentDictionary` and to provide hash values for the keys.</returns>
  public IEqualityComparer<TKey> Comparer { get; }

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Concurrent.ConcurrentDictionary`.</summary>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Concurrent.ConcurrentDictionary`.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the `System.Collections.Concurrent.ConcurrentDictionary` is empty.</summary>
  /// <returns>`true` if the `System.Collections.Concurrent.ConcurrentDictionary` is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` does not exist in the collection.</exception>
  /// <returns>The value of the key/value pair at the specified index.</returns>
  public TValue Item { get; set; }

  /// <summary>Gets a collection containing the keys in the `System.Collections.Generic.Dictionary`.</summary>
  /// <returns>A collection of keys in the `System.Collections.Generic.Dictionary`.</returns>
  public ICollection<TKey> Keys { get; }

  /// <summary>Gets a collection that contains the values in the `System.Collections.Generic.Dictionary`.</summary>
  /// <returns>A collection that contains the values in the `System.Collections.Generic.Dictionary`.</returns>
  public ICollection<TValue> Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentDictionary` class that is empty, has the default concurrency level, has the default initial capacity, and uses the default comparer for the key type.</summary>
  public ConcurrentDictionary();

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentDictionary` class that contains elements copied from the specified `System.Collections.Generic.IEnumerable`, has the default concurrency level, has the default initial capacity, and uses the default comparer for the key type.</summary>
  /// <param name="collection">The `System.Collections.Generic.IEnumerable` whose elements are copied to the new `System.Collections.Concurrent.ConcurrentDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` or any of its keys is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`collection` contains one or more duplicate keys.</exception>
  public ConcurrentDictionary(IEnumerable<KeyValuePair<TKey,TValue>> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentDictionary` class that contains elements copied from the specified `System.Collections.IEnumerable` has the default concurrency level, has the default initial capacity, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="collection">The `System.Collections.Generic.IEnumerable` whose elements are copied to the new `System.Collections.Concurrent.ConcurrentDictionary`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` or `comparer` is `null`.</exception>
  public ConcurrentDictionary(IEnumerable<KeyValuePair<TKey,TValue>> collection, IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentDictionary` class that is empty, has the default concurrency level and capacity, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="comparer">The equality comparison implementation to use when comparing keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparer` is `null`.</exception>
  public ConcurrentDictionary(IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentDictionary` class that contains elements copied from the specified `System.Collections.IEnumerable`, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="concurrencyLevel">The estimated number of threads that will update the `System.Collections.Concurrent.ConcurrentDictionary` concurrently, or in .NET 8+ only, -1 to indicate the default concurrency level.</param>
  /// <param name="collection">The `System.Collections.Generic.IEnumerable` whose elements are copied to the new `System.Collections.Concurrent.ConcurrentDictionary`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` or `comparer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`concurrencyLevel` is less than 1.</exception>
  /// <exception cref="T:System.ArgumentException">`collection` contains one or more duplicate keys.</exception>
  public ConcurrentDictionary(int concurrencyLevel, IEnumerable<KeyValuePair<TKey,TValue>> collection, IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentDictionary` class that is empty, has the specified concurrency level and capacity, and uses the default comparer for the key type.</summary>
  /// <param name="concurrencyLevel">The estimated number of threads that will update the `System.Collections.Concurrent.ConcurrentDictionary` concurrently, or in .NET 8+ only, -1 to indicate the default concurrency level.</param>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Concurrent.ConcurrentDictionary` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`concurrencyLevel` is less than 1. -or- `capacity` is less than 0.</exception>
  public ConcurrentDictionary(int concurrencyLevel, int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentDictionary` class that is empty, has the specified concurrency level, has the specified initial capacity, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="concurrencyLevel">The estimated number of threads that will update the `System.Collections.Concurrent.ConcurrentDictionary` concurrently, or in .NET 8+ only, -1 to indicate the default concurrency level.</param>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Concurrent.ConcurrentDictionary` can contain.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`concurrencyLevel` or `capacity` is less than 1.</exception>
  public ConcurrentDictionary(int concurrencyLevel, int capacity, IEqualityComparer<TKey> comparer);

  /// <summary>Uses the specified functions to add a key/value pair to the `System.Collections.Concurrent.ConcurrentDictionary` if the key does not already exist, or to update a key/value pair in the `System.Collections.Concurrent.ConcurrentDictionary` if the key already exists.</summary>
  /// <param name="key">The key to be added or whose value should be updated.</param>
  /// <param name="addValueFactory">The function used to generate a value for an absent key.</param>
  /// <param name="updateValueFactory">The function used to generate a new value for an existing key based on the key's existing value.</param>
  /// <exception cref="T:System.ArgumentNullException">`key`, `addValueFactory`, or `updateValueFactory` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>The new value for the key. This will be either be the result of `addValueFactory` (if the key was absent) or the result of `updateValueFactory` (if the key was present).</returns>
  public TValue AddOrUpdate(TKey key, Func<TKey,TValue> addValueFactory, Func<TKey,TValue,TValue> updateValueFactory);

  /// <summary>Adds a key/value pair to the `System.Collections.Concurrent.ConcurrentDictionary` if the key does not already exist, or updates a key/value pair in the `System.Collections.Concurrent.ConcurrentDictionary` by using the specified function if the key already exists.</summary>
  /// <param name="key">The key to be added or whose value should be updated.</param>
  /// <param name="addValue">The value to be added for an absent key.</param>
  /// <param name="updateValueFactory">The function used to generate a new value for an existing key based on the key's existing value.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `updateValueFactory` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>The new value for the key. This will be either be `addValue` (if the key was absent) or the result of `updateValueFactory` (if the key was present).</returns>
  public TValue AddOrUpdate(TKey key, TValue addValue, Func<TKey,TValue,TValue> updateValueFactory);

  /// <summary>Uses the specified functions and argument to add a key/value pair to the `System.Collections.Concurrent.ConcurrentDictionary` if the key does not already exist, or to update a key/value pair in the `System.Collections.Concurrent.ConcurrentDictionary` if the key already exists.</summary>
  /// <param name="key">The key to be added or whose value should be updated.</param>
  /// <param name="addValueFactory">The function used to generate a value for an absent key.</param>
  /// <param name="updateValueFactory">The function used to generate a new value for an existing key based on the key's existing value.</param>
  /// <param name="factoryArgument">An argument to pass into `addValueFactory` and `updateValueFactory`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key`, `addValueFactory`, or `updateValueFactory` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>The new value for the key. This will be either be the result of `addValueFactory` (if the key was absent) or the result of `updateValueFactory` (if the key was present).</returns>
  public TValue AddOrUpdate<TArg>(TKey key, Func<TKey,TArg,TValue> addValueFactory, Func<TKey,TValue,TArg,TValue> updateValueFactory, TArg factoryArgument);

  /// <summary>Removes all keys and values from the `System.Collections.Concurrent.ConcurrentDictionary`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Concurrent.ConcurrentDictionary` contains the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Concurrent.ConcurrentDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Concurrent.ConcurrentDictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Gets an instance of a type that may be used to perform operations on a `System.Collections.Concurrent.ConcurrentDictionary` using a `TAlternateKey` as a key instead of a `TKey`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance's comparer is not compatible with `TAlternateKey`.</exception>
  /// <returns>The created lookup instance.</returns>
  public AlternateLookup<TKey,TValue,TAlternateKey> GetAlternateLookup<TAlternateKey>();

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Concurrent.ConcurrentDictionary`.</summary>
  /// <returns>An enumerator for the `System.Collections.Concurrent.ConcurrentDictionary`.</returns>
  public IEnumerator<KeyValuePair<TKey,TValue>> GetEnumerator();

  /// <summary>Adds a key/value pair to the `System.Collections.Concurrent.ConcurrentDictionary` by using the specified function if the key does not already exist. Returns the new value, or the existing value if the key exists.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="valueFactory">The function used to generate a value for the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `valueFactory` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>The value for the key. This will be either the existing value for the key if the key is already in the dictionary, or the new value if the key was not in the dictionary.</returns>
  public TValue GetOrAdd(TKey key, Func<TKey,TValue> valueFactory);

  /// <summary>Adds a key/value pair to the `System.Collections.Concurrent.ConcurrentDictionary` if the key does not already exist. Returns the new value, or the existing value if the key exists.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value to be added, if the key does not already exist.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>The value for the key. This will be either the existing value for the key if the key is already in the dictionary, or the new value if the key was not in the dictionary.</returns>
  public TValue GetOrAdd(TKey key, TValue value);

  /// <summary>Adds a key/value pair to the `System.Collections.Concurrent.ConcurrentDictionary` by using the specified function and an argument if the key does not already exist, or returns the existing value if the key exists.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="valueFactory">The function used to generate a value for the key.</param>
  /// <param name="factoryArgument">An argument value to pass into `valueFactory`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is a `null` reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>The value for the key. This will be either the existing value for the key if the key is already in the dictionary, or the new value if the key was not in the dictionary.</returns>
  public TValue GetOrAdd<TArg>(TKey key, Func<TKey,TArg,TValue> valueFactory, TArg factoryArgument);

  /// <summary>Copies the key and value pairs stored in the `System.Collections.Concurrent.ConcurrentDictionary` to a new array.</summary>
  /// <returns>A new array containing a snapshot of key and value pairs copied from the `System.Collections.Concurrent.ConcurrentDictionary`.</returns>
  public KeyValuePair<TKey,TValue>[] ToArray();

  /// <summary>Attempts to add the specified key and value to the `System.Collections.Concurrent.ConcurrentDictionary`.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The dictionary contains too many elements.</exception>
  /// <returns>`true` if the key/value pair was added to the `System.Collections.Concurrent.ConcurrentDictionary` successfully; `false` if the key already exists.</returns>
  public bool TryAdd(TKey key, TValue value);

  /// <summary>Call `TryGetAlternateLookup(lookup)` to obtain a `bool` value.</summary>
  public bool TryGetAlternateLookup<TAlternateKey>(out AlternateLookup<TKey,TValue,TAlternateKey> lookup);

  /// <summary>Attempts to get the value associated with the specified key from the `System.Collections.Concurrent.ConcurrentDictionary`.</summary>
  /// <param name="key">The key of the value to get.</param>
  /// <param name="value">When this method returns, contains the object from the `System.Collections.Concurrent.ConcurrentDictionary` that has the specified key, or the default value of the type if the operation failed.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the key was found in the `System.Collections.Concurrent.ConcurrentDictionary`; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Removes a key and value from the dictionary.</summary>
  /// <param name="item">The `System.Collections.Generic.KeyValuePair` representing the key and value to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `System.Collections.Generic.KeyValuePair.Key` property of `item` is `null`.</exception>
  /// <returns>`true` if the key and value represented by `item` are successfully found and removed; otherwise, `false`.</returns>
  public bool TryRemove(KeyValuePair<TKey,TValue> item);

  /// <summary>Attempts to remove and return the value that has the specified key from the `System.Collections.Concurrent.ConcurrentDictionary`.</summary>
  /// <param name="key">The key of the element to remove and return.</param>
  /// <param name="value">When this method returns, contains the object removed from the `System.Collections.Concurrent.ConcurrentDictionary`, or the default value of the `TValue` type if `key` does not exist.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the object was removed successfully; otherwise, `false`.</returns>
  public bool TryRemove(TKey key, out TValue value);

  /// <summary>Updates the value associated with `key` to `newValue` if the existing value with `key` is equal to `comparisonValue`.</summary>
  /// <param name="key">The key of the value that is compared with `comparisonValue` and possibly replaced.</param>
  /// <param name="newValue">The value that replaces the value of the element that has the specified `key` if the comparison results in equality.</param>
  /// <param name="comparisonValue">The value that is compared with the value of the element that has the specified `key`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the value with `key` was equal to `comparisonValue` and was replaced with `newValue`; otherwise, `false`.</returns>
  public bool TryUpdate(TKey key, TValue newValue, TValue comparisonValue);

  /// <summary>Provides a type that may be used to perform operations on a `System.Collections.Concurrent.ConcurrentDictionary` using a `TAlternateKey` as a key instead of a `TKey`.</summary>
  public struct AlternateLookup<TKey,TValue,TAlternateKey> {

    /// <summary>Gets the `System.Collections.Concurrent.ConcurrentDictionary` against which this instance performs operations.</summary>
    public ConcurrentDictionary<TKey,TValue> Dictionary { get; }

    /// <summary>Gets or sets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get or set.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and alternate key does not exist in the collection.</exception>
    /// <returns>The value associated with the specified alternate key. If the specified alternate key is not found, a get operation throws a `System.Collections.Generic.KeyNotFoundException`, and a set operation creates a new element with the specified key.</returns>
    public TValue Item { get; set; }

    /// <summary>Determines whether the `System.Collections.Concurrent.ConcurrentDictionary` contains the specified alternate key.</summary>
    /// <param name="key">The alternate key to check.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the key is in the dictionary; otherwise, `false`.</returns>
    public bool ContainsKey(TAlternateKey key);

    /// <summary>Attempts to add the specified key and value to the dictionary.</summary>
    /// <param name="key">The alternate key of the element to add.</param>
    /// <param name="value">The value of the element to add.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the key/value pair was added to the dictionary successfully; otherwise, `false`.</returns>
    public bool TryAdd(TAlternateKey key, TValue value);

    /// <summary>Gets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get.</param>
    /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of the value parameter.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if an entry was found; otherwise, `false`.</returns>
    public bool TryGetValue(TAlternateKey key, out TValue value);

    /// <summary>Gets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get.</param>
    /// <param name="actualKey">When this method returns, contains the actual key associated with the alternate key, if the key is found; otherwise, the default value for the type of the key parameter.</param>
    /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of the value parameter.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if an entry was found; otherwise, `false`.</returns>
    public bool TryGetValue(TAlternateKey key, out TKey actualKey, out TValue value);

    /// <summary>Removes the value with the specified alternate key from the `System.Collections.Generic.Dictionary`, and copies the element to the value parameter.</summary>
    /// <param name="key">The alternate key of the element to remove.</param>
    /// <param name="value">The removed element.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the element is successfully found and removed; otherwise, `false`.</returns>
    public bool TryRemove(TAlternateKey key, out TValue value);

    /// <summary>Removes the value with the specified alternate key from the `System.Collections.Generic.Dictionary`, and copies the associated key and element to the value parameter.</summary>
    /// <param name="key">The alternate key of the element to remove.</param>
    /// <param name="actualKey">The removed key.</param>
    /// <param name="value">The removed element.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the element is successfully found and removed; otherwise, `false`.</returns>
    public bool TryRemove(TAlternateKey key, out TKey actualKey, out TValue value);
  }
}
