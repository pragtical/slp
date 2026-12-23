using System.Security.Cryptography;

/// <summary>Provides an implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm backed by OpenSSL.</summary>
public class ECDiffieHellmanOpenSsl : ECDiffieHellman {

  /// <summary>Gets the public key that can be used by another `System.Security.Cryptography.ECDiffieHellman` object to generate a shared secret agreement.</summary>
  /// <returns>The public key that is associated with this instance of the `System.Security.Cryptography.ECDiffieHellmanOpenSsl` object.</returns>
  public ECDiffieHellmanPublicKey PublicKey { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanOpenSsl` class with a default curve of NIST P-521/secp521r1.</summary>
  public ECDiffieHellmanOpenSsl();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanOpenSsl` class defaulting to the NIST prime curve of the specified size.</summary>
  /// <param name="keySize">The size of the key to generate, when a key is needed.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `keySize` value is not supported by this implementation.</exception>
  public ECDiffieHellmanOpenSsl(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanOpenSsl` class from an existing OpenSSL key represented as an `EC_KEY*`.</summary>
  /// <param name="handle">The OpenSSL `EC_KEY*` value to use as the key.</param>
  /// <exception cref="T:System.ArgumentException">`handle` is `System.IntPtr.Zero`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`handle` is not a valid `EC_KEY*`.</exception>
  public ECDiffieHellmanOpenSsl(IntPtr handle);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanOpenSsl` class and generates a new key on the specified curve.</summary>
  /// <param name="curve">The curve used to generate an ephemeral public/private key pair.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`curve` does not validate.</exception>
  public ECDiffieHellmanOpenSsl(ECCurve curve);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDiffieHellmanOpenSsl` class from an existing OpenSSL key represented as an `EVP_PKEY*`.</summary>
  /// <param name="pkeyHandle">The OpenSSL `EVP_PKEY*` value to use as the key, represented as a `System.Security.Cryptography.SafeEvpPKeyHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`pkeyHandle` represents an invalid handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkeyHandle` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkeyHandle` does not represent a elliptic curve (EC) key.</exception>
  public ECDiffieHellmanOpenSsl(SafeEvpPKeyHandle pkeyHandle);

  /// <summary>Gets a `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</summary>
  /// <returns>A `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</returns>
  public SafeEvpPKeyHandle DuplicateKeyHandle();

  /// <summary>Exports the key used by the `System.Security.Cryptography.ECCurve` object into an `System.Security.Cryptography.ECParameters` object.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The method cannot obtain curve values.</exception>
  /// <returns>The key and named curve parameters used by the `System.Security.Cryptography.ECCurve` object.</returns>
  public ECParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Imports the specified parameters for an `System.Security.Cryptography.ECCurve` object as a key into the current instance.</summary>
  /// <param name="parameters">The curve's parameters to import.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not validate.</exception>
  /// <exception cref="T:System.NotSupportedException">`parameters` references a curve that cannot be imported.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`parameters` references a curve that is not supported by this platform.</exception>
  public void ImportParameters(ECParameters parameters);
}
