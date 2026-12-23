using System.Security.Cryptography;

/// <summary>Represents a specific algorithm within the ML-DSA family.</summary>
public class MLDsaAlgorithm {

  /// <summary>Gets an ML-DSA algorithm identifier for the ML-DSA-44 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-44 algorithm.</returns>
  public static MLDsaAlgorithm MLDsa44 { get; }

  /// <summary>Gets an ML-DSA algorithm identifier for the ML-DSA-65 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-65 algorithm.</returns>
  public static MLDsaAlgorithm MLDsa65 { get; }

  /// <summary>Gets an ML-DSA algorithm identifier for the ML-DSA-87 algorithm.</summary>
  /// <returns>An ML-DSA algorithm identifier for the ML-DSA-87 algorithm.</returns>
  public static MLDsaAlgorithm MLDsa87 { get; }

  /// <summary>Gets the size, in bytes, of the mu (μ) value for the current ML-DSA algorithm.</summary>
  /// <returns>The size, in bytes, of the mu (μ) value for the current ML-DSA algorithm.</returns>
  public int MuSizeInBytes { get; }

  /// <summary>Gets the underlying string representation of the algorithm name.</summary>
  /// <returns>The underlying string representation of the algorithm name.</returns>
  public string Name { get; }

  /// <summary>Gets the size, in bytes, of the ML-DSA private key for the current ML-DSA algorithm.</summary>
  /// <returns>The size, in bytes, of the ML-DSA private key for the current ML-DSA algorithm.</returns>
  public int PrivateKeySizeInBytes { get; }

  /// <summary>Gets the size, in bytes, of the ML-DSA private seed for the current ML-DSA algorithm.</summary>
  /// <returns>The size, in bytes, of the ML-DSA private seed for the current ML-DSA algorithm.</returns>
  public int PrivateSeedSizeInBytes { get; }

  /// <summary>Gets the size of the ML-DSA public key for the current ML-DSA algorithm.</summary>
  /// <returns>The size, in bytes, of the ML-DSA public key for the current ML-DSA algorithm.</returns>
  public int PublicKeySizeInBytes { get; }

  /// <summary>Gets the size, in bytes, of the signature for the current ML-DSA algorithm.</summary>
  /// <returns>The size, in bytes, of the signature for the current ML-DSA algorithm.</returns>
  public int SignatureSizeInBytes { get; }

  /// <summary>Determines whether the specified object is equal to the current object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares two `System.Security.Cryptography.MLDsaAlgorithm` objects.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.MLDsaAlgorithm` object.</param>
  /// <returns>`true` if the objects are considered equal; otherwise, `false`.</returns>
  public bool Equals(MLDsaAlgorithm other);

  /// <summary>Serves as the default hash function.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
