using System.Security.Cryptography;

/// <summary>Represents a specific algorithm within the SHL-DSA family.</summary>
public class SlhDsaAlgorithm {

  /// <summary>Gets the underlying string representation of the algorithm name.</summary>
  /// <returns>The underlying string representation of the algorithm name.</returns>
  public string Name { get; }

  /// <summary>Gets the size of the private key in bytes for this algorithm.</summary>
  /// <returns>The size of the private key in bytes for this algorithm.</returns>
  public int PrivateKeySizeInBytes { get; }

  /// <summary>Gets the size of the public key in bytes for this algorithm.</summary>
  /// <returns>The size of the public key in bytes for this algorithm.</returns>
  public int PublicKeySizeInBytes { get; }

  /// <summary>Gets the size of the signature in bytes for this algorithm.</summary>
  /// <returns>The size of the signature in bytes for this algorithm.</returns>
  public int SignatureSizeInBytes { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHA2-128f algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHA2-128f algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaSha2_128f { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHA2-128s algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHA2-128s algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaSha2_128s { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHA2-192f algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHA2-192f algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaSha2_192f { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHA2-192s algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHA2-192s algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaSha2_192s { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHA2-256f algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHA2-256f algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaSha2_256f { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHA2-256s algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHA2-256s algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaSha2_256s { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-128f algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-128f algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaShake128f { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-128s algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-128s algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaShake128s { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-192f algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-192f algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaShake192f { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-192s algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-192s algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaShake192s { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-256f algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-256f algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaShake256f { get; }

  /// <summary>Gets an SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-256s algorithm.</summary>
  /// <returns>An SLH-DSA algorithm identifier for the SLH-DSA-SHAKE-256s algorithm.</returns>
  public static SlhDsaAlgorithm SlhDsaShake256s { get; }

  /// <summary>Determines whether the specified object is equal to the current object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares two `System.Security.Cryptography.SlhDsaAlgorithm` objects.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.SlhDsaAlgorithm` object.</param>
  /// <returns>`true` if the objects are considered equal; otherwise, `false`.</returns>
  public bool Equals(SlhDsaAlgorithm other);

  /// <summary>Serves as the default hash function.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
