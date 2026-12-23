using System;

/// <summary>Provides a custom constructor for uniform resource identifiers (URIs) and modifies URIs for the `System.Uri` class.</summary>
public class UriBuilder {

  /// <summary>Gets or sets the fragment portion of the URI, including the leading '#' character if not empty.</summary>
  /// <returns>The fragment portion of the URI.</returns>
  public string Fragment { get; set; }

  /// <summary>Gets or sets the Domain Name System (DNS) host name or IP address of a server.</summary>
  /// <returns>The DNS host name or IP address of the server.</returns>
  public string Host { get; set; }

  /// <summary>Gets or sets the password associated with the user that accesses the URI.</summary>
  /// <returns>The password of the user that accesses the URI.</returns>
  public string Password { get; set; }

  /// <summary>Gets or sets the path to the resource referenced by the URI.</summary>
  /// <returns>The path to the resource referenced by the URI.</returns>
  public string Path { get; set; }

  /// <summary>Gets or sets the port number of the URI.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The port cannot be set to a value less than -1 or greater than 65,535.</exception>
  /// <returns>The port number of the URI.</returns>
  public int Port { get; set; }

  /// <summary>Gets or sets any query information included in the URI, including the leading '?' character if not empty.</summary>
  /// <returns>The query information included in the URI.</returns>
  public string Query { get; set; }

  /// <summary>Gets or sets the scheme name of the URI.</summary>
  /// <exception cref="T:System.ArgumentException">The scheme cannot be set to an invalid scheme name.</exception>
  /// <returns>The scheme of the URI.</returns>
  public string Scheme { get; set; }

  /// <summary>Gets the `System.Uri` instance constructed by the specified `System.UriBuilder` instance.</summary>
  /// <exception cref="T:System.UriFormatException">The URI constructed by the `System.UriBuilder` properties is invalid. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead.</exception>
  /// <returns>The URI constructed by the `System.UriBuilder`.</returns>
  public Uri Uri { get; }

  /// <summary>Gets or sets the user name associated with the user that accesses the URI.</summary>
  /// <returns>The name of the user that accesses the URI.</returns>
  public string UserName { get; set; }

  /// <summary>Initializes a new instance of the `System.UriBuilder` class.</summary>
  public UriBuilder();

  /// <summary>Initializes a new instance of the `System.UriBuilder` class with the specified URI.</summary>
  /// <param name="uri">A URI string.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  /// <exception cref="T:System.UriFormatException">`uri` is a zero-length string or contains only spaces. -or- The parsing routine detected a scheme in an invalid form. -or- The parser detected more than two consecutive slashes in a URI that does not use the "file" scheme. -or- `uri` is not a valid URI. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead.</exception>
  public UriBuilder(string uri);

  /// <summary>Initializes a new instance of the `System.UriBuilder` class with the specified scheme and host.</summary>
  /// <param name="schemeName">An Internet access protocol.</param>
  /// <param name="hostName">A DNS-style domain name or IP address.</param>
  public UriBuilder(string schemeName, string hostName);

  /// <summary>Initializes a new instance of the `System.UriBuilder` class with the specified scheme, host, and port.</summary>
  /// <param name="scheme">An Internet access protocol.</param>
  /// <param name="host">A DNS-style domain name or IP address.</param>
  /// <param name="portNumber">An IP port number for the service.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`portNumber` is less than -1 or greater than 65,535.</exception>
  public UriBuilder(string scheme, string host, int portNumber);

  /// <summary>Initializes a new instance of the `System.UriBuilder` class with the specified scheme, host, port number, and path.</summary>
  /// <param name="scheme">An Internet access protocol.</param>
  /// <param name="host">A DNS-style domain name or IP address.</param>
  /// <param name="port">An IP port number for the service.</param>
  /// <param name="pathValue">The path to the Internet resource.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than -1 or greater than 65,535.</exception>
  public UriBuilder(string scheme, string host, int port, string pathValue);

  /// <summary>Initializes a new instance of the `System.UriBuilder` class with the specified scheme, host, port number, path, and query string or fragment identifier.</summary>
  /// <param name="scheme">An Internet access protocol.</param>
  /// <param name="host">A DNS-style domain name or IP address.</param>
  /// <param name="port">An IP port number for the service.</param>
  /// <param name="path">The path to the Internet resource.</param>
  /// <param name="extraValue">A query string or fragment identifier.</param>
  /// <exception cref="T:System.ArgumentException">`extraValue` is neither `null` nor `System.String.Empty`, nor does a valid fragment identifier begin with a number sign (#), nor a valid query string begin with a question mark (?).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than -1 or greater than 65,535.</exception>
  public UriBuilder(string scheme, string host, int port, string path, string extraValue);

  /// <summary>Initializes a new instance of the `System.UriBuilder` class with the specified `System.Uri` instance.</summary>
  /// <param name="uri">An instance of the `System.Uri` class.</param>
  /// <exception cref="T:System.ArgumentNullException">`uri` is `null`.</exception>
  public UriBuilder(Uri uri);

  /// <summary>Compares an existing `System.Uri` instance with the contents of the `System.UriBuilder` for equality.</summary>
  /// <param name="rparam">The object to compare with the current instance.</param>
  /// <returns>`true` if `rparam` represents the same `System.Uri` as the `System.Uri` constructed by this `System.UriBuilder` instance; otherwise, `false`.</returns>
  public bool Equals(object rparam);

  /// <summary>Returns the hash code for the URI.</summary>
  /// <returns>The hash code generated for the URI.</returns>
  public int GetHashCode();

  /// <summary>Returns the display string for the specified `System.UriBuilder` instance.</summary>
  /// <exception cref="T:System.UriFormatException">The `System.UriBuilder` instance has a bad password. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead.</exception>
  /// <returns>The string that contains the unescaped display string of the `System.UriBuilder`.</returns>
  public string ToString();
}
