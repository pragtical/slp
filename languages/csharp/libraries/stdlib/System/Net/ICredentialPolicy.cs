using System.Net;

/// <summary>Defines the credential policy to be used for resource requests that are made using `System.Net.WebRequest` and its derived classes.</summary>
public interface ICredentialPolicy {

  /// <summary>Returns a `System.Boolean` that indicates whether the client's credentials are sent with a resource request made using an instance of the `System.Net.WebRequest` class.</summary>
  /// <param name="challengeUri">The `System.Uri` that will receive the request.</param>
  /// <param name="request">The `System.Net.WebRequest` that represents the resource being requested.</param>
  /// <param name="credential">The `System.Net.NetworkCredential` that will be sent with the request if this method returns `true`.</param>
  /// <param name="authenticationModule">The `System.Net.IAuthenticationModule` that will conduct the authentication, if authentication is required.</param>
  /// <returns>`true` if the credentials are sent with the request; otherwise, `false`.</returns>
  public bool ShouldSendCredential(Uri challengeUri, WebRequest request, NetworkCredential credential, IAuthenticationModule authenticationModule);
}
