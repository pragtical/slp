using System.Net;

/// <summary>Provides the base authentication interface for retrieving credentials for Web client authentication.</summary>
public interface ICredentials {

  /// <summary>Returns a `System.Net.NetworkCredential` object that is associated with the specified URI, and authentication type.</summary>
  /// <param name="uri">The `System.Uri` that the client is providing authentication for.</param>
  /// <param name="authType">The type of authentication, as defined in the `System.Net.IAuthenticationModule.AuthenticationType` property.</param>
  /// <returns>The `System.Net.NetworkCredential` that is associated with the specified URI and authentication type, or, if no credentials are available, `null`.</returns>
  public NetworkCredential GetCredential(Uri uri, string authType);
}
