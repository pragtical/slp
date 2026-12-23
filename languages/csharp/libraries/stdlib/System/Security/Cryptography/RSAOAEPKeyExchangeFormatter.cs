using System.Security.Cryptography;

/// <summary>Creates Optimal Asymmetric Encryption Padding (OAEP) key exchange data using `System.Security.Cryptography.RSA`.</summary>
public class RSAOAEPKeyExchangeFormatter : AsymmetricKeyExchangeFormatter {

  /// <summary>Gets or sets the parameter used to create padding in the key exchange creation process.</summary>
  /// <returns>The parameter value.</returns>
  public byte[] Parameter { get; set; }

  /// <summary>Gets the parameters for the Optimal Asymmetric Encryption Padding (OAEP) key exchange.</summary>
  /// <returns>An XML string containing the parameters of the OAEP key exchange operation.</returns>
  public string Parameters { get; }

  /// <summary>Gets or sets the random number generator algorithm to use in the creation of the key exchange.</summary>
  /// <returns>The instance of a random number generator algorithm to use.</returns>
  public RandomNumberGenerator Rng { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAOAEPKeyExchangeFormatter` class.</summary>
  public RSAOAEPKeyExchangeFormatter();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAOAEPKeyExchangeFormatter` class with the specified key.</summary>
  /// <param name="key">The instance of the `System.Security.Cryptography.RSA` algorithm that holds the public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public RSAOAEPKeyExchangeFormatter(AsymmetricAlgorithm key);

  /// <summary>Creates the encrypted key exchange data from the specified input data.</summary>
  /// <param name="rgbData">The secret information to be passed in the key exchange.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">The key is missing.</exception>
  /// <returns>The encrypted key exchange data to be sent to the intended recipient.</returns>
  public byte[] CreateKeyExchange(byte[] rgbData);

  /// <summary>Creates the encrypted key exchange data from the specified input data.</summary>
  /// <param name="rgbData">The secret information to be passed in the key exchange.</param>
  /// <param name="symAlgType">This parameter is not used in the current version.</param>
  /// <returns>The encrypted key exchange data to be sent to the intended recipient.</returns>
  public byte[] CreateKeyExchange(byte[] rgbData, Type symAlgType);

  /// <summary>Sets the public key to use for encrypting the key exchange data.</summary>
  /// <param name="key">The instance of the `System.Security.Cryptography.RSA` algorithm that holds the public key.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void SetKey(AsymmetricAlgorithm key);
}
