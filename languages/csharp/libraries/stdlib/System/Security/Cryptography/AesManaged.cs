using System.Security.Cryptography;

/// <summary>Provides a managed implementation of the Advanced Encryption Standard (AES) symmetric algorithm.</summary>
public class AesManaged : Aes {

  /// <summary>Gets or sets the block size, in bits, of the cryptographic operation.</summary>
  /// <returns>The block size, in bits, of the cryptographic operation. The default is 128 bits.</returns>
  public int BlockSize { get; set; }

  /// <summary>Gets or sets the number of bits to use as feedback.</summary>
  /// <returns>The feedback size, in bits.</returns>
  public int FeedbackSize { get; set; }

  /// <summary>Gets or sets the initialization vector (IV) to use for the symmetric algorithm.</summary>
  /// <returns>The initialization vector to use for the symmetric algorithm.</returns>
  public byte[] IV { get; set; }

  /// <summary>Gets or sets the secret key used for the symmetric algorithm.</summary>
  /// <returns>The key for the symmetric algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Gets or sets the size, in bits, of the secret key used for the symmetric algorithm.</summary>
  /// <returns>The size, in bits, of the key used by the symmetric algorithm.</returns>
  public int KeySize { get; set; }

  /// <summary>Gets the block sizes, in bits, that are supported by the symmetric algorithm.</summary>
  /// <returns>The block sizes, in bits, that are supported by the symmetric algorithm.</returns>
  public KeySizes[] LegalBlockSizes { get; }

  /// <summary>Gets the key sizes, in bits, that are supported by the symmetric algorithm.</summary>
  /// <returns>The key sizes, in bits, that are supported by the symmetric algorithm.</returns>
  public KeySizes[] LegalKeySizes { get; }

  /// <summary>Gets or sets the mode for operation of the symmetric algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`System.Security.Cryptography.AesManaged.Mode` is set to `System.Security.Cryptography.CipherMode.CFB` or `System.Security.Cryptography.CipherMode.OFB`.</exception>
  /// <returns>One of the enumeration values that specifies the block cipher mode to use for encryption. The default is `System.Security.Cryptography.CipherMode.CBC`.</returns>
  public CipherMode Mode { get; set; }

  /// <summary>Gets or sets the padding mode used in the symmetric algorithm.</summary>
  /// <returns>One of the enumeration values that specifies the type of padding to apply. The default is `System.Security.Cryptography.PaddingMode.PKCS7`.</returns>
  public PaddingMode Padding { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AesManaged` class.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The Windows security policy setting for FIPS is enabled.</exception>
  /// <exception cref="T:System.InvalidOperationException">This implementation is not part of the Windows Platform FIPS-validated cryptographic algorithms.</exception>
  public AesManaged();

  /// <summary>Creates a symmetric decryptor object using the current key and initialization vector (IV).</summary>
  /// <returns>A symmetric decryptor object.</returns>
  public ICryptoTransform CreateDecryptor();

  /// <summary>Creates a symmetric decryptor object using the specified key and initialization vector (IV).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `iv` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`key` is invalid.</exception>
  /// <returns>A symmetric decryptor object.</returns>
  public ICryptoTransform CreateDecryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Creates a symmetric encryptor object using the current key and initialization vector (IV).</summary>
  /// <returns>A symmetric encryptor object.</returns>
  public ICryptoTransform CreateEncryptor();

  /// <summary>Creates a symmetric encryptor object using the specified key and initialization vector (IV).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `iv` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`key` is invalid.</exception>
  /// <returns>A symmetric encryptor object.</returns>
  public ICryptoTransform CreateEncryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Generates a random initialization vector (IV) to use for the symmetric algorithm.</summary>
  public void GenerateIV();

  /// <summary>Generates a random key to use for the symmetric algorithm.</summary>
  public void GenerateKey();
}
