using System.Net;

/// <summary>Holds the user name and password from a basic authentication request.</summary>
public class HttpListenerBasicIdentity : GenericIdentity {

  /// <summary>Indicates the password from a basic authentication attempt.</summary>
  /// <returns>A `System.String` that holds the password.</returns>
  public string Password { get; }

  /// <summary>Initializes a new instance of the `System.Net.HttpListenerBasicIdentity` class using the specified user name and password.</summary>
  /// <param name="username">The user name.</param>
  /// <param name="password">The password.</param>
  public HttpListenerBasicIdentity(string username, string password);
}
