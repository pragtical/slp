using System.Security.Cryptography;

/// <summary>Defines a wrapper object to access the cryptographic service provider (CSP) version of the `System.Security.Cryptography.TripleDES` algorithm. This class cannot be inherited.</summary>
public class TripleDESCryptoServiceProvider : TripleDES {

  /// <summary>Gets or sets the block size, in bits, of the cryptographic operation.</summary>
  /// <returns>The block size, in bits.</returns>
  public int BlockSize { get; set; }

  /// <summary>Gets or sets the feedback size, in bits, of the cryptographic operation for the Cipher Feedback (CFB) and Output Feedback (OFB) cipher modes.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The feedback size is larger than the block size.</exception>
  /// <returns>The feedback size in bits.</returns>
  public int FeedbackSize { get; set; }

  /// <summary>Gets or sets the initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`) for the symmetric algorithm.</summary>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set the initialization vector to `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An attempt was made to set the initialization vector to an invalid size.</exception>
  /// <returns>The initialization vector.</returns>
  public byte[] IV { get; set; }

  /// <summary>Gets or sets the secret key for the `System.Security.Cryptography.TripleDES` algorithm.</summary>
  /// <returns>The secret key for the `System.Security.Cryptography.TripleDES` algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Gets or sets the size, in bits, of the secret key.</summary>
  /// <returns>The size, in bits, of the key.</returns>
  public int KeySize { get; set; }

  /// <summary>Gets the block sizes, in bits, that are supported by the symmetric algorithm.</summary>
  /// <returns>An array that contains the block sizes supported by the algorithm.</returns>
  public KeySizes[] LegalBlockSizes { get; }

  /// <summary>Gets the key sizes, in bits, that are supported by the symmetric algorithm.</summary>
  /// <returns>An array that contains the key sizes supported by the algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets or sets the mode for operation of the symmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cipher mode is not one of the `System.Security.Cryptography.CipherMode` values.</exception>
  /// <returns>The mode for operation of the symmetric algorithm. The default is `System.Security.Cryptography.CipherMode.CBC`.</returns>
  public CipherMode Mode { get; set; }

  /// <summary>Gets or sets the padding mode used in the symmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The padding mode is not one of the `System.Security.Cryptography.PaddingMode` values.</exception>
  /// <returns>The padding mode used in the symmetric algorithm. The default is `System.Security.Cryptography.PaddingMode.PKCS7`.</returns>
  public PaddingMode Padding { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.TripleDESCryptoServiceProvider` class.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `System.Security.Cryptography.TripleDES` cryptographic service provider is not available.</exception>
  public TripleDESCryptoServiceProvider();

  /// <summary>Creates a symmetric decryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric decryptor object.</returns>
  public ICryptoTransform CreateDecryptor();

  /// <summary>Creates a symmetric `System.Security.Cryptography.TripleDES` decryptor object with the specified key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.OFB`. -or- The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.CFB` and the value of the `System.Security.Cryptography.SymmetricAlgorithm.FeedbackSize` property is not 8. -or- An invalid key size was used. -or- The algorithm key size was not available.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.TripleDES` decryptor object.</returns>
  public ICryptoTransform CreateDecryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Creates a symmetric encryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric encryptor object.</returns>
  public ICryptoTransform CreateEncryptor();

  /// <summary>Creates a symmetric `System.Security.Cryptography.TripleDES` encryptor object with the specified key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm. Note: The initialization vector must be 8 bytes long. If it is longer than 8 bytes, it is truncated and an exception is not thrown. Before you call `System.Security.Cryptography.TripleDESCryptoServiceProvider.CreateEncryptor(System.Byte[],System.Byte[])`, check the length of the initialization vector and throw an exception if it is too long.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.OFB`. -or- The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.CFB` and the value of the `System.Security.Cryptography.SymmetricAlgorithm.FeedbackSize` property is not 8. -or- An invalid key size was used. -or- The algorithm key size was not available.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.TripleDES` encryptor object.</returns>
  public ICryptoTransform CreateEncryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Generates a random initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`) to use for the algorithm.</summary>
  public void GenerateIV();

  /// <summary>Generates a random `System.Security.Cryptography.SymmetricAlgorithm.Key` to be used for the algorithm.</summary>
  public void GenerateKey();
}
