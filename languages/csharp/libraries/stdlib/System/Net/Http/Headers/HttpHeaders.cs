using System.Net.Http.Headers;

/// <summary>A collection of headers and their values as defined in RFC 2616.</summary>
public class HttpHeaders {

  /// <summary>Gets a view of the contents of this headers collection that does not parse nor validate the data upon access.</summary>
  public HttpHeadersNonValidated NonValidated { get; }

  /// <summary>Adds the specified header and its values into the `System.Net.Http.Headers.HttpHeaders` collection.</summary>
  /// <param name="name">The header to add to the collection.</param>
  /// <param name="values">A list of header values to add to the collection.</param>
  /// <exception cref="T:System.ArgumentException">The name cannot be null or empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">The values cannot be null or empty.</exception>
  /// <exception cref="T:System.InvalidOperationException">Misused header name. Make sure request headers are used with HttpRequestMessage, response headers with HttpResponseMessage, and content headers with HttpContent objects.</exception>
  /// <exception cref="T:System.FormatException">The header name format is invalid. -or- The header value format is invalid for this header name, or the header does not support multiple values.</exception>
  public void Add(string name, IEnumerable<string> values);

  /// <summary>Adds the specified header and its value into the `System.Net.Http.Headers.HttpHeaders` collection.</summary>
  /// <param name="name">The header to add to the collection.</param>
  /// <param name="value">The content of the header.</param>
  /// <exception cref="T:System.ArgumentException">The name cannot be null or empty.</exception>
  /// <exception cref="T:System.InvalidOperationException">Misused header name. Make sure request headers are used with HttpRequestMessage, response headers with HttpResponseMessage, and content headers with HttpContent objects.</exception>
  /// <exception cref="T:System.FormatException">The header name format is invalid. -or- The header value format is invalid for this header name, or the header does not support multiple values.</exception>
  public void Add(string name, string value);

  /// <summary>Removes all headers from the `System.Net.Http.Headers.HttpHeaders` collection.</summary>
  public void Clear();

  /// <summary>Returns if a specific header exists in the `System.Net.Http.Headers.HttpHeaders` collection.</summary>
  /// <param name="name">The specific header.</param>
  /// <returns>`true` if the specified header exists in the collection; otherwise `false`.</returns>
  public bool Contains(string name);

  /// <summary>Returns an enumerator that can iterate through the `System.Net.Http.Headers.HttpHeaders` instance.</summary>
  /// <returns>An enumerator for the `System.Net.Http.Headers.HttpHeaders`.</returns>
  public IEnumerator<KeyValuePair<string,IEnumerable<string>>> GetEnumerator();

  /// <summary>Returns all header values for a specified header stored in the `System.Net.Http.Headers.HttpHeaders` collection.</summary>
  /// <param name="name">The specified header to return values for.</param>
  /// <exception cref="T:System.InvalidOperationException">The header cannot be found.</exception>
  /// <returns>An array of header strings.</returns>
  public IEnumerable<string> GetValues(string name);

  /// <summary>Removes the specified header from the `System.Net.Http.Headers.HttpHeaders` collection.</summary>
  /// <param name="name">The name of the header to remove from the collection.</param>
  /// <returns>`true` if `name` is successfully removed; otherwise, `false`. This method also returns `false` if `name` was not found in the `System.Net.Http.Headers.HttpHeaders` collection or if `name` is `null`.</returns>
  public bool Remove(string name);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.HttpHeaders` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Returns a value that indicates whether the specified header and its values were added to the `System.Net.Http.Headers.HttpHeaders` collection without validating the provided information.</summary>
  /// <param name="name">The header to add to the collection.</param>
  /// <param name="values">The values of the header.</param>
  /// <returns>`true` if the specified header `name` and `values` could be added to the collection; otherwise `false`.</returns>
  public bool TryAddWithoutValidation(string name, IEnumerable<string> values);

  /// <summary>Returns a value that indicates whether the specified header and its value were added to the `System.Net.Http.Headers.HttpHeaders` collection without validating the provided information.</summary>
  /// <param name="name">The header to add to the collection.</param>
  /// <param name="value">The content of the header.</param>
  /// <returns>`true` if the specified header `name` and `value` could be added to the collection; otherwise `false`.</returns>
  public bool TryAddWithoutValidation(string name, string value);

  /// <summary>Return if a specified header and specified values are stored in the `System.Net.Http.Headers.HttpHeaders` collection.</summary>
  /// <param name="name">The specified header.</param>
  /// <param name="values">The specified header values.</param>
  /// <returns>`true` if the specified header `name` and `values` are stored in the collection; otherwise `false`.</returns>
  public bool TryGetValues(string name, out IEnumerable<string> values);
}
