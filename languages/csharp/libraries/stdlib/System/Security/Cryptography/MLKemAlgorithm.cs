using System.Security.Cryptography;

/// <summary>Represents a specific algorithm within the ML-KEM family.</summary>
public class MLKemAlgorithm {

  /// <summary>Gets the size of the ciphertext for the algorithm, in bytes.</summary>
  /// <returns>The size of the ciphertext for the algorithm, in bytes.</returns>
  public int CiphertextSizeInBytes { get; }

  /// <summary>Gets the size of the decapsulation key for the algorithm, in bytes.</summary>
  /// <returns>The size of the decapsulation key for the algorithm, in bytes.</returns>
  public int DecapsulationKeySizeInBytes { get; }

  /// <summary>Gets the size of the encapsulation key for the algorithm, in bytes.</summary>
  /// <returns>The size of the encapsulation key for the algorithm, in bytes.</returns>
  public int EncapsulationKeySizeInBytes { get; }

  /// <summary>Gets an ML-KEM algorithm identifier for the ML-KEM-1024 algorithm.</summary>
  /// <returns>An ML-KEM algorithm identifier for the ML-KEM-1024 algorithm.</returns>
  public static MLKemAlgorithm MLKem1024 { get; }

  /// <summary>Gets an ML-KEM algorithm identifier for the ML-KEM-512 algorithm.</summary>
  /// <returns>An ML-KEM algorithm identifier for the ML-KEM-512 algorithm.</returns>
  public static MLKemAlgorithm MLKem512 { get; }

  /// <summary>Gets an ML-KEM algorithm identifier for the ML-KEM-768 algorithm.</summary>
  /// <returns>An ML-KEM algorithm identifier for the ML-KEM-768 algorithm.</returns>
  public static MLKemAlgorithm MLKem768 { get; }

  /// <summary>Gets the name of the algorithm.</summary>
  /// <returns>The algorithm name.</returns>
  public string Name { get; }

  /// <summary>Gets the size of the private seed for the algorithm, in bytes.</summary>
  /// <returns>The size of the private seed for the algorithm, in bytes.</returns>
  public int PrivateSeedSizeInBytes { get; }

  /// <summary>Gets the size of the shared secret for the algorithm, in bytes.</summary>
  /// <returns>The size of the shared secret for the algorithm, in bytes.</returns>
  public int SharedSecretSizeInBytes { get; }

  /// <summary>Determines whether the specified object is equal to the current object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares two `System.Security.Cryptography.MLKemAlgorithm` objects.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.MLKemAlgorithm` object.</param>
  /// <returns>`true` if the objects are considered equal; otherwise, `false`.</returns>
  public bool Equals(MLKemAlgorithm other);

  /// <summary>Serves as the default hash function.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
