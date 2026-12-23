using System.Security.Cryptography;

/// <summary>Provides an implementation of the Elliptic Curve Digital Signature Algorithm (ECDSA) backed by OpenSSL.</summary>
public class ECDsaOpenSsl : ECDsa {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaOpenSsl` class.</summary>
  public ECDsaOpenSsl();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaOpenSsl` class with a specified target key size.</summary>
  /// <param name="keySize">The size of the key. Valid key sizes are 256, 384, and 521 bits.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`keySize` specifies an invalid length.</exception>
  public ECDsaOpenSsl(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaOpenSsl` class from an existing OpenSSL key represented as an `EC_KEY*`.</summary>
  /// <param name="handle">The OpenSSL `EC_KEY*` value to use as the key.</param>
  /// <exception cref="T:System.ArgumentException">`handle` is `System.IntPtr.Zero`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`handle` is not a valid `EC_KEY*`.</exception>
  public ECDsaOpenSsl(IntPtr handle);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaOpenSsl` class and generates a new key on the specified curve.</summary>
  /// <param name="curve">The curve used to generate an ephemeral public/private key pair.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`curve` does not validate.</exception>
  /// <exception cref="T:System.ArgumentNullException">`curve` is `null`.</exception>
  public ECDsaOpenSsl(ECCurve curve);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ECDsaOpenSsl` class from an existing OpenSSL key represented as an `EVP_PKEY*`.</summary>
  /// <param name="pkeyHandle">The OpenSSL `EVP_PKEY*` value to use as the key, represented as a `System.Security.Cryptography.SafeEvpPKeyHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`pkeyHandle` represents an invalid handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkeyHandle` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkeyHandle` does not represent a elliptic curve (EC) key.</exception>
  public ECDsaOpenSsl(SafeEvpPKeyHandle pkeyHandle);

  /// <summary>Gets a `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</summary>
  /// <returns>A `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</returns>
  public SafeEvpPKeyHandle DuplicateKeyHandle();

  /// <summary>Generates a digital signature for the specified hash value.</summary>
  /// <param name="hash">The hash value of the data that is being signed.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hash` parameter is `null`.</exception>
  /// <returns>A digital signature for the specified hash value.</returns>
  public byte[] SignHash(byte[] hash);

  /// <summary>Verifies that a digital signature is appropriate for the current key and provided data hash.</summary>
  /// <param name="hash">The hash value of the data to be verified.</param>
  /// <param name="signature">The digital signature of the data to be verified against the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`hash` or `signature` is `null`.</exception>
  /// <returns>`true` if the signature is valid; otherwise, `false`.</returns>
  public bool VerifyHash(byte[] hash, byte[] signature);
}
