using System.Net.Http;

/// <summary>Represents a collection of options for an HTTP request.</summary>
public class HttpRequestOptions {

  /// <summary>Initializes a new instance of the HttpRequestOptions class.</summary>
  public HttpRequestOptions();

  /// <summary>Sets the value of a specified HTTP request option.</summary>
  /// <param name="key">The strongly typed key for the HTTP request option.</param>
  /// <param name="value">The value of the HTTP request option.</param>
  public void Set<TValue>(HttpRequestOptionsKey<TValue> key, TValue value);

  /// <summary>Gets the value of a specified HTTP request option.</summary>
  /// <param name="key">The strongly typed key to get the value of an HTTP request option.</param>
  /// <param name="value">When this method returns, contains the value of the specified HTTP request option.</param>
  /// <returns>`true` if the collection contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue<TValue>(HttpRequestOptionsKey<TValue> key, out TValue value);
}
