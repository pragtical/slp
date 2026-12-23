using System.Security.Cryptography;

/// <summary>Represents an Advanced Encryption Standard (AES) key to be used with the Counter with CBC-MAC (CCM) mode of operation.</summary>
public class AesCcm {

  /// <summary>Gets a value that indicates whether the algorithm is supported on the current platform.</summary>
  /// <returns>`true` if the algorithm is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Access the `int` property `AesCcm.KeySizeInBytes`.</summary>
  public int KeySizeInBytes { get; }

  /// <summary>Gets the nonce sizes, in bytes, supported by this instance.</summary>
  /// <returns>The nonce sizes supported by this instance: 7, 8, 9, 10, 11, 12, or 13 bytes (56, 64, 72, 80, 88, 96, or 104 bits).</returns>
  public static KeySizes NonceByteSizes { get; }

  /// <summary>Gets the tag sizes, in bytes, supported by this instance.</summary>
  /// <returns>The tag sizes supported by this instance: 4, 6, 8, 10, 12, 14, or 16 bytes (32, 48, 64, 80, 96, 112, or 128 bits).</returns>
  public static KeySizes TagByteSizes { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AesCcm` class with a provided key.</summary>
  /// <param name="key">The secret key to use for this instance.</param>
  /// <exception cref="T:System.ArgumentNullException">The `key` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `key` parameter length is other than 16, 24, or 32 bytes (128, 192, or 256 bits).</exception>
  public AesCcm(byte[] key);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AesCcm` class with a provided key.</summary>
  /// <param name="key">The secret key to use for this instance.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `key` parameter length is other than 16, 24, or 32 bytes (128, 192, or 256 bits).</exception>
  public AesCcm(ReadOnlySpan<byte> key);

  /// <summary>Decrypts the ciphertext into the provided destination buffer if the authentication tag can be validated.</summary>
  /// <param name="nonce">The nonce associated with this message, which must match the value provided during encryption.</param>
  /// <param name="ciphertext">The encrypted content to decrypt.</param>
  /// <param name="tag">The authentication tag produced for this message during encryption.</param>
  /// <param name="plaintext">The byte array to receive the decrypted contents.</param>
  /// <param name="associatedData">Extra data associated with this message, which must match the value provided during encryption.</param>
  /// <exception cref="T:System.ArgumentException">The `plaintext` parameter and the `ciphertext` do not have the same length. -or- The `nonce` parameter length is not permitted by `System.Security.Cryptography.AesCcm.NonceByteSizes`. -or- The `tag` parameter length is not permitted by `System.Security.Cryptography.AesCcm.TagByteSizes`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `nonce`, `ciphertext`, `tag`, or `plaintext` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The decryption operation failed. Prior to .NET 8, indicates the tag value could not be verified.</exception>
  /// <exception cref="T:System.Security.Cryptography.AuthenticationTagMismatchException">.NET 8 and later versions: the tag value could not be verified.</exception>
  public void Decrypt(byte[] nonce, byte[] ciphertext, byte[] tag, byte[] plaintext, byte[] associatedData = default);

  /// <summary>Decrypts the ciphertext into the provided destination buffer if the authentication tag can be validated.</summary>
  /// <param name="nonce">The nonce associated with this message, which must match the value provided during encryption.</param>
  /// <param name="ciphertext">The encrypted content to decrypt.</param>
  /// <param name="tag">The authentication tag produced for this message during encryption.</param>
  /// <param name="plaintext">The byte span to receive the decrypted contents.</param>
  /// <param name="associatedData">Extra data associated with this message, which must match the value provided during encryption.</param>
  /// <exception cref="T:System.ArgumentException">The `plaintext` parameter and the `ciphertext` do not have the same length. -or- The `nonce` parameter length is not permitted by `System.Security.Cryptography.AesCcm.NonceByteSizes`. -or- The `tag` parameter length is not permitted by `System.Security.Cryptography.AesCcm.TagByteSizes`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The decryption operation failed. Prior to .NET 8, indicates the tag value could not be verified.</exception>
  /// <exception cref="T:System.Security.Cryptography.AuthenticationTagMismatchException">.NET 8 and later versions: the tag value could not be verified.</exception>
  public void Decrypt(ReadOnlySpan<byte> nonce, ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> tag, Span<byte> plaintext, ReadOnlySpan<byte> associatedData = default);

  /// <summary>Releases the resources used by the current instance of the `System.Security.Cryptography.AesCcm` class.</summary>
  public void Dispose();

  /// <summary>Encrypts the plaintext into the ciphertext destination buffer and generates the authentication tag into a separate buffer.</summary>
  /// <param name="nonce">The nonce associated with this message, which should be a unique value for every operation with the same key.</param>
  /// <param name="plaintext">The content to encrypt.</param>
  /// <param name="ciphertext">The byte array to receive the encrypted contents.</param>
  /// <param name="tag">The byte array to receive the generated authentication tag.</param>
  /// <param name="associatedData">Extra data associated with this message, which must also be provided during decryption.</param>
  /// <exception cref="T:System.ArgumentException">The `plaintext` parameter and the `ciphertext` do not have the same length. -or- The `nonce` parameter length is not permitted by `System.Security.Cryptography.AesCcm.NonceByteSizes`. -or- The `tag` parameter length is not permitted by `System.Security.Cryptography.AesCcm.TagByteSizes`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `nonce`, `ciphertext`, `tag`, or `plaintext` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The encryption operation failed.</exception>
  public void Encrypt(byte[] nonce, byte[] plaintext, byte[] ciphertext, byte[] tag, byte[] associatedData = default);

  /// <summary>Encrypts the plaintext into the ciphertext destination buffer and generates the authentication tag into a separate buffer.</summary>
  /// <param name="nonce">The nonce associated with this message, which should be a unique value for every operation with the same key.</param>
  /// <param name="plaintext">The content to encrypt.</param>
  /// <param name="ciphertext">The byte span to receive the encrypted contents.</param>
  /// <param name="tag">The byte span to receive the generated authentication tag.</param>
  /// <param name="associatedData">Extra data associated with this message, which must also be provided during decryption.</param>
  /// <exception cref="T:System.ArgumentException">The `plaintext` parameter and the `ciphertext` do not have the same length. -or- The `nonce` parameter length is not permitted by `System.Security.Cryptography.AesCcm.NonceByteSizes`. -or- The `tag` parameter length is not permitted by `System.Security.Cryptography.AesCcm.TagByteSizes`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The encryption operation failed.</exception>
  public void Encrypt(ReadOnlySpan<byte> nonce, ReadOnlySpan<byte> plaintext, Span<byte> ciphertext, Span<byte> tag, ReadOnlySpan<byte> associatedData = default);
}
