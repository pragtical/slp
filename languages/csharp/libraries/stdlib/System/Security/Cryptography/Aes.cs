using System.Security.Cryptography;

/// <summary>Represents the abstract base class from which all implementations of the Advanced Encryption Standard (AES) must inherit.</summary>
public class Aes : SymmetricAlgorithm {

  /// <summary>Creates a cryptographic object that is used to perform the symmetric algorithm.</summary>
  /// <returns>A cryptographic object that is used to perform the symmetric algorithm.</returns>
  public static Aes Create();

  /// <summary>Creates a cryptographic object that specifies the implementation of AES to use to perform the symmetric algorithm.</summary>
  /// <param name="algorithmName">The name of the specific implementation of AES to use.</param>
  /// <exception cref="T:System.ArgumentNullException">The `algorithmName` parameter is `null`.</exception>
  /// <returns>A cryptographic object that is used to perform the symmetric algorithm.</returns>
  public static Aes Create(string algorithmName);

  /// <summary>Call `DecryptKeyWrap(ciphertext)` to obtain a `byte[]` value.</summary>
  public byte[] DecryptKeyWrap(byte[] ciphertext);

  /// <summary>Call `DecryptKeyWrap(ciphertext)` to obtain a `byte[]` value.</summary>
  public byte[] DecryptKeyWrap(ReadOnlySpan<byte> ciphertext);

  /// <summary>Call `DecryptKeyWrap(ciphertext, destination)` to obtain a `int` value.</summary>
  public int DecryptKeyWrap(ReadOnlySpan<byte> ciphertext, Span<byte> destination);

  /// <summary>Unwraps a key that was wrapped using the IETF RFC 5649 AES Key Wrap with Padding algorithm.</summary>
  /// <param name="ciphertext">The data to unwrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`ciphertext` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`ciphertext` has a `System.Array.Length` that does not correspond to the output of the Key Wrap with Padding algorithm.</exception>
  /// <returns>The unwrapped key.</returns>
  public byte[] DecryptKeyWrapPadded(byte[] ciphertext);

  /// <summary>Unwraps a key that was wrapped using the IETF RFC 5649 AES Key Wrap with Padding algorithm.</summary>
  /// <param name="ciphertext">The data to unwrap.</param>
  /// <exception cref="T:System.ArgumentException">`ciphertext` has a `System.ReadOnlySpan.Length` that does not correspond to the output of the Key Wrap with Padding algorithm.</exception>
  /// <returns>The unwrapped key.</returns>
  public byte[] DecryptKeyWrapPadded(ReadOnlySpan<byte> ciphertext);

  /// <summary>Unwraps a key that was wrapped using the IETF RFC 5649 AES Key Wrap with Padding algorithm.</summary>
  /// <param name="ciphertext">The data to unwrap.</param>
  /// <param name="destination">The buffer to receive the unwrapped key.</param>
  /// <exception cref="T:System.ArgumentException">`ciphertext` has a `System.ReadOnlySpan.Length` that does not correspond to the output of the Key Wrap with Padding algorithm. -or- `destination` has a `System.Span.Length` that is more than 16 bytes shorter than `ciphertext`, thus guaranteed too short to hold the unwrapped key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`ciphertext` and `destination` overlap. -or- The unwrap algorithm failed to unwrap the ciphertext. -or- An error occurred during the cryptographic operation.</exception>
  /// <returns>The number of bytes in the unwrapped key.</returns>
  public int DecryptKeyWrapPadded(ReadOnlySpan<byte> ciphertext, Span<byte> destination);

  /// <summary>Call `EncryptKeyWrap(plaintext)` to obtain a `byte[]` value.</summary>
  public byte[] EncryptKeyWrap(byte[] plaintext);

  /// <summary>Call `EncryptKeyWrap(plaintext)` to obtain a `byte[]` value.</summary>
  public byte[] EncryptKeyWrap(ReadOnlySpan<byte> plaintext);

  /// <summary>Call `EncryptKeyWrap(plaintext, destination)`.</summary>
  public void EncryptKeyWrap(ReadOnlySpan<byte> plaintext, Span<byte> destination);

  /// <summary>Wraps a key using the IETF RFC 5649 AES Key Wrap with Padding algorithm.</summary>
  /// <param name="plaintext">The data to wrap.</param>
  /// <exception cref="T:System.ArgumentException">`plaintext` is `null` or empty.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during the cryptographic operation.</exception>
  /// <returns>The wrapped data.</returns>
  public byte[] EncryptKeyWrapPadded(byte[] plaintext);

  /// <summary>Wraps a key using the IETF RFC 5649 AES Key Wrap with Padding algorithm.</summary>
  /// <param name="plaintext">The data to wrap.</param>
  /// <exception cref="T:System.ArgumentException">`plaintext` is empty.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred during the cryptographic operation.</exception>
  /// <returns>The wrapped data.</returns>
  public byte[] EncryptKeyWrapPadded(ReadOnlySpan<byte> plaintext);

  /// <summary>Wraps a key using the IETF RFC 5649 AES Key Wrap with Padding algorithm, writing the result to a specified buffer.</summary>
  /// <param name="plaintext">The data to wrap.</param>
  /// <param name="destination">The buffer to receive the wrapped data.</param>
  /// <exception cref="T:System.ArgumentException">`plaintext` is empty. -or- `destination` is not precisely sized.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`plaintext` and `destination` overlap. -or- An error occurred during the cryptographic operation.</exception>
  public void EncryptKeyWrapPadded(ReadOnlySpan<byte> plaintext, Span<byte> destination);

  /// <summary>Call `Aes.GetKeyWrapLength(plaintextLengthInBytes)` to obtain a `int` value.</summary>
  public static int GetKeyWrapLength(int plaintextLengthInBytes);

  /// <summary>Computes the output length of the IETF RFC 5649 AES Key Wrap with Padding Algorithm for the specified plaintext length.</summary>
  /// <param name="plaintextLengthInBytes">The length of the plaintext to be wrapped, in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`plaintextLengthInBytes` is less than or equal to zero. -or- `plaintextLengthInBytes` represents a plaintext length that, when wrapped, has a length that cannot be represented as a signed 32-bit integer.</exception>
  /// <returns>The padded length of the key wrap for the specified plaintext.</returns>
  public static int GetKeyWrapPaddedLength(int plaintextLengthInBytes);

  /// <summary>Call `TryDecryptKeyWrap(ciphertext, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryDecryptKeyWrap(ReadOnlySpan<byte> ciphertext, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to unwrap a key that was wrapped using the IETF RFC 5649 AES Key Wrap with Padding algorithm.</summary>
  /// <param name="ciphertext">The data to unwrap.</param>
  /// <param name="destination">The buffer to receive the unwrapped key.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`ciphertext` has a `System.ReadOnlySpan.Length` that does not correspond to the output of the Key Wrap with Padding algorithm.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`ciphertext` and `destination` overlap. -or- The unwrap algorithm failed to unwrap the ciphertext. -or- An error occurred during the cryptographic operation.</exception>
  /// <returns>`true` if `destination` is long enough to receive the unwrapped key; otherwise, `false`.</returns>
  public bool TryDecryptKeyWrapPadded(ReadOnlySpan<byte> ciphertext, Span<byte> destination, out int bytesWritten);
}
