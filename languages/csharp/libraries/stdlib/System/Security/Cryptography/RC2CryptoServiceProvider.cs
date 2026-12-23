using System.Security.Cryptography;

/// <summary>Defines a wrapper object to access the cryptographic service provider (CSP) implementation of the `System.Security.Cryptography.RC2` algorithm. This class cannot be inherited.</summary>
public class RC2CryptoServiceProvider : RC2 {

  /// <summary>Gets or sets the effective size, in bits, of the secret key used by the `System.Security.Cryptography.RC2` algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The `System.Security.Cryptography.RC2CryptoServiceProvider.EffectiveKeySize` property was set to a value other than the `System.Security.Cryptography.SymmetricAlgorithm.KeySizeValue` property.</exception>
  /// <returns>The effective key size, in bits, used by the `System.Security.Cryptography.RC2` algorithm.</returns>
  public int EffectiveKeySize { get; set; }

  /// <summary>Gets or sets a value that determines whether to create a key with an 11-byte-long, zero-value salt.</summary>
  /// <returns>`true` if the key should be created with an 11-byte-long, zero-value salt; otherwise, `false`. The default is `false`.</returns>
  public bool UseSalt { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RC2CryptoServiceProvider` class.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The cryptographic service provider (CSP) cannot be acquired.</exception>
  /// <exception cref="T:System.InvalidOperationException">A non-compliant FIPS algorithm was found.</exception>
  public RC2CryptoServiceProvider();

  /// <summary>Creates a symmetric `System.Security.Cryptography.RC2` decryptor object with the specified key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An `System.Security.Cryptography.CipherMode.OFB` cipher mode was used. -or- A `System.Security.Cryptography.CipherMode.CFB` cipher mode with a feedback size other than 8 bits was used. -or- An invalid key size was used. -or- The algorithm key size was not available.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.RC2` decryptor object.</returns>
  public ICryptoTransform CreateDecryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Creates a symmetric `System.Security.Cryptography.RC2` encryptor object with the specified key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) and initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`).</summary>
  /// <param name="rgbKey">The secret key to use for the symmetric algorithm.</param>
  /// <param name="rgbIV">The initialization vector to use for the symmetric algorithm.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An `System.Security.Cryptography.CipherMode.OFB` cipher mode was used. -or- A `System.Security.Cryptography.CipherMode.CFB` cipher mode with a feedback size other than 8 bits was used. -or- An invalid key size was used. -or- The algorithm key size was not available.</exception>
  /// <returns>A symmetric `System.Security.Cryptography.RC2` encryptor object.</returns>
  public ICryptoTransform CreateEncryptor(byte[] rgbKey, byte[] rgbIV);

  /// <summary>Generates a random initialization vector (`System.Security.Cryptography.SymmetricAlgorithm.IV`) to use for the algorithm.</summary>
  public void GenerateIV();

  /// <summary>Generates a random key (`System.Security.Cryptography.SymmetricAlgorithm.Key`) to be used for the algorithm.</summary>
  public void GenerateKey();
}
