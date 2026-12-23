using System.Security.Cryptography;

/// <summary>Defines a wrapper object to access the cryptographic service provider (CSP) version of the Data Encryption Standard (`System.Security.Cryptography.DES`) algorithm. This class cannot be inherited.</summary>
public class DESCryptoServiceProvider : DES {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DESCryptoServiceProvider` class.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The Data Encryption Standard (`System.Security.Cryptography.DES`) cryptographic service provider is not available.</exception>
  public DESCryptoServiceProvider();

  /// <summary>Creates a symmetric decryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric decryptor object.</returns>
  public ICryptoTransform CreateDecryptor();

  /// <summary>Creates a symmetric Data Encryption Standard (`System.Security.Cryptography.DES`) decryptor object with the specified key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.OFB`. -or- The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.CFB` and the value of the `System.Security.Cryptography.SymmetricAlgorithm.FeedbackSize` property is not 8. -or- An invalid key size was used. -or- The algorithm key size was not available.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.DES` decryptor object.</returns>
  public ICryptoTransform CreateDecryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Creates a symmetric encryptor object with the current `System.Security.Cryptography.SymmetricAlgorithm.Key` property and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <returns>A symmetric encryptor object.</returns>
  public ICryptoTransform CreateEncryptor();

  /// <summary>Creates a symmetric Data Encryption Standard (`System.Security.Cryptography.DES`) encryptor object with the specified key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.OFB`. -or- The value of the `System.Security.Cryptography.SymmetricAlgorithm.Mode` property is `System.Security.Cryptography.CipherMode.CFB` and the value of the `System.Security.Cryptography.SymmetricAlgorithm.FeedbackSize` property is not 8. -or- An invalid key size was used. -or- The algorithm key size was not available.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.DES` encryptor object.</returns>
  public ICryptoTransform CreateEncryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Generates a random initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`) to use for the algorithm.</summary>
  public void GenerateIV();

  /// <summary>Generates a random key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) to be used for the algorithm.</summary>
  public void GenerateKey();
}
