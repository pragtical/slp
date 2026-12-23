using System.Xml;

/// <summary>Helps to secure another implementation of `System.Xml.XmlResolver` by wrapping the `System.Xml.XmlResolver` object and restricting the resources that the underlying `System.Xml.XmlResolver` has access to.</summary>
public class XmlSecureResolver : XmlResolver {

  /// <summary>Sets credentials used to authenticate web requests.</summary>
  /// <returns>The credentials to be used to authenticate web requests. The `System.Xml.XmlSecureResolver` sets the given credentials on the underlying `System.Xml.XmlResolver`. If this property is not set, the value defaults to `null`; that is, the `System.Xml.XmlSecureResolver` has no user credentials.</returns>
  public ICredentials Credentials { set; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlSecureResolver` class with the `System.Xml.XmlResolver` and URL provided.</summary>
  /// <param name="resolver">The XML resolver that is wrapped by the `System.Xml.XmlSecureResolver`.</param>
  /// <param name="securityUrl">The URL used to create the `System.Security.PermissionSet` that will be applied to the underlying `System.Xml.XmlResolver`. The `System.Xml.XmlSecureResolver` calls `System.Security.PermissionSet.PermitOnly` on the created `System.Security.PermissionSet` before calling `System.Xml.XmlSecureResolver.GetEntity(System.Uri,System.String,System.Type)` on the underlying `System.Xml.XmlResolver`.</param>
  public XmlSecureResolver(XmlResolver resolver, string securityUrl);

  /// <summary>Maps a URI to an object that contains the actual resource. This method temporarily sets the `System.Security.PermissionSet` created in the constructor by calling `System.Security.PermissionSet.PermitOnly` before calling `GetEntity` on the underlying `System.Xml.XmlResolver` to open the resource.</summary>
  /// <param name="absoluteUri">The URI that is returned from `System.Xml.XmlSecureResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">Currently not used.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The current version only returns `System.IO.Stream` objects.</param>
  /// <exception cref="T:System.Xml.XmlException">`ofObjectToReturn` is neither `null` nor a `System.IO.Stream` type. -or- .NET 7 and later versions: In all cases.</exception>
  /// <exception cref="T:System.UriFormatException">The specified URI is not an absolute URI.</exception>
  /// <exception cref="T:System.NullReferenceException">`absoluteUri` is `null`.</exception>
  /// <exception cref="T:System.Exception">There is a run-time error (for example, an interrupted server connection).</exception>
  /// <returns>The stream returned by calling `GetEntity` on the underlying `System.Xml.XmlResolver`. If a type other than `System.IO.Stream` is specified, the method returns `null`.</returns>
  public object GetEntity(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>Asynchronously maps a URI to an object that contains the actual resource.</summary>
  /// <param name="absoluteUri">The URI returned from `System.Xml.XmlSecureResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">Currently not used.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The current version only returns `System.IO.Stream` objects.</param>
  /// <returns>The stream returned by calling `GetEntity` on the underlying `System.Xml.XmlResolver`. If a type other than `System.IO.Stream` is specified, the method returns `null`.</returns>
  public Task<object> GetEntityAsync(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>Resolves the absolute URI from the base and relative URIs by calling `ResolveUri` on the underlying `System.Xml.XmlResolver`.</summary>
  /// <param name="baseUri">The base URI used to resolve the relative URI.</param>
  /// <param name="relativeUri">The URI to resolve. The URI can be absolute or relative. If absolute, this value effectively replaces the `baseUri` value. If relative, it combines with the `baseUri` to make an absolute URI.</param>
  /// <exception cref="T:System.ArgumentException">`relativeUri` is `null`.</exception>
  /// <returns>The absolute URI or `null` if the relative URI cannot be resolved (returned by calling `ResolveUri` on the underlying `System.Xml.XmlResolver`).</returns>
  public Uri ResolveUri(Uri baseUri, string relativeUri);
}
