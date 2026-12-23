using System.Security.Cryptography;

/// <summary>Encapsulates the name of an encryption algorithm.</summary>
public class CngAlgorithm {

  /// <summary>Gets the algorithm name that the current `System.Security.Cryptography.CngAlgorithm` object specifies.</summary>
  /// <returns>The embedded algorithm name.</returns>
  public string Algorithm { get; }

  /// <summary>Access the `CngAlgorithm` property `CngAlgorithm.CompositeMLDsa`.</summary>
  public static CngAlgorithm CompositeMLDsa { get; }

  /// <summary>Access the `CngAlgorithm` property `CngAlgorithm.CompositeMLKem`.</summary>
  public static CngAlgorithm CompositeMLKem { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Diffie-Hellman (ECDH) key exchange algorithm whose curve is described via a key property.</summary>
  /// <returns>An object that specifies an ECDH key exchange algorithm whose curve is described via a key property.</returns>
  public static CngAlgorithm ECDiffieHellman { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Diffie-Hellman (ECDH) key exchange algorithm that uses the P-256 curve.</summary>
  /// <returns>An object that specifies an ECDH algorithm that uses the P-256 curve.</returns>
  public static CngAlgorithm ECDiffieHellmanP256 { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Diffie-Hellman (ECDH) key exchange algorithm that uses the P-384 curve.</summary>
  /// <returns>An object that specifies an ECDH algorithm that uses the P-384 curve.</returns>
  public static CngAlgorithm ECDiffieHellmanP384 { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Diffie-Hellman (ECDH) key exchange algorithm that uses the P-521 curve.</summary>
  /// <returns>An object that specifies an ECDH algorithm that uses the P-521 curve.</returns>
  public static CngAlgorithm ECDiffieHellmanP521 { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Digital Signature Algorithm (ECDSA) whose curve is described via a key property.</summary>
  /// <returns>An object that specifies an ECDSA whose curve is described via a key property.</returns>
  public static CngAlgorithm ECDsa { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Digital Signature Algorithm (ECDSA) that uses the P-256 curve.</summary>
  /// <returns>An object that specifies an ECDSA algorithm that uses the P-256 curve.</returns>
  public static CngAlgorithm ECDsaP256 { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Digital Signature Algorithm (ECDSA) that uses the P-384 curve.</summary>
  /// <returns>An object that specifies an ECDSA algorithm that uses the P-384 curve.</returns>
  public static CngAlgorithm ECDsaP384 { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies an Elliptic Curve Digital Signature Algorithm (ECDSA) that uses the P-521 curve.</summary>
  /// <returns>An object that specifies an ECDSA algorithm that uses the P-521 curve.</returns>
  public static CngAlgorithm ECDsaP521 { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Message Digest 5 (MD5) hash algorithm.</summary>
  /// <returns>An object that specifies the MD5 algorithm.</returns>
  public static CngAlgorithm MD5 { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Module-Lattice-Based Digital Signature Algorithm (ML-DSA).</summary>
  /// <returns>A new `System.Security.Cryptography.CngAlgorithm` object that specifies the Module-Lattice-Based Digital Signature Algorithm (ML-DSA).</returns>
  public static CngAlgorithm MLDsa { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM).</summary>
  /// <returns>A new `System.Security.Cryptography.CngAlgorithm` object that specifies the Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM).</returns>
  public static CngAlgorithm MLKem { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the RSA hash algorithm.</summary>
  /// <returns>An object that specifies the RSA algorithm.</returns>
  public static CngAlgorithm Rsa { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Secure Hash Algorithm 1 (SHA-1) algorithm.</summary>
  /// <returns>An object that specifies the SHA-1 algorithm.</returns>
  public static CngAlgorithm Sha1 { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Secure Hash Algorithm 256 (SHA-256) algorithm.</summary>
  /// <returns>An object that specifies the SHA-256 algorithm.</returns>
  public static CngAlgorithm Sha256 { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Secure Hash Algorithm 384 (SHA-384) algorithm.</summary>
  /// <returns>An object that specifies the SHA-384 algorithm.</returns>
  public static CngAlgorithm Sha384 { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Secure Hash Algorithm 512 (SHA-512) algorithm.</summary>
  /// <returns>An object that specifies the SHA-512 algorithm.</returns>
  public static CngAlgorithm Sha512 { get; }

  /// <summary>Gets a new `System.Security.Cryptography.CngAlgorithm` object that specifies the Stateless Hash-Based Digital Signature Algorithm (SLH-DSA).</summary>
  /// <returns>A new `System.Security.Cryptography.CngAlgorithm` object that specifies the Stateless Hash-Based Digital Signature Algorithm (SLH-DSA).</returns>
  public static CngAlgorithm SlhDsa { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CngAlgorithm` class.</summary>
  /// <param name="algorithm">The name of the algorithm to initialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `algorithm` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `algorithm` parameter length is 0 (zero).</exception>
  public CngAlgorithm(string algorithm);

  /// <summary>Compares the specified object to the current `System.Security.Cryptography.CngAlgorithm` object.</summary>
  /// <param name="obj">An object to be compared to the current `System.Security.Cryptography.CngAlgorithm` object.</param>
  /// <returns>`true` if the `obj` parameter is a `System.Security.Cryptography.CngAlgorithm` that specifies the same algorithm as the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares the specified `System.Security.Cryptography.CngAlgorithm` object to the current `System.Security.Cryptography.CngAlgorithm` object.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.CngAlgorithm` object.</param>
  /// <returns>`true` if the `other` parameter specifies the same algorithm as the current object; otherwise, `false`.</returns>
  public bool Equals(CngAlgorithm other);

  /// <summary>Generates a hash value for the algorithm name that is embedded in the current `System.Security.Cryptography.CngAlgorithm` object.</summary>
  /// <returns>The hash value of the embedded algorithm name.</returns>
  public int GetHashCode();

  /// <summary>Gets the name of the algorithm that the current `System.Security.Cryptography.CngAlgorithm` object specifies.</summary>
  /// <returns>The embedded algorithm name.</returns>
  public string ToString();
}
