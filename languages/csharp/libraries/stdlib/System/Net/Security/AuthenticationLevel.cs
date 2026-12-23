using System.Net.Security;

/// <summary>Specifies client requirements for authentication and impersonation when using the `System.Net.WebRequest` class and derived classes to request a resource.</summary>
public enum AuthenticationLevel {

  /// <summary>No authentication is required for the client and server.</summary>
  None,

  /// <summary>The client and server should be authenticated. The request does not fail if the server is not authenticated. To determine whether mutual authentication occurred, check the value of the `System.Net.WebResponse.IsMutuallyAuthenticated` property.</summary>
  MutualAuthRequested,

  /// <summary>The client and server should be authenticated. If the server is not authenticated, your application will receive an `System.IO.IOException` with a `System.Net.ProtocolViolationException` inner exception that indicates that mutual authentication failed.</summary>
  MutualAuthRequired,
}
