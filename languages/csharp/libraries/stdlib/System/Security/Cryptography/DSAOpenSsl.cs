using System.Security.Cryptography;

/// <summary>Provides an implementation of the Digital Signature Algorithm (DSA) backed by OpenSSL.</summary>
public class DSAOpenSsl : DSA {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSAOpenSsl` class with a default key size of 2048 bits.</summary>
  public DSAOpenSsl();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSAOpenSsl` class with a specified key size.</summary>
  /// <param name="keySize">The size of the key to generate, when a key is needed.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `keySize` value is not supported by this implementation.</exception>
  public DSAOpenSsl(int keySize);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSAOpenSsl` class from an existing OpenSSL key represented as a `DSA*`.</summary>
  /// <param name="handle">The OpenSSL `DSA*` value to use as the key.</param>
  /// <exception cref="T:System.ArgumentException">`handle` is `System.IntPtr.Zero`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`handle` is not a valid `DSA*`.</exception>
  public DSAOpenSsl(IntPtr handle);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSAOpenSsl` class and imports parameters from an existing key.</summary>
  /// <param name="parameters">The key parameters to import.</param>
  /// <exception cref="T:System.ArgumentException">`parameters` is missing required fields. -or- `parameters` has fields with inconsistent lengths for a valid key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not represent a valid DSA key parameter set.</exception>
  public DSAOpenSsl(DSAParameters parameters);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.DSAOpenSsl` class from an existing OpenSSL key represented as an `EVP_PKEY*`.</summary>
  /// <param name="pkeyHandle">The OpenSSL `EVP_PKEY*` value to use as the key, represented as a `System.Security.Cryptography.SafeEvpPKeyHandle`.</param>
  /// <exception cref="T:System.ArgumentException">`pkeyHandle` represents an invalid handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pkeyHandle` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`pkeyHandle` does not represent a DSA key.</exception>
  public DSAOpenSsl(SafeEvpPKeyHandle pkeyHandle);

  /// <summary>When overridden in a derived class, creates the `System.Security.Cryptography.DSA` signature for the specified hash value.</summary>
  /// <param name="rgbHash">The hash value to be signed.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">This instance represents only a public key. -or- An error occurred during signature creation.</exception>
  /// <returns>The digital signature for the specified hash value.</returns>
  public byte[] CreateSignature(byte[] rgbHash);

  /// <summary>Gets a `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</summary>
  /// <returns>A `System.Security.Cryptography.SafeEvpPKeyHandle` representation of the cryptographic key.</returns>
  public SafeEvpPKeyHandle DuplicateKeyHandle();

  /// <summary>Exports the `System.Security.Cryptography.DSAParameters` representing this key.</summary>
  /// <param name="includePrivateParameters">`true` to include private parameters; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`includePrivateParameters` is `true`, but this instance represents only a DSA public key.</exception>
  /// <returns>The DSA parameters for the current cryptographic key.</returns>
  public DSAParameters ExportParameters(bool includePrivateParameters);

  /// <summary>Imports the specified `System.Security.Cryptography.DSAParameters`.</summary>
  /// <param name="parameters">The key parameters to import.</param>
  /// <exception cref="T:System.ArgumentException">`parameters` is missing required fields. -or- `parameters` has fields with inconsistent lengths for a valid key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`parameters` does not represent a valid DSA key parameter set.</exception>
  public void ImportParameters(DSAParameters parameters);

  /// <summary>Verifies if the specified digital signature matches the specified hash.</summary>
  /// <param name="rgbHash">The signed hash.</param>
  /// <param name="rgbSignature">The digital signature to be verified.</param>
  /// <exception cref="T:System.ArgumentNullException">`rgbHash` or `rgbSignature` is `null`.</exception>
  /// <returns>`true` if `rgbSignature` matches the signature computed using the specified hash; otherwise, `false`.</returns>
  public bool VerifySignature(byte[] rgbHash, byte[] rgbSignature);
}
