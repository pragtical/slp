using System.Xml;

/// <summary>Resolves external XML resources named by a Uniform Resource Identifier (URI).</summary>
public class XmlUrlResolver : XmlResolver {

  /// <summary>Gets or sets the cache policy for the underlying `System.Net.WebRequest` object.</summary>
  /// <returns>The cache policy for the underlying web request.</returns>
  public RequestCachePolicy CachePolicy { set; }

  /// <summary>Sets credentials used to authenticate web requests.</summary>
  /// <returns>The credentials to be used to authenticate web requests. If this property is not set, the value defaults to `null`; that is, the `XmlUrlResolver` has no user credentials.</returns>
  public ICredentials Credentials { set; }

  /// <summary>Gets or sets the network proxy for the underlying `System.Net.WebRequest` object.</summary>
  /// <returns>The `System.Net.IWebProxy` to use to access the Internet resource.</returns>
  public IWebProxy Proxy { set; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlUrlResolver` class.</summary>
  public XmlUrlResolver();

  /// <summary>Maps a URI to an object that contains the actual resource.</summary>
  /// <param name="absoluteUri">The URI returned from `System.Xml.XmlResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">Currently not used.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The current implementation only returns `System.IO.Stream` objects.</param>
  /// <exception cref="T:System.Xml.XmlException">`ofObjectToReturn` is neither `null` nor a `Stream` type.</exception>
  /// <exception cref="T:System.UriFormatException">The specified URI is not an absolute URI.</exception>
  /// <exception cref="T:System.ArgumentNullException">`absoluteUri` is `null`.</exception>
  /// <exception cref="T:System.Exception">There is a runtime error (for example, an interrupted server connection).</exception>
  /// <returns>A stream object or `null` if a type other than stream is specified.</returns>
  public object GetEntity(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>Asynchronously maps a URI to an object that contains the actual resource.</summary>
  /// <param name="absoluteUri">The URI returned from `System.Xml.XmlResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">Currently not used.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The current implementation only returns `System.IO.Stream` objects.</param>
  /// <returns>A stream object or `null` if a type other than stream is specified.</returns>
  public Task<object> GetEntityAsync(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>Resolves the absolute URI from the base and relative URIs.</summary>
  /// <param name="baseUri">The base URI used to resolve the relative URI.</param>
  /// <param name="relativeUri">The URI to resolve. The URI can be absolute or relative. If absolute, this value effectively replaces the `baseUri` value. If relative, it combines with the `baseUri` to make an absolute URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`baseUri` is `null` or `relativeUri` is `null`.</exception>
  /// <returns>The absolute URI, or `null` if the relative URI cannot be resolved.</returns>
  public Uri ResolveUri(Uri baseUri, string relativeUri);
}
