using System.Security.Cryptography;

/// <summary>Accesses the managed version of the `System.Security.Cryptography.Rijndael` algorithm. This class cannot be inherited.</summary>
public class RijndaelManaged : Rijndael {

  /// <summary>Gets or sets the block size, in bits, of the cryptographic operation.</summary>
  /// <returns>The block size, in bits, of the cryptographic operation. The default is 128 bits.</returns>
  public int BlockSize { get; set; }

  /// <summary>Gets or sets the feedback size, in bits, of the cryptographic operation for the Cipher Feedback (CFB) and Output Feedback (OFB) cipher modes.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The feedback size is larger than the block size.</exception>
  /// <returns>The feedback size in bits.</returns>
  public int FeedbackSize { get; set; }

  /// <summary>Gets or sets the initialization vector (IV) to use for the symmetric algorithm.</summary>
  /// <returns>The initialization vector (IV) to use for the symmetric algorithm.</returns>
  public byte[] IV { get; set; }

  /// <summary>Gets or sets the secret key used for the symmetric algorithm.</summary>
  /// <returns>The secret key used for the symmetric algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Gets or sets the size, in bits, of the secret key used for the symmetric algorithm.</summary>
  /// <returns>The size, in bits, of the secret key used for the symmetric algorithm. The default is 256 bits.</returns>
  public int KeySize { get; set; }

  /// <summary>Gets the key sizes, in bits, that are supported by the symmetric algorithm.</summary>
  /// <returns>The key sizes, in bits, that are supported by the symmetric algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets or sets the mode for operation of the symmetric algorithm.</summary>
  /// <returns>The mode for operation of the symmetric algorithm. The default is `System.Security.Cryptography.CipherMode.CBC`</returns>
  public CipherMode Mode { get; set; }

  /// <summary>Gets or sets the padding mode used in the symmetric algorithm.</summary>
  /// <returns>The padding mode used in the symmetric algorithm. The default is `System.Security.Cryptography.PaddingMode.PKCS7`.</returns>
  public PaddingMode Padding { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RijndaelManaged` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">This class is not compliant with the FIPS algorithm.</exception>
  public RijndaelManaged();

  /// <summary>Creates a symmetric decryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric decryptor object.</returns>
  public ICryptoTransform CreateDecryptor();

  /// <summary>Creates a symmetric `System.Security.Cryptography.Rijndael` decryptor object with the specified `System.Security.Cryptography.SymmetricAlgorithm.Key` and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to be used for the symmetric algorithm. The key size must be 128, 192, or 256 bits.</param>
  /// <param name="rgbIV">The IV to be used for the symmetric algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rgbKey` parameter is `null`. -or- The `rgbIV` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is not `System.Security.Cryptography.CipherMode.ECB`, `System.Security.Cryptography.CipherMode.CBC`, or `System.Security.Cryptography.CipherMode.CFB`.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.Rijndael` decryptor object.</returns>
  public ICryptoTransform CreateDecryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Creates a symmetric encryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric encryptor object.</returns>
  public ICryptoTransform CreateEncryptor();

  /// <summary>Creates a symmetric `System.Security.Cryptography.Rijndael` encryptor object with the specified `System.Security.Cryptography.SymmetricAlgorithm.Key` and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to be used for the symmetric algorithm. The key size must be 128, 192, or 256 bits.</param>
  /// <param name="rgbIV">The IV to be used for the symmetric algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">The `rgbKey` parameter is `null`. -or- The `rgbIV` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is not `System.Security.Cryptography.CipherMode.ECB`, `System.Security.Cryptography.CipherMode.CBC`, or `System.Security.Cryptography.CipherMode.CFB`.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.Rijndael` encryptor object.</returns>
  public ICryptoTransform CreateEncryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Generates a random initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`) to be used for the algorithm.</summary>
  public void GenerateIV();

  /// <summary>Generates a random `System.Security.Cryptography.SymmetricAlgorithm.Key` to be used for the algorithm.</summary>
  public void GenerateKey();
}
