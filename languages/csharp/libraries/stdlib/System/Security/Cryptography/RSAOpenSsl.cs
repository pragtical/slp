using System.Security.Cryptography;

/// <summary>Provides an implementation of the RSA algorithm backed by OpenSSL.</summary>
public class RSAOpenSsl : RSA {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAOpenSsl` class with a random 2048-bit key pair.</summary>
  public RSAOpenSsl();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAOpenSsl` class with a randomly generated key of the specified size.</summary>
  /// <param name="keySize">The size of the key to generate in bits.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`keySize` is not valid.</exception>
  public RSAOpenSsl(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAOpenSsl` class from an existing OpenSSL key represented as an `RSA*`.</summary>
  /// <param name="handle">The OpenSSL `RSA*` value to use as the key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`handle` is not a valid `RSA*`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid</exception>
  public RSAOpenSsl(IntPtr handle);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAOpenSsl` class using specified key parameters.</summary>
  /// <param name="parameters">The parameters for the key.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` is not a valid RSA key.</exception>
  public RSAOpenSsl(RSAParameters parameters);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.RSAOpenSsl` class from an existing OpenSSL key represented as an `EVP_PKEY*`.</summary>
  /// <param name="pkeyHandle">The OpenSSL `EVP_PKEY*` value to use as the key, represented as a `System.Security.Cryptography.SafeEvpPKeyHandle`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkeyHandle` does not represent an RSA key.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkeyHandle` is `null`</exception>
  /// <exception cref="T:System.ArgumentException">`pkeyHandle` is invalid according to `System.Runtime.InteropServices.SafeHandle.IsInvalid`.</exception>
  public RSAOpenSsl(SafeEvpPKeyHandle pkeyHandle);

  /// <summary>Gets a `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</summary>
  /// <returns>A `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</returns>
  public SafeEvpPKeyHandle DuplicateKeyHandle();

  /// <summary>Exports the `System.Security.Cryptography.RSAParameters`.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The parameters could not be exported.</exception>
  /// <returns>The parameters for `System.Security.Cryptography.RSA`.</returns>
  public RSAParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Imports the specified `System.Security.Cryptography.RSAParameters`.</summary>
  /// <param name="parameters">The parameters for `System.Security.Cryptography.RSA`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` is not a valid RSA key.</exception>
  public void ImportParameters(RSAParameters parameters);
}
