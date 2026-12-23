using System.Security.Cryptography.X509Certificates;

/// <summary>Provides extension methods for retrieving `System.Security.Cryptography.ECDsa` implementations for the public and private keys of a `System.Security.Cryptography.X509Certificates.X509Certificate2` certificate.</summary>
public class ECDsaCertificateExtensions {

  /// <summary>Combines a private key with the public key of an `System.Security.Cryptography.ECDsa` certificate to generate a new ECDSA certificate.</summary>
  /// <param name="certificate">The ECDSA certificate.</param>
  /// <param name="privateKey">The private ECDSA key.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` or `privateKey` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The certificate already has an associated private key.</exception>
  /// <exception cref="T:System.ArgumentException">The certificate doesn't have a public key. -or- The specified private key doesn't match the public key for the specified certificate.</exception>
  /// <returns>A new ECDSA certificate with the `System.Security.Cryptography.X509Certificates.X509Certificate2.HasPrivateKey` property set to `true`. The input ECDSA certificate object isn't modified.</returns>
  public static X509Certificate2 CopyWithPrivateKey(X509Certificate2 certificate, ECDsa privateKey);

  /// <summary>Gets the `System.Security.Cryptography.ECDsa` private key from the `System.Security.Cryptography.X509Certificates.X509Certificate2` certificate.</summary>
  /// <param name="certificate">The certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <returns>The private key, or `null` if the certificate does not have an ECDsa private key.</returns>
  public static ECDsa GetECDsaPrivateKey(X509Certificate2 certificate);

  /// <summary>Gets the `System.Security.Cryptography.ECDsa` public key from the `System.Security.Cryptography.X509Certificates.X509Certificate2` certificate.</summary>
  /// <param name="certificate">The certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The handle is invalid.</exception>
  /// <returns>The public key, or `null` if the certificate does not have an ECDsa public key.</returns>
  public static ECDsa GetECDsaPublicKey(X509Certificate2 certificate);
}
