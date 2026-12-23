using System.Net.Http;

/// <summary>Represents a key in the options collection for an HTTP request.</summary>
public struct HttpRequestOptionsKey<TValue> {

  /// <summary>Gets the name of the option.</summary>
  public string Key { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestOptionsKey` class using the specified key name.</summary>
  /// <param name="key">Name of the HTTP request option.</param>
  public HttpRequestOptionsKey(string key);
}
