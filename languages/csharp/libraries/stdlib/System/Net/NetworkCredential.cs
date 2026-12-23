using System.Net;

/// <summary>Provides credentials for password-based authentication schemes such as basic, digest, NTLM, and Kerberos authentication.</summary>
public class NetworkCredential {

  /// <summary>Gets or sets the domain or computer name that verifies the credentials.</summary>
  /// <returns>The name of the domain associated with the credentials.</returns>
  public string Domain { get; set; }

  /// <summary>Gets or sets the password for the user name associated with the credentials.</summary>
  /// <returns>The password associated with the credentials. If this `System.Net.NetworkCredential` instance was initialized with the `password` parameter set to `null`, then the `System.Net.NetworkCredential.Password` property will return an empty string.</returns>
  public string Password { get; set; }

  /// <summary>Gets or sets the password as a `System.Security.SecureString` instance.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Security.SecureString` class is not supported on this platform.</exception>
  /// <returns>The password for the user name associated with the credentials.</returns>
  public SecureString SecurePassword { get; set; }

  /// <summary>Gets or sets the user name associated with the credentials.</summary>
  /// <returns>The user name associated with the credentials.</returns>
  public string UserName { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.NetworkCredential` class.</summary>
  public NetworkCredential();

  /// <summary>Initializes a new instance of the `System.Net.NetworkCredential` class with the specified user name and password.</summary>
  /// <param name="userName">The user name associated with the credentials.</param>
  /// <param name="password">The password for the user name associated with the credentials.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Security.SecureString` class is not supported on this platform.</exception>
  public NetworkCredential(string userName, SecureString password);

  /// <summary>Initializes a new instance of the `System.Net.NetworkCredential` class with the specified user name, password, and domain.</summary>
  /// <param name="userName">The user name associated with the credentials.</param>
  /// <param name="password">The password for the user name associated with the credentials.</param>
  /// <param name="domain">The domain associated with these credentials.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Security.SecureString` class is not supported on this platform.</exception>
  public NetworkCredential(string userName, SecureString password, string domain);

  /// <summary>Initializes a new instance of the `System.Net.NetworkCredential` class with the specified user name and password.</summary>
  /// <param name="userName">The user name associated with the credentials.</param>
  /// <param name="password">The password for the user name associated with the credentials.</param>
  public NetworkCredential(string userName, string password);

  /// <summary>Initializes a new instance of the `System.Net.NetworkCredential` class with the specified user name, password, and domain.</summary>
  /// <param name="userName">The user name associated with the credentials.</param>
  /// <param name="password">The password for the user name associated with the credentials.</param>
  /// <param name="domain">The domain associated with these credentials.</param>
  public NetworkCredential(string userName, string password, string domain);

  /// <summary>Returns an instance of the `System.Net.NetworkCredential` class for the specified host, port, and authentication type.</summary>
  /// <param name="host">The host computer that authenticates the client.</param>
  /// <param name="port">The port on the `host` that the client communicates with.</param>
  /// <param name="authenticationType">The type of authentication requested, as defined in the `System.Net.IAuthenticationModule.AuthenticationType` property.</param>
  /// <returns>A `System.Net.NetworkCredential` for the specified host, port, and authentication protocol, or `null` if there are no credentials available for the specified host, port, and authentication protocol.</returns>
  public NetworkCredential GetCredential(string host, int port, string authenticationType);

  /// <summary>Returns an instance of the `System.Net.NetworkCredential` class for the specified Uniform Resource Identifier (URI) and authentication type.</summary>
  /// <param name="uri">The URI that the client provides authentication for.</param>
  /// <returns>A `System.Net.NetworkCredential` object.</returns>
  public NetworkCredential GetCredential(Uri uri, string authenticationType);
}
