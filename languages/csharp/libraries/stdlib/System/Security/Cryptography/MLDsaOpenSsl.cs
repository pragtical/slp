using System.Security.Cryptography;

/// <summary>Represents an ML-DSA key backed by OpenSSL.</summary>
public class MLDsaOpenSsl : MLDsa {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.MLDsaOpenSsl` class from an existing OpenSSL key represented as an `EVP_PKEY*`.</summary>
  /// <param name="pkeyHandle">The OpenSSL `EVP_PKEY*` value to use as the key, represented as a `System.Security.Cryptography.SafeEvpPKeyHandle`.</param>
  /// <exception cref="T:System.ArgumentNullException">`pkeyHandle` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The handle in `pkeyHandle` is not recognized as an ML-DSA key. -or- An error occurred while creating the algorithm instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The handle in `pkeyHandle` is already disposed.</exception>
  public MLDsaOpenSsl(SafeEvpPKeyHandle pkeyHandle);

  /// <summary>Gets a `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>A `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</returns>
  public SafeEvpPKeyHandle DuplicateKeyHandle();
}
