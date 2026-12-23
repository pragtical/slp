using System.Net.Http.Headers;

/// <summary>Represents a collection of header values.</summary>
public class HttpHeaderValueCollection<T> {

  /// <summary>Gets the number of headers in the `System.Net.Http.Headers.HttpHeaderValueCollection`.</summary>
  /// <returns>The number of headers in a collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Net.Http.Headers.HttpHeaderValueCollection` instance is read-only.</summary>
  /// <returns>`true` if the `System.Net.Http.Headers.HttpHeaderValueCollection` instance is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Adds an entry to the `System.Net.Http.Headers.HttpHeaderValueCollection`.</summary>
  /// <param name="item">The item to add to the header collection.</param>
  public void Add(T item);

  /// <summary>Removes all entries from the `System.Net.Http.Headers.HttpHeaderValueCollection`.</summary>
  public void Clear();

  /// <summary>Determines if the `System.Net.Http.Headers.HttpHeaderValueCollection` contains an item.</summary>
  /// <param name="item">The item to find to the header collection.</param>
  /// <returns>`true` if the entry is contained in the `System.Net.Http.Headers.HttpHeaderValueCollection` instance; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the entire `System.Net.Http.Headers.HttpHeaderValueCollection` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Net.Http.Headers.HttpHeaderValueCollection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Returns an enumerator that iterates through the `System.Net.Http.Headers.HttpHeaderValueCollection`.</summary>
  /// <returns>An enumerator for the `System.Net.Http.Headers.HttpHeaderValueCollection` instance.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Parses and adds an entry to the `System.Net.Http.Headers.HttpHeaderValueCollection`.</summary>
  /// <param name="input">The entry to add.</param>
  public void ParseAdd(string input);

  /// <summary>Removes the specified item from the `System.Net.Http.Headers.HttpHeaderValueCollection`.</summary>
  /// <param name="item">The item to remove.</param>
  /// <returns>`true` if the `item` was removed from the `System.Net.Http.Headers.HttpHeaderValueCollection` instance; otherwise, `false`.</returns>
  public bool Remove(T item);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.HttpHeaderValueCollection` object. object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether the input could be parsed and added to the `System.Net.Http.Headers.HttpHeaderValueCollection`.</summary>
  /// <param name="input">The entry to validate.</param>
  /// <returns>`true` if the `input` could be parsed and added to the `System.Net.Http.Headers.HttpHeaderValueCollection` instance; otherwise, `false`.</returns>
  public bool TryParseAdd(string input);
}
