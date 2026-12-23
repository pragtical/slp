using System.Security.Cryptography;

/// <summary>Represents parameters to be used for Password-Based Encryption (PBE).</summary>
public class PbeParameters {

  /// <summary>Gets the algorithm to use when encrypting data.</summary>
  /// <returns>The algorithm to use when encrypting data.</returns>
  public PbeEncryptionAlgorithm EncryptionAlgorithm { get; }

  /// <summary>Gets the name of the hash algorithm to use with the Key Derivation Function (KDF) to turn a password into an encryption key.</summary>
  /// <returns>The name of the hash algorithm to use with the Key Derivation Function (KDF) to turn a password into an encryption key.</returns>
  public HashAlgorithmName HashAlgorithm { get; }

  /// <summary>Gets the iteration count to provide to the Key Derivation Function (KDF) to turn a password into an encryption key.</summary>
  /// <returns>The iteration count to provide to the Key Derivation Function (KDF) to turn a password into an encryption key.</returns>
  public int IterationCount { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.PbeParameters` class.</summary>
  /// <param name="encryptionAlgorithm">The algorithm to use when encrypting data.</param>
  /// <param name="hashAlgorithm">The name of a hash algorithm to use with the Key Derivation Function (KDF) to turn a password into an encryption key.</param>
  /// <param name="iterationCount">The iteration count to provide to the Key Derivation Function (KDF) to turn a password into an encryption key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`iterationCount` is less than 1.</exception>
  public PbeParameters(PbeEncryptionAlgorithm encryptionAlgorithm, HashAlgorithmName hashAlgorithm, int iterationCount);
}
