using System.Security.Cryptography;

/// <summary>Provides an abstract base class that Elliptic Curve Diffie-Hellman (ECDH) algorithm implementations can derive from. This class provides the basic set of operations that all ECDH implementations must support.</summary>
public class ECDiffieHellman : ECAlgorithm {

  /// <summary>Gets the name of the key exchange algorithm.</summary>
  /// <returns>The name of the key exchange algorithm.</returns>
  public string KeyExchangeAlgorithm { get; }

  /// <summary>Gets the public key that is being used by the current Elliptic Curve Diffie-Hellman (ECDH) instance.</summary>
  /// <returns>The public part of the ECDH key pair that is being used by this `System.Security.Cryptography.ECDiffieHellman` instance.</returns>
  public ECDiffieHellmanPublicKey PublicKey { get; }

  /// <summary>Gets the name of the signature algorithm.</summary>
  /// <returns>Always `null`.</returns>
  public string SignatureAlgorithm { get; }

  /// <summary>Creates a new instance of the default implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm.</summary>
  /// <returns>A new instance of the default implementation of this class.</returns>
  public static ECDiffieHellman Create();

  /// <summary>Creates a new instance of the default implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm with a new public/private key-pair generated over the specified curve.</summary>
  /// <param name="curve">The curve to use to generate a new public/private key-pair.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`curve` does not validate.</exception>
  /// <returns>A new instance of the default implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm.</returns>
  public static ECDiffieHellman Create(ECCurve curve);

  /// <summary>Creates a new instance of the default implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm with the key described by the specified `System.Security.Cryptography.ECParameters` object.</summary>
  /// <param name="parameters">The parameters for the elliptic curve cryptography (ECC) algorithm.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not validate.</exception>
  /// <returns>A new instance of the default implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm.</returns>
  public static ECDiffieHellman Create(ECParameters parameters);

  /// <summary>Creates a new instance of the specified implementation of the Elliptic Curve Diffie-Hellman (ECDH) algorithm.</summary>
  /// <param name="algorithm">The name of an implementation of the ECDH algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">The `algorithm` parameter is `null`.</exception>
  /// <returns>A new instance of the specified implementation of this class. If the specified algorithm name does not map to an ECDH implementation, this method returns `null`.</returns>
  public static ECDiffieHellman Create(string algorithm);

  /// <summary>Performs key derivation using a specified hash algorithm.</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key material.</param>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key. -or- The `hashAlgorithm` parameter does not specify a hash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The hash of the shared secret.</returns>
  public byte[] DeriveKeyFromHash(ECDiffieHellmanPublicKey otherPartyPublicKey, HashAlgorithmName hashAlgorithm);

  /// <summary>When implemented in a derived class, performs key derivation using a specified hash algorithm with optional prepended or appended data.</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key material.</param>
  /// <param name="secretPrepend">A value to prepend to the derived secret before hashing.</param>
  /// <param name="secretAppend">A value to append to the derived secret before hashing.</param>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key. -or- The `hashAlgorithm` parameter does not specify a hash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The hash of the shared secret after prepending or appending data as requested.</returns>
  public byte[] DeriveKeyFromHash(ECDiffieHellmanPublicKey otherPartyPublicKey, HashAlgorithmName hashAlgorithm, byte[] secretPrepend, byte[] secretAppend);

  /// <summary>Performs key derivation using a specified HMAC (Hash-based Message Authentication Code) algorithm.</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key material.</param>
  /// <param name="hmacKey">The key for the HMAC.</param>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key. -or- The `hashAlgorithm` parameter does not specify a hash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The HMAC of the shared secret.</returns>
  public byte[] DeriveKeyFromHmac(ECDiffieHellmanPublicKey otherPartyPublicKey, HashAlgorithmName hashAlgorithm, byte[] hmacKey);

  /// <summary>When implemented in a derived class, performs key derivation using a specified HMAC (Hash-based Message Authentication Code) algorithm with optional prepended or appended data.</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="hashAlgorithm">The hash algorithm to use to derive the key material.</param>
  /// <param name="hmacKey">The key for the HMAC.</param>
  /// <param name="secretPrepend">A value to prepend to the derived secret before hashing.</param>
  /// <param name="secretAppend">A value to append to the derived secret before hashing.</param>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key. -or- The `hashAlgorithm` parameter does not specify a hash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The HMAC of the shared secret after prepending or appending data as requested.</returns>
  public byte[] DeriveKeyFromHmac(ECDiffieHellmanPublicKey otherPartyPublicKey, HashAlgorithmName hashAlgorithm, byte[] hmacKey, byte[] secretPrepend, byte[] secretAppend);

  /// <summary>When implemented in a derived class, performs a key derivation on the shared secret.</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The result of the key derivation function, using the shared secret as an input.</returns>
  public byte[] DeriveKeyMaterial(ECDiffieHellmanPublicKey otherPartyPublicKey);

  /// <summary>When implemented in a derived class, performs key derivation using the TLS (Transport Layer Security) 1.1 PRF (Pseudo-Random Function).</summary>
  /// <param name="otherPartyPublicKey">The other party's public key.</param>
  /// <param name="prfLabel">The ASCII-encoded PRF label.</param>
  /// <param name="prfSeed">The 64-byte PRF seed.</param>
  /// <exception cref="T:System.NotImplementedException">A derived class must override this method.</exception>
  /// <exception cref="T:System.ArgumentException">The curve used by `otherPartyPublicKey` has a different size than the curve from this key.</exception>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey`, `prfLabel` or `prfSeed` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`prfSeed` is not exactly 64 bytes in length. -or- The curve used by `otherPartyPublicKey` is different than the curve from this key. -or- This instance represents only a public key.</exception>
  /// <returns>The first 48 bytes from the TLS 1.1 PRF, using the shared secret as the key.</returns>
  public byte[] DeriveKeyTls(ECDiffieHellmanPublicKey otherPartyPublicKey, byte[] prfLabel, byte[] prfSeed);

  /// <summary>Derive raw key material.</summary>
  /// <param name="otherPartyPublicKey">The public key of the party with which to derive a mutual secret.</param>
  /// <exception cref="T:System.ArgumentNullException">`otherPartyPublicKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`otherPartyPublicKey` is over a different curve than this key.</exception>
  /// <exception cref="T:System.NotImplementedException">A derived implementation has not provided an implementation of the method.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not support raw key agreement.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The raw key agreement.</returns>
  public byte[] DeriveRawSecretAgreement(ECDiffieHellmanPublicKey otherPartyPublicKey);

  /// <summary>This method throws in all cases.</summary>
  /// <param name="xmlString">The XML string to use to reconstruct the `System.Security.Cryptography.AsymmetricAlgorithm` object.</param>
  /// <exception cref="T:System.NotImplementedException">In all cases.</exception>
  public void FromXmlString(string xmlString);

  /// <summary>This method throws in all cases.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.NotImplementedException">In all cases.</exception>
  /// <returns>This method does not return a value.</returns>
  public string ToXmlString(bool includePrivateParameters);
}
