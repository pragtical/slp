using System.Net;

/// <summary>Provides the base interface for implementation of proxy access for the `System.Net.Http.HttpClient` class.</summary>
public interface IWebProxy {

  /// <summary>The credentials to submit to the proxy server for authentication.</summary>
  /// <returns>An `System.Net.ICredentials` instance that contains the credentials that are needed to authenticate a request to the proxy server.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Returns the URI of a proxy.</summary>
  /// <param name="destination">A `System.Uri` that specifies the requested Internet resource.</param>
  /// <returns>A `System.Uri` instance that contains the URI of the proxy used to contact `destination`; otherwise null or `destination` itself.</returns>
  public Uri GetProxy(Uri destination);

  /// <summary>Indicates that the proxy should not be used for the specified host.</summary>
  /// <param name="host">The `System.Uri` of the host to check for proxy use.</param>
  /// <returns>`true` if the proxy server should not be used for `host`; otherwise, `false`.</returns>
  public bool IsBypassed(Uri host);
}
