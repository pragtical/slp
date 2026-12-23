using System.Net;

/// <summary>Contains an authentication message for an Internet server.</summary>
public class Authorization {

  /// <summary>Gets the completion status of the authorization.</summary>
  /// <returns>`true` if the authentication process is complete; otherwise, `false`.</returns>
  public bool Complete { get; }

  /// <summary>Gets a unique identifier for user-specific connections.</summary>
  /// <returns>A unique string that associates a connection with an authenticating entity.</returns>
  public string ConnectionGroupId { get; }

  /// <summary>Gets the message returned to the server in response to an authentication challenge.</summary>
  /// <returns>The message that will be returned to the server in response to an authentication challenge.</returns>
  public string Message { get; }

  /// <summary>Gets or sets a `System.Boolean` value that indicates whether mutual authentication occurred.</summary>
  /// <returns>`true` if both client and server were authenticated; otherwise, `false`.</returns>
  public bool MutuallyAuthenticated { get; set; }

  /// <summary>Gets or sets the prefix for Uniform Resource Identifiers (URIs) that can be authenticated with the `System.Net.Authorization.Message` property.</summary>
  /// <returns>An array of strings that contains URI prefixes.</returns>
  public string[] ProtectionRealm { get; set; }

  /// <summary>Creates a new instance of the `System.Net.Authorization` class with the specified authorization message.</summary>
  /// <param name="token">The encrypted authorization message expected by the server.</param>
  public Authorization(string token);

  /// <summary>Creates a new instance of the `System.Net.Authorization` class with the specified authorization message and completion status.</summary>
  /// <param name="token">The encrypted authorization message expected by the server.</param>
  /// <param name="finished">The completion status of the authorization attempt. `true` if the authorization attempt is complete; otherwise, `false`.</param>
  public Authorization(string token, bool finished);

  /// <summary>Creates a new instance of the `System.Net.Authorization` class with the specified authorization message, completion status, and connection group identifier.</summary>
  /// <param name="token">The encrypted authorization message expected by the server.</param>
  /// <param name="finished">The completion status of the authorization attempt. `true` if the authorization attempt is complete; otherwise, `false`.</param>
  /// <param name="connectionGroupId">A unique identifier that can be used to create private client-server connections that are bound only to this authentication scheme.</param>
  public Authorization(string token, bool finished, string connectionGroupId);
}
