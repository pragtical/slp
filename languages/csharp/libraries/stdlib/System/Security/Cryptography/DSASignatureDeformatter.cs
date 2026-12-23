using System.Security.Cryptography;

/// <summary>Verifies a Digital Signature Algorithm (`System.Security.Cryptography.DSA`) PKCS#1 v1.5 signature.</summary>
public class DSASignatureDeformatter : AsymmetricSignatureDeformatter {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSASignatureDeformatter` class.</summary>
  public DSASignatureDeformatter();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSASignatureDeformatter` class with the specified key.</summary>
  /// <param name="key">The instance of Digital Signature Algorithm (`System.Security.Cryptography.DSA`) that holds the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public DSASignatureDeformatter(AsymmetricAlgorithm key);

  /// <summary>Specifies the hash algorithm for the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) signature deformatter.</summary>
  /// <param name="strName">The name of the hash algorithm to use for the signature deformatter.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The `strName` parameter does not map to the `System.Security.Cryptography.SHA1` hash algorithm.</exception>
  public void SetHashAlgorithm(string strName);

  /// <summary>Specifies the key to be used for the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) signature deformatter.</summary>
  /// <param name="key">The instance of `System.Security.Cryptography.DSA` that holds the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void SetKey(AsymmetricAlgorithm key);

  /// <summary>Verifies the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) signature on the data.</summary>
  /// <param name="rgbHash">The data signed with `rgbSignature`.</param>
  /// <param name="rgbSignature">The signature to be verified for `rgbHash`.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` is `null`. -or- `rgbSignature` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The DSA key is missing.</exception>
  /// <returns>`true` if the signature is valid for the data; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature);
}
