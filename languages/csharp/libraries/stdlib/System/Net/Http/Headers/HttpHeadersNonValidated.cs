using System.Net.Http.Headers;

/// <summary>Provides a view on top of a `System.Net.Http.Headers.HttpHeaders` collection that avoids forcing validation or parsing on its contents.</summary>
public struct HttpHeadersNonValidated {

  /// <summary>Gets the number of headers stored in the collection.</summary>
  /// <returns>The number of elements in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets the values for the specified header name.</summary>
  /// <param name="headerName">The name of the header.</param>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The header was not contained in the collection.</exception>
  /// <returns>The values for the specified header.</returns>
  public HeaderStringValues Item { get; }

  /// <summary>Gets whether the collection contains the specified header.</summary>
  /// <param name="headerName">The name of the header.</param>
  /// <returns>`true` if the collection contains the header; otherwise, `false`.</returns>
  public bool Contains(string headerName);

  /// <summary>Gets an enumerator that iterates through the `System.Net.Http.Headers.HttpHeadersNonValidated`.</summary>
  /// <returns>An enumerator that iterates through the `System.Net.Http.Headers.HttpHeadersNonValidated`.</returns>
  public Enumerator GetEnumerator();

  /// <summary>Attempts to retrieve the values associated with the specified header name.</summary>
  /// <param name="headerName">The name of the header.</param>
  /// <param name="values">The retrieved header values.</param>
  /// <returns>`true` if the collection contains the specified header; otherwise, `false`.</returns>
  public bool TryGetValues(string headerName, out HeaderStringValues values);

  /// <summary>Enumerates the elements of a `System.Net.Http.Headers.HttpHeadersNonValidated`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public KeyValuePair<string,HeaderStringValues> Current { get; }

    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
