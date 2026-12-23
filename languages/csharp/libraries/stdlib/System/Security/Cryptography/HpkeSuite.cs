using System.Security.Cryptography;

/// <summary>Use `HpkeSuite` from `System.Security.Cryptography.HpkeSuite`.</summary>
public class HpkeSuite {

  /// <summary>Access the `HpkeAead` property `HpkeSuite.AeadAlgorithm`.</summary>
  public HpkeAead AeadAlgorithm { get; }

  /// <summary>Access the `int` property `HpkeSuite.AeadTagSizeInBytes`.</summary>
  public int AeadTagSizeInBytes { get; }

  /// <summary>Access the `int` property `HpkeSuite.DecapsulationKeySizeInBytes`.</summary>
  public int DecapsulationKeySizeInBytes { get; }

  /// <summary>Access the `int` property `HpkeSuite.EncapsulatedSecretSizeInBytes`.</summary>
  public int EncapsulatedSecretSizeInBytes { get; }

  /// <summary>Access the `int` property `HpkeSuite.EncapsulationKeySizeInBytes`.</summary>
  public int EncapsulationKeySizeInBytes { get; }

  /// <summary>Access the `HpkeKdf` property `HpkeSuite.KdfAlgorithm`.</summary>
  public HpkeKdf KdfAlgorithm { get; }

  /// <summary>Access the `HpkeKem` property `HpkeSuite.KemAlgorithm`.</summary>
  public HpkeKem KemAlgorithm { get; }

  /// <summary>Access the `string` property `HpkeSuite.Name`.</summary>
  public string Name { get; }

  /// <summary>Call `new HpkeSuite(kem, kdf, aead)`.</summary>
  public HpkeSuite(HpkeKem kem, HpkeKdf kdf, HpkeAead aead);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(HpkeSuite other);

  /// <summary>Call `GetCiphertextLength(plaintextLength)` to obtain a `int` value.</summary>
  public int GetCiphertextLength(int plaintextLength);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();
}
