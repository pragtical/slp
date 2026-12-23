using System.Net.Security;

/// <summary>This struct represents a server authentication property bag for the `System.Net.Security.SslStream`.</summary>
public class SslServerAuthenticationOptions {

  /// <summary>Gets or sets a value that indicates whether the `System.Net.Security.SslStream` should allow SSL renegotiation.</summary>
  /// <returns>`true` to allow SSL renegotiation; otherwise, `false`. The default value is `false` in .NET 7 and later versions; in earlier versions, the default value is `true`.</returns>
  public bool AllowRenegotiation { get; set; }

  /// <summary>Gets or sets a value that indicates whether the the rsa_pkcs1_* family of TLS signature algorithms is enabled for use in the TLS handshake.</summary>
  public bool AllowRsaPkcs1Padding { get; set; }

  /// <summary>Gets or sets a value that indicates whether the the rsa_pss_* family of TLS signature algorithms is enabled for use in the TLS handshake.</summary>
  public bool AllowRsaPssPadding { get; set; }

  /// <summary>Gets or sets a value that indicates whether the SslStream should allow TLS resumption.</summary>
  public bool AllowTlsResume { get; set; }

  /// <summary>Gets or sets a list of ALPN protocols.</summary>
  public List<SslApplicationProtocol> ApplicationProtocols { get; set; }

  /// <summary>Gets or sets an optional customized policy for remote certificate validation.</summary>
  public X509ChainPolicy CertificateChainPolicy { get; set; }

  /// <summary>Gets or sets the certificate revocation mode for certificate validation.</summary>
  /// <exception cref="T:System.ArgumentException">The value contains an invalid enumeration value.</exception>
  /// <returns>One of the values in `System.Security.Cryptography.X509Certificates.X509RevocationMode`: `NoCheck`, `Online`, or `Offline`. The default is `NoCheck`.</returns>
  public X509RevocationMode CertificateRevocationCheckMode { get; set; }

  /// <summary>Specifies the cipher suites allowed for TLS. When set to `null`, the operating system default is used. Use extreme caution when changing this setting.</summary>
  public CipherSuitesPolicy CipherSuitesPolicy { get; set; }

  /// <summary>Gets or sets a value that specifies whether the client is asked for a certificate for authentication. Note that this is only a request -- if no certificate is provided, the server still accepts the connection request.</summary>
  public bool ClientCertificateRequired { get; set; }

  /// <summary>Gets or sets a value that represents protocol versions used by the server to match the client protocol version during authentication.</summary>
  /// <returns>The default value is `System.Security.Authentication.SslProtocols.None`, which is the recommended value. See `System.Security.Authentication.SslProtocols` for more details.</returns>
  public SslProtocols EnabledSslProtocols { get; set; }

  /// <summary>Gets or sets the `System.Net.Security.EncryptionPolicy`.</summary>
  /// <exception cref="T:System.ArgumentException">The value contains an invalid enumeration value.</exception>
  /// <returns>The default value is `System.Net.Security.EncryptionPolicy.RequireEncryption`</returns>
  public EncryptionPolicy EncryptionPolicy { get; set; }

  /// <summary>Gets or sets a `System.Net.Security.RemoteCertificateValidationCallback` delegate responsible for custom validating the certificate supplied by the remote party.</summary>
  public RemoteCertificateValidationCallback RemoteCertificateValidationCallback { get; set; }

  /// <summary>Gets or sets the server certificate.</summary>
  public X509Certificate ServerCertificate { get; set; }

  /// <summary>Gets or sets the server certificate context.</summary>
  /// <returns>The server certificate context.</returns>
  public SslStreamCertificateContext ServerCertificateContext { get; set; }

  /// <summary>Gets or sets the `System.Net.Security.ServerCertificateSelectionCallback` delegate responsible for the server certificate selection.</summary>
  public ServerCertificateSelectionCallback ServerCertificateSelectionCallback { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Security.SslServerAuthenticationOptions` class.</summary>
  public SslServerAuthenticationOptions();
}
