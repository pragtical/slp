using System.Net;

/// <summary>Provides storage for multiple credentials.</summary>
public class CredentialCache {

  /// <summary>Gets the system credentials of the application.</summary>
  /// <returns>An `System.Net.ICredentials` that represents the system credentials of the application.</returns>
  public static ICredentials DefaultCredentials { get; }

  /// <summary>Gets the network credentials of the current security context.</summary>
  /// <returns>An `System.Net.NetworkCredential` that represents the network credentials of the current user or application.</returns>
  public static NetworkCredential DefaultNetworkCredentials { get; }

  /// <summary>Creates a new instance of the `System.Net.CredentialCache` class.</summary>
  public CredentialCache();

  /// <summary>Adds a `System.Net.NetworkCredential` instance for use with SMTP to the credential cache and associates it with a host computer, port, and authentication protocol. Credentials added using this method are valid for SMTP only. This method does not work for HTTP or FTP requests.</summary>
  /// <param name="host">A `System.String` that identifies the host computer.</param>
  /// <param name="port">A `System.Int32` that specifies the port to connect to on `host`.</param>
  /// <param name="authenticationType">A `System.String` that identifies the authentication scheme used when connecting to `host` using `credential`.</param>
  /// <param name="credential">The `System.Net.NetworkCredential` to add to the credential cache.</param>
  /// <exception cref="T:System.ArgumentNullException">`host` is `null`. -or- `authenticationType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`authenticationType` not an accepted value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than zero.</exception>
  public void Add(string host, int port, string authenticationType, NetworkCredential credential);

  /// <summary>Adds a `System.Net.NetworkCredential` instance to the credential cache for use with protocols other than SMTP and associates it with a Uniform Resource Identifier (URI) prefix and authentication protocol.</summary>
  /// <param name="uriPrefix">A `System.Uri` that specifies the URI prefix of the resources that the credential grants access to.</param>
  /// <param name="authType">The authentication scheme used by the resource named in `uriPrefix`.</param>
  /// <param name="cred">The `System.Net.NetworkCredential` to add to the credential cache.</param>
  /// <exception cref="T:System.ArgumentNullException">`uriPrefix` is `null`. -or- `authType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The same credentials are added more than once.</exception>
  public void Add(Uri uriPrefix, string authType, NetworkCredential cred);

  /// <summary>Returns the `System.Net.NetworkCredential` instance associated with the specified host, port, and authentication protocol.</summary>
  /// <param name="host">A `System.String` that identifies the host computer.</param>
  /// <param name="port">A `System.Int32` that specifies the port to connect to on `host`.</param>
  /// <param name="authenticationType">A `System.String` that identifies the authentication scheme used when connecting to `host`.</param>
  /// <exception cref="T:System.ArgumentNullException">`host` is `null`. -or- `authenticationType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`authenticationType` not an accepted value. -or- `host` is equal to the empty string ("").</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` is less than zero.</exception>
  /// <returns>A `System.Net.NetworkCredential` or, if there is no matching credential in the cache, `null`.</returns>
  public NetworkCredential GetCredential(string host, int port, string authenticationType);

  /// <summary>Returns the `System.Net.NetworkCredential` instance associated with the specified Uniform Resource Identifier (URI) and authentication type.</summary>
  /// <param name="uriPrefix">A `System.Uri` that specifies the URI prefix of the resources that the credential grants access to.</param>
  /// <param name="authType">The authentication scheme used by the resource named in `uriPrefix`.</param>
  /// <exception cref="T:System.ArgumentNullException">`uriPrefix` or `authType` is `null`.</exception>
  /// <returns>A `System.Net.NetworkCredential` or, if there is no matching credential in the cache, `null`.</returns>
  public NetworkCredential GetCredential(Uri uriPrefix, string authType);

  /// <summary>Returns an enumerator that can iterate through the `System.Net.CredentialCache` instance.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Net.CredentialCache`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Deletes a `System.Net.NetworkCredential` instance from the cache if it is associated with the specified host, port, and authentication protocol.</summary>
  /// <param name="host">A `System.String` that identifies the host computer.</param>
  /// <param name="port">A `System.Int32` that specifies the port to connect to on `host`.</param>
  /// <param name="authenticationType">A `System.String` that identifies the authentication scheme used when connecting to `host`.</param>
  public void Remove(string host, int port, string authenticationType);

  /// <summary>Deletes a `System.Net.NetworkCredential` instance from the cache if it is associated with the specified Uniform Resource Identifier (URI) prefix and authentication protocol.</summary>
  /// <param name="uriPrefix">A `System.Uri` that specifies the URI prefix of the resources that the credential is used for.</param>
  /// <param name="authType">The authentication scheme used by the host named in `uriPrefix`.</param>
  public void Remove(Uri uriPrefix, string authType);
}
