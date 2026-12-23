using System.Security.Cryptography.X509Certificates;

/// <summary>Provides extension methods for retrieving `System.Security.Cryptography.RSA` implementations for the public and private keys of an `System.Security.Cryptography.X509Certificates.X509Certificate2`.</summary>
public class RSACertificateExtensions {

  /// <summary>Combines a private key with the public key of an `System.Security.Cryptography.RSA` certificate to generate a new RSA certificate.</summary>
  /// <param name="certificate">The RSA certificate.</param>
  /// <param name="privateKey">The private RSA key.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` or `privateKey` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The certificate already has an associated private key.</exception>
  /// <exception cref="T:System.ArgumentException">The certificate doesn't have a public key. -or- The specified private key doesn't match the public key for the specified certificate.</exception>
  /// <returns>A new RSA certificate with the `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` property set to `true`. The input RSA certificate object isn't modified.</returns>
  public static X509Certificate2 CopyWithPrivateKey(X509Certificate2 certificate, RSA privateKey);

  /// <summary>Gets the `System.Security.Cryptography.RSA` private key from the `System.Security.Cryptography.X509Certificates.X509Certificate2`.</summary>
  /// <param name="certificate">The certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <returns>The private key, or `null` if the certificate does not have an RSA private key.</returns>
  public static RSA GetRSAPrivateKey(X509Certificate2 certificate);

  /// <summary>Gets the `System.Security.Cryptography.RSA` public key from the `System.Security.Cryptography.X509Certificates.X509Certificate2`.</summary>
  /// <param name="certificate">The certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">Windows reports an error. See the `System.Exception.Message` property for more information.</exception>
  /// <returns>The public key, or `null` if the certificate does not have an RSA public key.</returns>
  public static RSA GetRSAPublicKey(X509Certificate2 certificate);
}
