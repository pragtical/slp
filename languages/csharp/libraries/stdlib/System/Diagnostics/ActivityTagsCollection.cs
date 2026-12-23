using System.Diagnostics;

/// <summary>ActivityTagsCollection is a collection class used to store tracing tags. This collection will be used with classes like `System.Diagnostics.ActivityEvent` and `System.Diagnostics.ActivityLink`. This collection behaves as follows: - The collection items will be ordered according to how they are added. - Don't allow duplication of items with the same key. - When using the indexer to store an item in the collection: - If the item has a key that previously existed in the collection and the value is `null`, the collection item matching the key will be removed from the collection. - If the item has a key that previously existed in the collection and the value is not `null`, the new item value will replace the old value stored in the collection. - Otherwise, the item will be added to the collection. - Add method will add a new item to the collection if an item doesn't already exist with the same key. Otherwise, it will throw an exception.</summary>
public class ActivityTagsCollection {

  /// <summary>Gets or sets a specified collection item. When setting a value to this indexer property, the following behavior is observed: - If the key previously existed in the collection and the value is `null`, the collection item matching the key will get removed from the collection. - If the key previously existed in the collection and the value is not `null`, the value will replace the old value stored in the collection. - Otherwise, a new item will get added to the collection.</summary>
  /// <param name="key">The key of the value to get or set.</param>
  /// <returns>The object mapped to the key.</returns>
  public object Item { get; set; }

  /// <summary>Get the list of the keys of all stored tags.</summary>
  /// <returns>An `System.Collections.Generic.ICollection` containing the keys of the object that implements `System.Collections.Generic.IDictionary`.</returns>
  public ICollection<string> Keys { get; }

  /// <summary>Get the list of the values of all stored tags.</summary>
  /// <returns>An `System.Collections.Generic.ICollection` containing the values in the object that implements `System.Collections.Generic.IDictionary`.</returns>
  public ICollection<object> Values { get; }

  /// <summary>Gets the number of elements contained in the collection.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the collection is read-only. This always returns `false`.</summary>
  /// <returns>Always returns `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Create a new instance of the collection.</summary>
  public ActivityTagsCollection();

  /// <summary>Create a new instance of the collection and store the input list items in the collection.</summary>
  /// <param name="list">Initial list to store in the collection.</param>
  public ActivityTagsCollection(IEnumerable<KeyValuePair<string,object>> list);

  /// <summary>Adds a tag with the provided key and value to the collection. This collection doesn't allow adding two tags with the same key.</summary>
  /// <param name="key">The tag key.</param>
  /// <param name="value">The tag value.</param>
  public void Add(string key, object value);

  /// <summary>Adds an item to the collection.</summary>
  /// <param name="item">Key and value pair of the tag to add to the collection.</param>
  /// <exception cref="T:System.InvalidOperationException">`item` already exists in the list.</exception>
  /// <exception cref="T:System.ArgumentNullException">`item` is `null`.</exception>
  public void Add(KeyValuePair<string,object> item);

  /// <summary>Removes all items from the collection.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Generic.ICollection` contains a specific value.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.ICollection`.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.Generic.ICollection`; otherwise, `false`.</returns>
  public bool Contains(KeyValuePair<string,object> item);

  /// <summary>Determines whether the collection contains an element with the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Generic.IDictionary`.</param>
  /// <returns>`true` if the collection contains tag with that key. `false` otherwise.</returns>
  public bool ContainsKey(string key);

  /// <summary>Copies the elements of the collection to an array, starting at a particular array index.</summary>
  /// <param name="array">The array that is the destination of the elements copied from collection.</param>
  /// <param name="arrayIndex">The zero-based index in array at which copying begins.</param>
  public void CopyTo(KeyValuePair<string,object>[] array, int arrayIndex);

  /// <summary>Removes the tag with the specified key from the collection.</summary>
  /// <param name="key">The tag key.</param>
  /// <returns>`true` if the item existed and removed. `false` otherwise.</returns>
  public bool Remove(string key);

  /// <summary>Removes the first occurrence of a specific item from the collection.</summary>
  /// <param name="item">The tag key value pair to remove.</param>
  /// <returns>`true` if item was successfully removed from the collection; otherwise, `false`. This method also returns `false` if item is not found in the original collection.</returns>
  public bool Remove(KeyValuePair<string,object> item);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The tag key.</param>
  /// <param name="value">The tag value.</param>
  /// <returns>When this method returns, the value associated with the specified key, if the key is found; otherwise, the default value for the type of the value parameter. This parameter is passed uninitialized.</returns>
  public bool TryGetValue(string key, out object value);

  /// <summary>Returns an enumerator that iterates through the collection.</summary>
  /// <returns>An enumerator for the `ActivityTagsCollection`.</returns>
  public Enumerator GetEnumerator();

  /// <summary>Enumerates the elements of an `ActivityTagsCollection`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public KeyValuePair<string,object> Current { get; }

    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
