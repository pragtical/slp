using System.Security.Cryptography;

/// <summary>Verifies an `System.Security.Cryptography.RSA` PKCS #1 version 1.5 signature.</summary>
public class RSAPKCS1SignatureDeformatter : AsymmetricSignatureDeformatter {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAPKCS1SignatureDeformatter` class.</summary>
  public RSAPKCS1SignatureDeformatter();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAPKCS1SignatureDeformatter` class with the specified key.</summary>
  /// <param name="key">The instance of `System.Security.Cryptography.RSA` that holds the public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public RSAPKCS1SignatureDeformatter(AsymmetricAlgorithm key);

  /// <summary>Sets the hash algorithm to use for verifying the signature.</summary>
  /// <param name="strName">The name of the hash algorithm to use for verifying the signature.</param>
  public void SetHashAlgorithm(string strName);

  /// <summary>Sets the public key to use for verifying the signature.</summary>
  /// <param name="key">The instance of `System.Security.Cryptography.RSA` that holds the public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void SetKey(AsymmetricAlgorithm key);

  /// <summary>Verifies the `System.Security.Cryptography.RSA` PKCS#1 signature for the specified data.</summary>
  /// <param name="rgbHash">The data signed with `rgbSignature`.</param>
  /// <param name="rgbSignature">The signature to be verified for `rgbHash`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The key is `null`. -or- The hash algorithm is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `rgbHash` parameter is `null`. -or- The `rgbSignature` parameter is `null`.</exception>
  /// <returns>`true` if `rgbSignature` matches the signature computed using the specified hash algorithm and key on `rgbHash`; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature);
}
