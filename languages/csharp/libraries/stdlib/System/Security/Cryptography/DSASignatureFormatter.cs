using System.Security.Cryptography;

/// <summary>Creates a Digital Signature Algorithm (`System.Security.Cryptography.DSA`) signature.</summary>
public class DSASignatureFormatter : AsymmetricSignatureFormatter {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSASignatureFormatter` class.</summary>
  public DSASignatureFormatter();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSASignatureFormatter` class with the specified key.</summary>
  /// <param name="key">The instance of the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) that holds the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public DSASignatureFormatter(AsymmetricAlgorithm key);

  /// <summary>Creates the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) PKCS #1 signature for the specified data.</summary>
  /// <param name="rgbHash">The data to be signed.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The OID is `null`. -or- The DSA key is `null`.</exception>
  /// <returns>The digital signature for the specified data.</returns>
  public byte[] CreateSignature(byte[] rgbHash);

  /// <summary>Specifies the hash algorithm for the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) signature formatter.</summary>
  /// <param name="strName">The name of the hash algorithm to use for the signature formatter.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The `strName` parameter does not map to the `System.Security.Cryptography.SHA1` hash algorithm.</exception>
  public void SetHashAlgorithm(string strName);

  /// <summary>Specifies the key to be used for the Digital Signature Algorithm (`System.Security.Cryptography.DSA`) signature formatter.</summary>
  /// <param name="key">The instance of `System.Security.Cryptography.DSA` that holds the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void SetKey(AsymmetricAlgorithm key);
}
