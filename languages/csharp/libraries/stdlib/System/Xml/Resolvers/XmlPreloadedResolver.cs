using System.Xml.Resolvers;

/// <summary>Represents a class that is used to prepopulate the cache with DTDs or XML streams.</summary>
public class XmlPreloadedResolver : XmlResolver {

  /// <summary>Sets the credentials that are used to authenticate the underlying `System.Net.WebRequest`.</summary>
  /// <returns>The credentials that are used to authenticate the underlying web request.</returns>
  public ICredentials Credentials { set; }

  /// <summary>Gets a collection of preloaded URIs.</summary>
  /// <returns>The collection of preloaded URIs.</returns>
  public IEnumerable<Uri> PreloadedUris { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Resolvers.XmlPreloadedResolver` class.</summary>
  public XmlPreloadedResolver();

  /// <summary>Initializes a new instance of the `System.Xml.Resolvers.XmlPreloadedResolver` class with the specified preloaded well-known DTDs.</summary>
  /// <param name="preloadedDtds">The well-known DTDs that should be prepopulated into the cache.</param>
  public XmlPreloadedResolver(XmlKnownDtds preloadedDtds);

  /// <summary>Initializes a new instance of the `System.Xml.Resolvers.XmlPreloadedResolver` class with the specified fallback resolver.</summary>
  /// <param name="fallbackResolver">The `XmlResolver`, `XmlXapResolver`, or your own resolver.</param>
  public XmlPreloadedResolver(XmlResolver fallbackResolver);

  /// <summary>Initializes a new instance of the `System.Xml.Resolvers.XmlPreloadedResolver` class with the specified fallback resolver and preloaded well-known DTDs.</summary>
  /// <param name="fallbackResolver">The `XmlResolver`, `XmlXapResolver`, or your own resolver.</param>
  /// <param name="preloadedDtds">The well-known DTDs that should be prepopulated into the cache.</param>
  public XmlPreloadedResolver(XmlResolver fallbackResolver, XmlKnownDtds preloadedDtds);

  /// <summary>Initializes a new instance of the `System.Xml.Resolvers.XmlPreloadedResolver` class with the specified fallback resolver, preloaded well-known DTDs, and URI equality comparer.</summary>
  /// <param name="fallbackResolver">The `XmlResolver`, `XmlXapResolver`, or your own resolver.</param>
  /// <param name="preloadedDtds">The well-known DTDs that should be prepopulated into cache.</param>
  /// <param name="uriComparer">The implementation of the `System.Collections.Generic.IEqualityComparer` generic interface to use when you compare URIs.</param>
  public XmlPreloadedResolver(XmlResolver fallbackResolver, XmlKnownDtds preloadedDtds, IEqualityComparer<Uri> uriComparer);

  /// <summary>Adds a byte array to the `System.Xml.Resolvers.XmlPreloadedResolver` store and maps it to a URI. If the store already contains a mapping for the same URI, the existing mapping is overridden.</summary>
  /// <param name="uri">The URI of the data that is being added to the `System.Xml.Resolvers.XmlPreloadedResolver` store.</param>
  /// <param name="value">A byte array with the data that corresponds to the provided URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` or `value` is `null`.</exception>
  public void Add(Uri uri, byte[] value);

  /// <summary>Adds a byte array to the `System.Xml.Resolvers.XmlPreloadedResolver` store and maps it to a URI. If the store already contains a mapping for the same URI, the existing mapping is overridden.</summary>
  /// <param name="uri">The URI of the data that is being added to the `System.Xml.Resolvers.XmlPreloadedResolver` store.</param>
  /// <param name="value">A byte array with the data that corresponds to the provided URI.</param>
  /// <param name="offset">The offset in the provided byte array where the data starts.</param>
  /// <param name="count">The number of bytes to read from the byte array, starting at the provided offset.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` or `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is less than 0. -or- The length of the `value` minus `offset` is less than `count`.</exception>
  public void Add(Uri uri, byte[] value, int offset, int count);

  /// <summary>Adds a `System.IO.Stream` to the `System.Xml.Resolvers.XmlPreloadedResolver` store and maps it to a URI. If the store already contains a mapping for the same URI, the existing mapping is overridden.</summary>
  /// <param name="uri">The URI of the data that is being added to the `System.Xml.Resolvers.XmlPreloadedResolver` store.</param>
  /// <param name="value">A `System.IO.Stream` with the data that corresponds to the provided URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` or `value` is `null`.</exception>
  public void Add(Uri uri, Stream value);

  /// <summary>Adds a string with preloaded data to the `System.Xml.Resolvers.XmlPreloadedResolver` store and maps it to a URI. If the store already contains a mapping for the same URI, the existing mapping is overridden.</summary>
  /// <param name="uri">The URI of the data that is being added to the `System.Xml.Resolvers.XmlPreloadedResolver` store.</param>
  /// <param name="value">A `String` with the data that corresponds to the provided URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` or `value` is `null`.</exception>
  public void Add(Uri uri, string value);

  /// <summary>Maps a URI to an object that contains the actual resource.</summary>
  /// <param name="absoluteUri">The URI returned from `System.Xml.XmlResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">The current version of the .NET Framework for Silverlight does not use this parameter when resolving URIs. This parameter is provided for future extensibility purposes. For example, this parameter can be mapped to the xlink:role and used as an implementation-specific argument in other scenarios.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The `System.Xml.Resolvers.XmlPreloadedResolver` supports `System.IO.Stream` objects and `System.IO.TextReader` objects for URIs that were added as `String`. If the requested type is not supported by the resolver, an exception will be thrown. Use the `System.Xml.Resolvers.XmlPreloadedResolver.SupportsType(System.Uri,System.Type)` method to determine whether a certain `Type` is supported by this resolver.</param>
  /// <exception cref="T:System.ArgumentNullException">`absoluteUri` is `null`.</exception>
  /// <exception cref="T:System.Xml.XmlException">Cannot resolve URI passed in `absoluteUri`. -or- `ofObjectToReturn` is not of a supported type.</exception>
  /// <returns>A `System.IO.Stream` or `System.IO.TextReader` object that corresponds to the actual source.</returns>
  public object GetEntity(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>Asynchronously maps a URI to an object that contains the actual resource.</summary>
  /// <param name="absoluteUri">The URI returned from `System.Xml.XmlResolver.ResolveUri(System.Uri,System.String)`.</param>
  /// <param name="role">The current version of the .NET Framework for Silverlight does not use this parameter when resolving URIs. This parameter is provided for future extensibility purposes. For example, this parameter can be mapped to the xlink:role and used as an implementation-specific argument in other scenarios.</param>
  /// <param name="ofObjectToReturn">The type of object to return. The `System.Xml.Resolvers.XmlPreloadedResolver` supports `System.IO.Stream` objects and `System.IO.TextReader` objects for URIs that were added as `String`. If the requested type is not supported by the resolver, an exception will be thrown. Use the `System.Xml.Resolvers.XmlPreloadedResolver.SupportsType(System.Uri,System.Type)` method to determine whether a certain `Type` is supported by this resolver.</param>
  /// <returns>A `System.IO.Stream` or `System.IO.TextReader` object that corresponds to the actual source.</returns>
  public Task<object> GetEntityAsync(Uri absoluteUri, string role, Type ofObjectToReturn);

  /// <summary>Removes the data that corresponds to the URI from the `System.Xml.Resolvers.XmlPreloadedResolver`.</summary>
  /// <param name="uri">The URI of the data that should be removed from the `System.Xml.Resolvers.XmlPreloadedResolver` store.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  public void Remove(Uri uri);

  /// <summary>Resolves the absolute URI from the base and relative URIs.</summary>
  /// <param name="baseUri">The base URI used to resolve the relative URI.</param>
  /// <param name="relativeUri">The URI to resolve. The URI can be absolute or relative. If absolute, this value effectively replaces the `baseUri` value. If relative, it combines with the `baseUri` to make an absolute URI.</param>
  /// <exception cref="T:System.ArgumentNullException">`baseUri` is `null`.</exception>
  /// <returns>The `System.Uri` representing the absolute URI or `null` if the relative URI cannot be resolved.</returns>
  public Uri ResolveUri(Uri baseUri, string relativeUri);

  /// <summary>Determines whether the resolver supports other `System.Type`s than just `System.IO.Stream`.</summary>
  /// <param name="absoluteUri">The absolute URI to check.</param>
  /// <param name="type">The `System.Type` to return.</param>
  /// <exception cref="T:System.ArgumentNullException">`absoluteUri` is `null`.</exception>
  /// <returns>`true` if the `System.Type` is supported; otherwise, `false`.</returns>
  public bool SupportsType(Uri absoluteUri, Type type);
}
