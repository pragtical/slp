using System.Net;

/// <summary>Provides the base authentication interface for Web client authentication modules.</summary>
public interface IAuthenticationModule {

  /// <summary>Gets the authentication type provided by this authentication module.</summary>
  /// <returns>A string indicating the authentication type provided by this authentication module.</returns>
  public string AuthenticationType { get; }

  /// <summary>Gets a value indicating whether the authentication module supports preauthentication.</summary>
  /// <returns>`true` if the authorization module supports preauthentication; otherwise `false`.</returns>
  public bool CanPreAuthenticate { get; }

  /// <summary>Returns an instance of the `System.Net.Authorization` class in response to an authentication challenge from a server.</summary>
  /// <param name="challenge">The authentication challenge sent by the server.</param>
  /// <param name="request">The `System.Net.WebRequest` instance associated with the challenge.</param>
  /// <param name="credentials">The credentials associated with the challenge.</param>
  /// <returns>An `System.Net.Authorization` instance containing the authorization message for the request, or `null` if the challenge cannot be handled.</returns>
  public Authorization Authenticate(string challenge, WebRequest request, ICredentials credentials);

  /// <summary>Returns an instance of the `System.Net.Authorization` class for an authentication request to a server.</summary>
  /// <param name="request">The `System.Net.WebRequest` instance associated with the authentication request.</param>
  /// <param name="credentials">The credentials associated with the authentication request.</param>
  /// <returns>An `System.Net.Authorization` instance containing the authorization message for the request.</returns>
  public Authorization PreAuthenticate(WebRequest request, ICredentials credentials);
}
