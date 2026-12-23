using System.Collections.Specialized;

/// <summary>Represents a collection of associated `System.String` keys and `System.String` values that can be accessed either with the key or with the index.</summary>
public class NameValueCollection : NameObjectCollectionBase {

  /// <summary>Gets all the keys in the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <returns>A `System.String` array that contains all the keys of the `System.Collections.Specialized.NameValueCollection`.</returns>
  public string[] AllKeys { get; }

  /// <summary>Gets the entry at the specified index of the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="index">The zero-based index of the entry to locate in the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the valid range of indexes for the collection.</exception>
  /// <returns>A `System.String` that contains the comma-separated list of values at the specified index of the collection.</returns>
  public string Item { get; }

  /// <summary>Gets or sets the entry with the specified key in the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="name">The `System.String` key of the entry to locate. The key can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only and the operation attempts to modify the collection.</exception>
  /// <returns>A `System.String` that contains the comma-separated list of values associated with the specified key, if found; otherwise, `null`.</returns>
  public string Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NameValueCollection` class that is empty, has the default initial capacity and uses the default case-insensitive hash code provider and the default case-insensitive comparer.</summary>
  public NameValueCollection();

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NameValueCollection` class that is empty, has the default initial capacity, and uses the specified `System.Collections.IEqualityComparer` object.</summary>
  /// <param name="equalityComparer">The `System.Collections.IEqualityComparer` object to use to determine whether two keys are equal and to generate hash codes for the keys in the collection.</param>
  public NameValueCollection(IEqualityComparer equalityComparer);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NameValueCollection` class that is empty, has the default initial capacity and uses the specified hash code provider and the specified comparer.</summary>
  /// <param name="hashProvider">The `System.Collections.IHashCodeProvider` that will supply the hash codes for all keys in the `System.Collections.Specialized.NameValueCollection`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` to use to determine whether two keys are equal.</param>
  public NameValueCollection(IHashCodeProvider hashProvider, IComparer comparer);

  /// <summary>Copies the entries from the specified `System.Collections.Specialized.NameValueCollection` to a new `System.Collections.Specialized.NameValueCollection` with the same initial capacity as the number of entries copied and using the same hash code provider and the same comparer as the source collection.</summary>
  /// <param name="col">The `System.Collections.Specialized.NameValueCollection` to copy to the new `System.Collections.Specialized.NameValueCollection` instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`col` is `null`.</exception>
  public NameValueCollection(NameValueCollection col);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NameValueCollection` class that is empty, has the specified initial capacity and uses the default case-insensitive hash code provider and the default case-insensitive comparer.</summary>
  /// <param name="capacity">The initial number of entries that the `System.Collections.Specialized.NameValueCollection` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public NameValueCollection(int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NameValueCollection` class that is empty, has the specified initial capacity, and uses the specified `System.Collections.IEqualityComparer` object.</summary>
  /// <param name="capacity">The initial number of entries that the `System.Collections.Specialized.NameValueCollection` object can contain.</param>
  /// <param name="equalityComparer">The `System.Collections.IEqualityComparer` object to use to determine whether two keys are equal and to generate hash codes for the keys in the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public NameValueCollection(int capacity, IEqualityComparer equalityComparer);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NameValueCollection` class that is empty, has the specified initial capacity and uses the specified hash code provider and the specified comparer.</summary>
  /// <param name="capacity">The initial number of entries that the `System.Collections.Specialized.NameValueCollection` can contain.</param>
  /// <param name="hashProvider">The `System.Collections.IHashCodeProvider` that will supply the hash codes for all keys in the `System.Collections.Specialized.NameValueCollection`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` to use to determine whether two keys are equal.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public NameValueCollection(int capacity, IHashCodeProvider hashProvider, IComparer comparer);

  /// <summary>Copies the entries from the specified `System.Collections.Specialized.NameValueCollection` to a new `System.Collections.Specialized.NameValueCollection` with the specified initial capacity or the same initial capacity as the number of entries copied, whichever is greater, and using the default case-insensitive hash code provider and the default case-insensitive comparer.</summary>
  /// <param name="capacity">The initial number of entries that the `System.Collections.Specialized.NameValueCollection` can contain.</param>
  /// <param name="col">The `System.Collections.Specialized.NameValueCollection` to copy to the new `System.Collections.Specialized.NameValueCollection` instance.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`col` is `null`.</exception>
  public NameValueCollection(int capacity, NameValueCollection col);

  /// <summary>Copies the entries in the specified `System.Collections.Specialized.NameValueCollection` to the current `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="c">The `System.Collections.Specialized.NameValueCollection` to copy to the current `System.Collections.Specialized.NameValueCollection`.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  /// <exception cref="T:System.ArgumentNullException">`c` is `null`.</exception>
  public void Add(NameValueCollection c);

  /// <summary>Adds an entry with the specified name and value to the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="name">The `System.String` key of the entry to add. The key can be `null`.</param>
  /// <param name="value">The `System.String` value of the entry to add. The value can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Add(string name, string value);

  /// <summary>Invalidates the cached arrays and removes all entries from the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Clear();

  /// <summary>Copies the entire `System.Collections.Specialized.NameValueCollection` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="dest">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Specialized.NameValueCollection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `dest` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`dest` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`dest` is multidimensional. -or- The number of elements in the source `System.Collections.Specialized.NameValueCollection` is greater than the available space from `index` to the end of the destination `dest`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.Specialized.NameValueCollection` cannot be cast automatically to the type of the destination `dest`.</exception>
  public void CopyTo(Array dest, int index);

  /// <summary>Gets the values at the specified index of the `System.Collections.Specialized.NameValueCollection` combined into one comma-separated list.</summary>
  /// <param name="index">The zero-based index of the entry that contains the values to get from the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the valid range of indexes for the collection.</exception>
  /// <returns>A `System.String` that contains a comma-separated list of the values at the specified index of the `System.Collections.Specialized.NameValueCollection`, if found; otherwise, `null`.</returns>
  public string Get(int index);

  /// <summary>Gets the values associated with the specified key from the `System.Collections.Specialized.NameValueCollection` combined into one comma-separated list.</summary>
  /// <param name="name">The `System.String` key of the entry that contains the values to get. The key can be `null`.</param>
  /// <returns>A `System.String` that contains a comma-separated list of the values associated with the specified key from the `System.Collections.Specialized.NameValueCollection`, if found; otherwise, `null`.</returns>
  public string Get(string name);

  /// <summary>Gets the key at the specified index of the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="index">The zero-based index of the key to get from the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the valid range of indexes for the collection.</exception>
  /// <returns>A `System.String` that contains the key at the specified index of the `System.Collections.Specialized.NameValueCollection`, if found; otherwise, `null`.</returns>
  public string GetKey(int index);

  /// <summary>Gets the values at the specified index of the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="index">The zero-based index of the entry that contains the values to get from the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the valid range of indexes for the collection.</exception>
  /// <returns>A `System.String` array that contains the values at the specified index of the `System.Collections.Specialized.NameValueCollection`, if found; otherwise, `null`.</returns>
  public string[] GetValues(int index);

  /// <summary>Gets the values associated with the specified key from the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="name">The `System.String` key of the entry that contains the values to get. The key can be `null`.</param>
  /// <returns>A `System.String` array that contains the values associated with the specified key from the `System.Collections.Specialized.NameValueCollection`, if found; otherwise, `null`.</returns>
  public string[] GetValues(string name);

  /// <summary>Gets a value indicating whether the `System.Collections.Specialized.NameValueCollection` contains keys that are not `null`.</summary>
  /// <returns>`true` if the `System.Collections.Specialized.NameValueCollection` contains keys that are not `null`; otherwise, `false`.</returns>
  public bool HasKeys();

  /// <summary>Removes the entries with the specified key from the `System.Collections.Specialized.NameObjectCollectionBase` instance.</summary>
  /// <param name="name">The `System.String` key of the entry to remove. The key can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Remove(string name);

  /// <summary>Sets the value of an entry in the `System.Collections.Specialized.NameValueCollection`.</summary>
  /// <param name="name">The `System.String` key of the entry to add the new value to. The key can be `null`.</param>
  /// <param name="value">The `System.Object` that represents the new value to add to the specified entry. The value can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The collection is read-only.</exception>
  public void Set(string name, string value);
}
