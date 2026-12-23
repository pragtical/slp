using System.Security.Cryptography;

/// <summary>Provides a Cryptography Next Generation (CNG) implementation of the Triple Data Encryption Standard (3DES) algorithm.</summary>
public class TripleDESCng : TripleDES {

  /// <summary>Gets or sets the key for the `System.Security.Cryptography.TripleDESCng` algorithm.</summary>
  /// <returns>The key for the `System.Security.Cryptography.TripleDESCng` algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Gets or sets the size, in bits, of the secret key used by the `System.Security.Cryptography.TripleDESCng` algorithm.</summary>
  /// <returns>The size, in bits, of the secret key used by the `System.Security.Cryptography.TripleDESCng` algorithm.</returns>
  public int KeySize { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.TripleDESCng` class with an ephemeral key.</summary>
  public TripleDESCng();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.TripleDESCng` class with the specified key name, which represents an existing persisted 3DES key.</summary>
  /// <param name="keyName">The name of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  public TripleDESCng(string keyName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.TripleDESCng` class with the specified key name, which represents an existing persisted 3DES key, and the specified key storage provider (KSP).</summary>
  /// <param name="keyName">The name of the key.</param>
  /// <param name="provider">The KSP that contains the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` is `null`. -or- `provider` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  public TripleDESCng(string keyName, CngProvider provider);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.TripleDESCng` class with the specified key name, which represents an existing persisted 3DES key, the specified key storage provider (KSP) and key open options.</summary>
  /// <param name="keyName">The name of the key.</param>
  /// <param name="provider">The KSP that contains the key.</param>
  /// <param name="openOptions">A bitwise combination of the enumeration values that specify options for opening the key, such as where the key is opened from (machine or user storage) and whether to suppress UI prompting.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` is `null`. -or- `provider` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  public TripleDESCng(string keyName, CngProvider provider, CngKeyOpenOptions openOptions);

  /// <summary>Creates a symmetric 3DES decryptor object with the current key and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">.NET 6 and later: CFB64 mode is selected and the key is persisted.</exception>
  /// <returns>A symmetric 3DES decryptor object.</returns>
  public ICryptoTransform CreateDecryptor();

  /// <summary>Creates a symmetric 3DES decryptor object with the specified key and initialization vector (IV).</summary>
  /// <param name="rgbKey">The secret key to use for the 3DES algorithm. The key size must be 192 bits.</param>
  /// <param name="rgbIV">The initialization vector to use for the 3DES algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`rgbKey` is not a valid size for this algorithm. -or- `rgbIV` size does not match the block size for this algorithm.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rgbKey` is a known weak key for this algorithm and cannot be used. -or- `rgbIV` is `null`.</exception>
  /// <returns>A symmetric 3DES decryptor object.</returns>
  public ICryptoTransform CreateDecryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Creates a symmetric 3DES encryptor object using the current key and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">.NET 6 and later: CFB64 mode is selected and the key is persisted.</exception>
  /// <returns>A symmetric 3DES encryptor object.</returns>
  public ICryptoTransform CreateEncryptor();

  /// <summary>Creates a symmetric 3DES encryptor object with the specified key and initialization vector (IV).</summary>
  /// <param name="rgbKey">The secret key to use for the 3DES algorithm. The key size must be 192 bits.</param>
  /// <param name="rgbIV">The initialization vector to use for the 3DES algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbKey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`rgbKey` is not a valid size for this algorithm. -or- `rgbIV` size does not match the block size for this algorithm.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`rgbKey` is a known weak key for this algorithm and cannot be used. -or- `rgbIV` is `null`.</exception>
  /// <returns>A symmetric 3DES encryptor object.</returns>
  public ICryptoTransform CreateEncryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Generates a random initialization vector (IV) to use for the 3DES algorithm.</summary>
  public void GenerateIV();

  /// <summary>Generates a random key to use for the 3DES algorithm.</summary>
  public void GenerateKey();
}
