using System.Security.Cryptography;

/// <summary>Encapsulates the name of an encryption algorithm group.</summary>
public class CngAlgorithmGroup {

  /// <summary>Gets the name of the algorithm group that the current `System.Security.Cryptography.CngAlgorithm` object specifies.</summary>
  /// <returns>The embedded algorithm group name.</returns>
  public string AlgorithmGroup { get; }

  /// <summary>Access the `CngAlgorithmGroup` property `CngAlgorithmGroup.CompositeMLDsa`.</summary>
  public static CngAlgorithmGroup CompositeMLDsa { get; }

  /// <summary>Access the `CngAlgorithmGroup` property `CngAlgorithmGroup.CompositeMLKem`.</summary>
  public static CngAlgorithmGroup CompositeMLKem { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Diffie-Hellman family of algorithms.</summary>
  /// <returns>An object that specifies the Diffie-Hellman family of algorithms.</returns>
  public static CngAlgorithmGroup DiffieHellman { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Digital Signature Algorithm (DSA) family of algorithms.</summary>
  /// <returns>An object that specifies the DSA family of algorithms.</returns>
  public static CngAlgorithmGroup Dsa { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Elliptic Curve Diffie-Hellman (ECDH) family of algorithms.</summary>
  /// <returns>An object that specifies the ECDH family of algorithms.</returns>
  public static CngAlgorithmGroup ECDiffieHellman { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Elliptic Curve Digital Signature Algorithm (ECDSA) family of algorithms.</summary>
  /// <returns>An object that specifies the ECDSA family of algorithms.</returns>
  public static CngAlgorithmGroup ECDsa { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Module-Lattice-Based Digital Signature Algorithm (ML-DSA) family of algorithms.</summary>
  /// <returns>An object that specifies the ML-DSA family of algorithms.</returns>
  public static CngAlgorithmGroup MLDsa { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Module-Lattice-Based Key-Encapsulation Mechanism (ML-KEM) family of algorithms.</summary>
  /// <returns>An object that specifies the ML-KEM family of algorithms.</returns>
  public static CngAlgorithmGroup MLKem { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Rivest-Shamir-Adleman (RSA) family of algorithms.</summary>
  /// <returns>An object that specifies the RSA family of algorithms.</returns>
  public static CngAlgorithmGroup Rsa { get; }

  /// <summary>Gets a `System.Security.Cryptography.CngAlgorithmGroup` object that specifies the Stateless Hash-Based Digital Signature Algorithm (SLH-DSA) family of algorithms.</summary>
  /// <returns>An object that specifies the SLH-DSA family of algorithms.</returns>
  public static CngAlgorithmGroup SlhDsa { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CngAlgorithmGroup` class.</summary>
  /// <param name="algorithmGroup">The name of the algorithm group to initialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `algorithmGroup` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `algorithmGroup` parameter length is 0 (zero).</exception>
  public CngAlgorithmGroup(string algorithmGroup);

  /// <summary>Compares the specified object to the current `System.Security.Cryptography.CngAlgorithmGroup` object.</summary>
  /// <param name="obj">An object to be compared to the current `System.Security.Cryptography.CngAlgorithmGroup` object.</param>
  /// <returns>`true` if the `obj` parameter is a `System.Security.Cryptography.CngAlgorithmGroup` that specifies the same algorithm group as the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares the specified `System.Security.Cryptography.CngAlgorithmGroup` object to the current `System.Security.Cryptography.CngAlgorithmGroup` object.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.CngAlgorithmGroup` object.</param>
  /// <returns>`true` if the `other` parameter specifies the same algorithm group as the current object; otherwise, `false`.</returns>
  public bool Equals(CngAlgorithmGroup other);

  /// <summary>Generates a hash value for the algorithm group name that is embedded in the current `System.Security.Cryptography.CngAlgorithmGroup` object.</summary>
  /// <returns>The hash value of the embedded algorithm group name.</returns>
  public int GetHashCode();

  /// <summary>Gets the name of the algorithm group that the current `System.Security.Cryptography.CngAlgorithm` object specifies.</summary>
  /// <returns>The embedded algorithm group name.</returns>
  public string ToString();
}
