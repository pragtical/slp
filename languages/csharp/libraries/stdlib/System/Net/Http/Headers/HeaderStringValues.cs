using System.Net.Http.Headers;

/// <summary>Provides a collection of header string values.</summary>
public struct HeaderStringValues {

  /// <summary>Gets the number of header values in the collection.</summary>
  /// <returns>The number of elements in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets an enumerator for all of the strings in the collection.</summary>
  /// <returns>An enumerator for all the strings in the collection.</returns>
  public Enumerator GetEnumerator();

  /// <summary>Gets a string containing all the headers in the collection.</summary>
  /// <returns>The string representation of all the headers in the collection.</returns>
  public string ToString();

  /// <summary>Enumerates the elements of a `System.Net.Http.Headers.HeaderStringValues`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public string Current { get; }

    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
