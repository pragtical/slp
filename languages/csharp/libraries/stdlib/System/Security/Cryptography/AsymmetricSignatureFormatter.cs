using System.Security.Cryptography;

/// <summary>Represents the base class from which all implementations of asymmetric signature formatters derive.</summary>
public class AsymmetricSignatureFormatter {

  /// <summary>When overridden in a derived class, creates the signature for the specified data.</summary>
  /// <param name="rgbHash">The data to be signed.</param>
  /// <returns>The digital signature for the `rgbHash` parameter.</returns>
  public byte[] CreateSignature(byte[] rgbHash);

  /// <summary>Creates the signature from the specified hash value.</summary>
  /// <param name="hash">The hash algorithm to use to create the signature.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hash` parameter is `null`.</exception>
  /// <returns>The signature for the specified hash value.</returns>
  public byte[] CreateSignature(HashAlgorithm hash);

  /// <summary>When overridden in a derived class, sets the hash algorithm to use for creating the signature.</summary>
  /// <param name="strName">The name of the hash algorithm to use for creating the signature.</param>
  public void SetHashAlgorithm(string strName);

  /// <summary>When overridden in a derived class, sets the asymmetric algorithm to use to create the signature.</summary>
  /// <param name="key">The instance of the implementation of `System.Security.Cryptography.AsymmetricAlgorithm` to use to create the signature.</param>
  public void SetKey(AsymmetricAlgorithm key);
}
