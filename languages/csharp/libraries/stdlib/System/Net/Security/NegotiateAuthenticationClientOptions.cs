using System.Net.Security;

/// <summary>Represents a property bag for the client side of an authentication exchange.</summary>
public class NegotiateAuthenticationClientOptions {

  /// <summary>Gets or sets a value that indicates how the server can use the client's credentials to access resources.</summary>
  public TokenImpersonationLevel AllowedImpersonationLevel { get; set; }

  /// <summary>Gets or sets the channel binding that's used for extended protection.</summary>
  public ChannelBinding Binding { get; set; }

  /// <summary>Gets or sets the network credential that's used to establish the identity of the client. The default value is `System.Net.CredentialCache.DefaultNetworkCredentials`.</summary>
  public NetworkCredential Credential { get; set; }

  /// <summary>Gets or sets the GSSAPI authentication package used for the authentication. Common values are Negotiate, NTLM, or Kerberos. The default value is Negotiate.</summary>
  public string Package { get; set; }

  /// <summary>Gets or sets the required level of protection of the authentication exchange and any further data exchange. The default value is `System.Net.Security.ProtectionLevel.None`.</summary>
  public ProtectionLevel RequiredProtectionLevel { get; set; }

  /// <summary>Gets or sets a value that indicates whether mutual authentication is required between the client and server.</summary>
  public bool RequireMutualAuthentication { get; set; }

  /// <summary>Gets or sets the service principal name (SPN) that uniquely identifies the server for authentication.</summary>
  public string TargetName { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Security.NegotiateAuthenticationClientOptions` class.</summary>
  public NegotiateAuthenticationClientOptions();
}
