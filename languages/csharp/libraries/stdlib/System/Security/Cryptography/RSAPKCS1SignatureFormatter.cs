using System.Security.Cryptography;

/// <summary>Creates an `System.Security.Cryptography.RSA` PKCS #1 version 1.5 signature.</summary>
public class RSAPKCS1SignatureFormatter : AsymmetricSignatureFormatter {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAPKCS1SignatureFormatter` class.</summary>
  public RSAPKCS1SignatureFormatter();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAPKCS1SignatureFormatter` class with the specified key.</summary>
  /// <param name="key">The instance of the `System.Security.Cryptography.RSA` algorithm that holds the private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public RSAPKCS1SignatureFormatter(AsymmetricAlgorithm key);

  /// <summary>Creates the `System.Security.Cryptography.RSA` PKCS #1 signature for the specified data.</summary>
  /// <param name="rgbHash">The data to be signed.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The key is `null`. -or- The hash algorithm is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `rgbHash` parameter is `null`.</exception>
  /// <returns>The digital signature for `rgbHash`.</returns>
  public byte[] CreateSignature(byte[] rgbHash);

  /// <summary>Sets the hash algorithm to use for creating the signature.</summary>
  /// <param name="strName">The name of the hash algorithm to use for creating the signature.</param>
  public void SetHashAlgorithm(string strName);

  /// <summary>Sets the private key to use for creating the signature.</summary>
  /// <param name="key">The instance of the `System.Security.Cryptography.RSA` algorithm that holds the private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void SetKey(AsymmetricAlgorithm key);
}
