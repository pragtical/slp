using System.Diagnostics;

/// <summary>Represents a list of tags that can be accessed by index. Provides methods to search, sort, and manipulate lists.</summary>
public struct TagList {

  /// <summary>Gets the number of tags contained in the `System.Diagnostics.TagList`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Diagnostics.TagList` is read-only. This property will always return `false`.</summary>
  /// <returns>Always returns `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the tags at the specified index.</summary>
  /// <param name="index">The item index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Diagnostics.TagList`.</exception>
  /// <returns>The element at the specified index.</returns>
  public KeyValuePair<string,object> Item { get; set; }

  /// <summary>Initializes a new instance of `System.Diagnostics.TagList` using the specified `tagList`.</summary>
  /// <param name="tagList">A span of tags to initialize the list with.</param>
  public TagList(ReadOnlySpan<KeyValuePair<string,object>> tagList);

  /// <summary>Adds a tag with the specified `key` and `value` to the list.</summary>
  /// <param name="key">The tag key.</param>
  /// <param name="value">The tag value.</param>
  public void Add(string key, object value);

  /// <summary>Adds a tag to the list.</summary>
  /// <param name="tag">The key-value pair of the tag to add to the list.</param>
  public void Add(KeyValuePair<string,object> tag);

  /// <summary>Copies the contents of this `System.Diagnostics.TagList` into a destination `tags` span.</summary>
  /// <param name="tags">The destination `System.Span` object.</param>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Diagnostics.TagList` is greater than the number of elements that the destination span.</exception>
  public void CopyTo(Span<KeyValuePair<string,object>> tags);

  /// <summary>Inserts an element into the `System.Diagnostics.TagList` at the specified index.</summary>
  /// <param name="index">The zero-based index at which the item should be inserted.</param>
  /// <param name="item">The tag to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or `index` is greater than `System.Diagnostics.TagList.Count`.</exception>
  public void Insert(int index, KeyValuePair<string,object> item);

  /// <summary>Removes the element at the specified index of the `System.Diagnostics.TagList`.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` index is less than 0 or `index` is greater than `System.Diagnostics.TagList.Count`.</exception>
  public void RemoveAt(int index);

  /// <summary>Removes all elements from the `System.Diagnostics.TagList`.</summary>
  public void Clear();

  /// <summary>Determines whether a tag is in the `System.Diagnostics.TagList`.</summary>
  /// <param name="item">The tag to locate in the `System.Diagnostics.TagList`.</param>
  /// <returns>`true` if item is found in the `System.Diagnostics.TagList`; otherwise, `false`.</returns>
  public bool Contains(KeyValuePair<string,object> item);

  /// <summary>Copies the entire `System.Diagnostics.TagList` to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional Array that is the destination of the elements copied from `System.Diagnostics.TagList`. The Array must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0 or greater than or equal to the `array` length.</exception>
  public void CopyTo(KeyValuePair<string,object>[] array, int arrayIndex);

  /// <summary>Removes the first occurrence of a specific object from the `System.Diagnostics.TagList`.</summary>
  /// <param name="item">The tag to remove from the `System.Diagnostics.TagList`.</param>
  /// <returns>`true` if `item` is successfully removed; otherwise, `false`. This method also returns `false` if `item` was not found in the `System.Diagnostics.TagList`.</returns>
  public bool Remove(KeyValuePair<string,object> item);

  /// <summary>Returns an enumerator that iterates through the `System.Diagnostics.TagList`.</summary>
  /// <returns>An enumerator that iterates through the `System.Diagnostics.TagList`.</returns>
  public IEnumerator<KeyValuePair<string,object>> GetEnumerator();

  /// <summary>Searches for the specified tag and returns the zero-based index of the first occurrence within the entire `System.Diagnostics.TagList`.</summary>
  /// <param name="item">The tag to locate in the `System.Diagnostics.TagList`.</param>
  /// <returns>The zero-based index of the first ocurrence of `item` in the tag list.</returns>
  public int IndexOf(KeyValuePair<string,object> item);

  /// <summary>An enumerator for traversing a tag list collection.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public KeyValuePair<string,object> Current { get; }

    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
    public void Reset();
  }
}
