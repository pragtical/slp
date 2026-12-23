using System.Security.Cryptography;

/// <summary>Represents a composite ML-DSA algorithm identifier, combining ML-DSA with a traditional algorithm.</summary>
public class CompositeMLDsaAlgorithm {

  /// <summary>Gets the maximum signature size in bytes for the composite algorithm.</summary>
  /// <returns>The maximum signature size in bytes for the composite algorithm.</returns>
  public int MaxSignatureSizeInBytes { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-44 and ECDSA P-256 with SHA256 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-44 and ECDSA P-256 with SHA256 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa44WithECDsaP256 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-44 and Ed25519 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-44 and Ed25519 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa44WithEd25519 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-44 and 2048-bit RSASSA-PKCS1-v1_5 with SHA256 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-44 and 2048-bit RSASSA-PKCS1-v1_5 with SHA256 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa44WithRSA2048Pkcs15 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-44 and 2048-bit RSASSA-PSS with SHA256 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-44 and 2048-bit RSASSA-PSS with SHA256 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa44WithRSA2048Pss { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and ECDSA BrainpoolP256r1 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and ECDSA BrainpoolP256r1 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithECDsaBrainpoolP256r1 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and ECDSA P-256 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and ECDSA P-256 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithECDsaP256 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and ECDSA P-384 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and ECDSA P-384 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithECDsaP384 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and Ed25519 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and Ed25519 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithEd25519 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and 3072-bit RSASSA-PKCS1-v1_5 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and 3072-bit RSASSA-PKCS1-v1_5 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithRSA3072Pkcs15 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and 3072-bit RSASSA-PSS with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and 3072-bit RSASSA-PSS with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithRSA3072Pss { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and 4096-bit RSASSA-PKCS1-v1_5 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and 4096-bit RSASSA-PKCS1-v1_5 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithRSA4096Pkcs15 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-65 and 4096-bit RSASSA-PSS with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 and 4096-bit RSASSA-PSS with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa65WithRSA4096Pss { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-87 and ECDSA BrainpoolP384r1 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-87 and ECDSA BrainpoolP384r1 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa87WithECDsaBrainpoolP384r1 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-87 and ECDSA P-384 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-87 and ECDSA P-384 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa87WithECDsaP384 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-87 and ECDSA P-521 with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-87 and ECDSA P-521 with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa87WithECDsaP521 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-87 and Ed448 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-87 and Ed448 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa87WithEd448 { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-87 and 3072-bit RSASSA-PSS with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-87 and 3072-bit RSASSA-PSS with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa87WithRSA3072Pss { get; }

  /// <summary>Gets a Composite ML-DSA algorithm identifier for the ML-DSA-87 and 4096-bit RSASSA-PSS with SHA512 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-87 and 4096-bit RSASSA-PSS with SHA512 algorithm.</returns>
  public static CompositeMLDsaAlgorithm MLDsa87WithRSA4096Pss { get; }

  /// <summary>Gets the name of the algorithm.</summary>
  /// <returns>A string representing the algorithm name.</returns>
  public string Name { get; }

  /// <summary>Determines whether the specified object is equal to the current object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares two `System.Security.Cryptography.CompositeMLDsaAlgorithm` objects.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.CompositeMLDsaAlgorithm` object.</param>
  /// <returns>`true` if the objects are considered equal; otherwise, `false`.</returns>
  public bool Equals(CompositeMLDsaAlgorithm other);

  /// <summary>Serves as the default hash function.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
