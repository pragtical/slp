using System.Security.Cryptography;

/// <summary>Decrypts the PKCS #1 key exchange data.</summary>
public class RSAPKCS1KeyExchangeDeformatter : AsymmetricKeyExchangeDeformatter {

  /// <summary>Gets the parameters for the PKCS #1 key exchange.</summary>
  /// <returns>An XML string containing the parameters of the PKCS #1 key exchange operation.</returns>
  public string Parameters { get; set; }

  /// <summary>Gets or sets the random number generator algorithm to use in the creation of the key exchange.</summary>
  /// <returns>The instance of a random number generator algorithm to use.</returns>
  public RandomNumberGenerator RNG { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAPKCS1KeyExchangeDeformatter` class.</summary>
  public RSAPKCS1KeyExchangeDeformatter();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAPKCS1KeyExchangeDeformatter` class with the specified key.</summary>
  /// <param name="key">The instance of the `System.Security.Cryptography.RSA` algorithm that holds the private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public RSAPKCS1KeyExchangeDeformatter(AsymmetricAlgorithm key);

  /// <summary>Extracts secret information from the encrypted key exchange data.</summary>
  /// <param name="rgbIn">The key exchange data within which the secret information is hidden.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The key is missing.</exception>
  /// <returns>The secret information derived from the key exchange data.</returns>
  public byte[] DecryptKeyExchange(byte[] rgbIn);

  /// <summary>Sets the private key to use for decrypting the secret information.</summary>
  /// <param name="key">The instance of the `System.Security.Cryptography.RSA` algorithm that holds the private key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void SetKey(AsymmetricAlgorithm key);
}
