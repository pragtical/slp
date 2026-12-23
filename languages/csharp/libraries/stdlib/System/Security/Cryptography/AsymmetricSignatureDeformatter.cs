using System.Security.Cryptography;

/// <summary>Represents the abstract base class from which all implementations of asymmetric signature deformatters derive.</summary>
public class AsymmetricSignatureDeformatter {

  /// <summary>When overridden in a derived class, sets the hash algorithm to use for verifying the signature.</summary>
  /// <param name="strName">The name of the hash algorithm to use for verifying the signature.</param>
  public void SetHashAlgorithm(string strName);

  /// <summary>When overridden in a derived class, sets the public key to use for verifying the signature.</summary>
  /// <param name="key">The instance of an implementation of `System.Security.Cryptography.AsymmetricAlgorithm` that holds the public key.</param>
  public void SetKey(AsymmetricAlgorithm key);

  /// <summary>When overridden in a derived class, verifies the signature for the specified data.</summary>
  /// <param name="rgbHash">The data signed with `rgbSignature`.</param>
  /// <param name="rgbSignature">The signature to be verified for `rgbHash`.</param>
  /// <returns>`true` if `rgbSignature` matches the signature computed using the specified hash algorithm and key on `rgbHash`; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature);

  /// <summary>Verifies the signature from the specified hash value.</summary>
  /// <param name="hash">The hash algorithm to use to verify the signature.</param>
  /// <param name="rgbSignature">The signature to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hash` parameter is `null`.</exception>
  /// <returns>`true` if the signature is valid for the hash; otherwise, `false`.</returns>
  public bool VerifySignature(HashAlgorithm hash, byte[] rgbSignature);
}
