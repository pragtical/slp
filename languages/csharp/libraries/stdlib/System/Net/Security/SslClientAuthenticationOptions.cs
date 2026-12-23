using System.Net.Security;

/// <summary>Represents a client authentication property bag for the `System.Net.Security.SslStream`.</summary>
public class SslClientAuthenticationOptions {

  /// <summary>Gets or sets a value that indicates whether the `System.Net.Security.SslStream` should allow SSL renegotiation.</summary>
  /// <returns>`true` to indicate that the `System.Net.Security.SslStream` allows SSL renegotiation; otherwise, `false`. The default value is `true`.</returns>
  public bool AllowRenegotiation { get; set; }

  /// <summary>Gets or sets a value that indicates whether the the rsa_pkcs1_* family of TLS signature algorithms is enabled for use in the TLS handshake.</summary>
  public bool AllowRsaPkcs1Padding { get; set; }

  /// <summary>Gets or sets a value that indicates whether the the rsa_pss_* family of TLS signature algorithms is enabled for use in the TLS handshake.</summary>
  public bool AllowRsaPssPadding { get; set; }

  /// <summary>Gets or sets a value that indicates whether the SslStream should allow TLS resumption.</summary>
  /// <returns>`true` if the `System.Net.Security.SslStream` allows TLS resumption; otherwise, `false`. The default value is `true`.</returns>
  public bool AllowTlsResume { get; set; }

  /// <summary>Gets or sets a list of ALPN protocols.</summary>
  public List<SslApplicationProtocol> ApplicationProtocols { get; set; }

  /// <summary>Gets or sets an optional customized policy for remote certificate validation.</summary>
  public X509ChainPolicy CertificateChainPolicy { get; set; }

  /// <summary>Gets or sets the certificate revocation mode for certificate validation.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value contains an invalid enumeration value.</exception>
  /// <returns>One of the values in `System.Security.Cryptography.X509Certificates.X509RevocationMode`. The default is `NoCheck`.</returns>
  public X509RevocationMode CertificateRevocationCheckMode { get; set; }

  /// <summary>Specifies the cipher suites allowed for TLS. When set to `null`, the operating system default is used. Use extreme caution when changing this setting.</summary>
  public CipherSuitesPolicy CipherSuitesPolicy { get; set; }

  /// <summary>Gets or sets the client certificate context.</summary>
  public SslStreamCertificateContext ClientCertificateContext { get; set; }

  /// <summary>A collection of certificates to be considered for the client's authentication to the server.</summary>
  public X509CertificateCollection ClientCertificates { get; set; }

  /// <summary>Gets or sets the value that represents the protocol versions offered by the client to the server during authentication.</summary>
  /// <returns>The default value is `System.Security.Authentication.SslProtocols.None`, which is the recommended value. For more information, see `System.Security.Authentication.SslProtocols`.</returns>
  public SslProtocols EnabledSslProtocols { get; set; }

  /// <summary>Gets or sets the encryption policy.</summary>
  /// <returns>The default value is `System.Net.Security.EncryptionPolicy.RequireEncryption`.</returns>
  public EncryptionPolicy EncryptionPolicy { get; set; }

  /// <summary>Gets or sets a `System.Net.Security.LocalCertificateSelectionCallback` delegate that's responsible for selecting the client authentication certificate used for authentication.</summary>
  public LocalCertificateSelectionCallback LocalCertificateSelectionCallback { get; set; }

  /// <summary>Gets or sets a `System.Net.Security.RemoteCertificateValidationCallback` delegate that's responsible for validating the certificate supplied by the remote party.</summary>
  public RemoteCertificateValidationCallback RemoteCertificateValidationCallback { get; set; }

  /// <summary>Gets or sets the name of the server the client is trying to connect to. The name is used for server certificate validation and can be a DNS name or an IP address.</summary>
  /// <returns>The name of the server the client is trying to connect to. If set to `null` (.NET 7 and later versions only) or an empty string, the client doesn't send the host name in the Server Name Indication extension.</returns>
  public string TargetHost { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Security.SslClientAuthenticationOptions` class.</summary>
  public SslClientAuthenticationOptions();
}
