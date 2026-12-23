using System.Xml;

/// <summary>Resolves external XML resources named by a Uniform Resource Identifier (URI).</summary>
public class XmlResolver {

  /// <summary>When overridden in a derived class, sets the credentials used to authenticate web requests.</summary>
  /// <returns>The credentials to be used to authenticate web requests. If this property is not set, the value defaults to `null`; that is, the `XmlResolver` has no user credentials.</returns>
  public ICredentials Credentials { set; }

  /// <summary>Gets an XML resolver that forbids entity resolution.</summary>
  /// <returns>An XML resolver that forbids entity resolution.</returns>
  public static XmlResolver ThrowingResolver { get; }

  /// <summary>Gets an XML resolver that resolves only file system URIs.</summary>
  /// <returns>An XML resolver that resolves only file system URIs.</returns>
  public static XmlResolver FileSystemResolver { get; }

  /// <summary>When overridden in a derived class, maps a URI to an object that contains the actual resource.</summary>
  /// <param name="absoluteUri">The URI returned from `System.Xml.XmlResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">Currently not used.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The current version only returns System.IO.Stream objects.</param>
  /// <exception cref="T:System.Xml.XmlException">`ofObjectToReturn` is not a `Stream` type.</exception>
  /// <exception cref="T:System.UriFormatException">The specified URI is not an absolute URI.</exception>
  /// <exception cref="T:System.ArgumentNullException">`absoluteUri` is `null`.</exception>
  /// <exception cref="T:System.Exception">There is a runtime error (for example, an interrupted server connection).</exception>
  /// <returns>A stream object or `null` if a type other than stream is specified.</returns>
  public object GetEntity(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>Asynchronously maps a URI to an object that contains the actual resource.</summary>
  /// <param name="absoluteUri">The URI returned from `System.Xml.XmlResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">Currently not used.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The current version only returns `System.IO.Stream` objects.</param>
  /// <returns>A stream object or `null` if a type other than stream is specified.</returns>
  public Task<object> GetEntityAsync(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>When overridden in a derived class, resolves the absolute URI from the base and relative URIs.</summary>
  /// <param name="baseUri">The base URI used to resolve the relative URI.</param>
  /// <param name="relativeUri">The URI to resolve. The URI can be absolute or relative. If absolute, this value effectively replaces the `baseUri` value. If relative, it combines with the `baseUri` to make an absolute URI.</param>
  /// <exception cref="T:System.ArgumentException">`relativeUri` is `null`.</exception>
  /// <returns>The absolute URI or `null` if the relative URI cannot be resolved.</returns>
  public Uri ResolveUri(Uri baseUri, string relativeUri);

  /// <summary>Enables the resolver to return types other than `System.IO.Stream`.</summary>
  /// <param name="absoluteUri">The URI.</param>
  /// <param name="type">The type to return.</param>
  /// <returns>`true` if the `type` is supported; otherwise, `false`.</returns>
  public bool SupportsType(Uri absoluteUri, Type type);
}
