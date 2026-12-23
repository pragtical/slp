using System.Security.Cryptography;

/// <summary>NIST SP 800-108 HMAC CTR Key-Based Key Derivation (KBKDF)</summary>
public class SP800108HmacCounterKdf {

  /// <summary>Initializes a new instance of `System.Security.Cryptography.SP800108HmacCounterKdf` using a specified key and HMAC algorithm.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`. -or- `key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  public SP800108HmacCounterKdf(byte[] key, HashAlgorithmName hashAlgorithm);

  /// <summary>Initializes a new instance of `System.Security.Cryptography.SP800108HmacCounterKdf` using a specified key and HMAC algorithm.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  public SP800108HmacCounterKdf(ReadOnlySpan<byte> key, HashAlgorithmName hashAlgorithm);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`. -or- `label` is `null`. -or- `context` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  /// <returns>An array containing the derived key.</returns>
  public static byte[] DeriveBytes(byte[] key, HashAlgorithmName hashAlgorithm, byte[] label, byte[] context, int derivedKeyLengthInBytes);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`. -or- `label` is `null`. -or- `context` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`label` or `context` contains text that cannot be converted to UTF-8.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  /// <returns>An array containing the derived key.</returns>
  public static byte[] DeriveBytes(byte[] key, HashAlgorithmName hashAlgorithm, string label, string context, int derivedKeyLengthInBytes);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  /// <returns>An array containing the derived key.</returns>
  public static byte[] DeriveBytes(ReadOnlySpan<byte> key, HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> label, ReadOnlySpan<byte> context, int derivedKeyLengthInBytes);

  /// <summary>Fills a buffer with a derived key.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="destination">The buffer which will receive the derived key.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  public static void DeriveBytes(ReadOnlySpan<byte> key, HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> label, ReadOnlySpan<byte> context, Span<byte> destination);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`label` or `context` contains text that cannot be converted to UTF-8.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  /// <returns>An array containing the derived key.</returns>
  public static byte[] DeriveBytes(ReadOnlySpan<byte> key, HashAlgorithmName hashAlgorithm, ReadOnlySpan<char> label, ReadOnlySpan<char> context, int derivedKeyLengthInBytes);

  /// <summary>Fills a buffer with a derived key.</summary>
  /// <param name="key">The key-derivation key.</param>
  /// <param name="hashAlgorithm">The HMAC algorithm.</param>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="destination">The buffer which will receive the derived key.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that's empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known or supported hash algorithm.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`label` or `context` contains text that cannot be converted to UTF-8.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not have a supported implementation of HMAC.</exception>
  public static void DeriveBytes(ReadOnlySpan<byte> key, HashAlgorithmName hashAlgorithm, ReadOnlySpan<char> label, ReadOnlySpan<char> context, Span<byte> destination);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`label` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <returns>An array containing the derived key.</returns>
  public byte[] DeriveKey(byte[] label, byte[] context, int derivedKeyLengthInBytes);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <returns>An array containing the derived key.</returns>
  public byte[] DeriveKey(ReadOnlySpan<byte> label, ReadOnlySpan<byte> context, int derivedKeyLengthInBytes);

  /// <summary>Fills a buffer with a derived key.</summary>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="destination">The buffer which will receive the derived key.</param>
  /// <exception cref="T:System.ArgumentNullException">`label` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is larger than the maximum number of bytes that can be derived.</exception>
  public void DeriveKey(ReadOnlySpan<byte> label, ReadOnlySpan<byte> context, Span<byte> destination);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`label` or `context` contains text that cannot be converted to UTF-8.</exception>
  /// <returns>An array containing the derived key.</returns>
  public byte[] DeriveKey(ReadOnlySpan<char> label, ReadOnlySpan<char> context, int derivedKeyLengthInBytes);

  /// <summary>Fills a buffer with a derived key.</summary>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="destination">The buffer which will receive the derived key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`label` or `context` contains text that cannot be converted to UTF-8.</exception>
  public void DeriveKey(ReadOnlySpan<char> label, ReadOnlySpan<char> context, Span<byte> destination);

  /// <summary>Derives a key of a specified length.</summary>
  /// <param name="label">The label that identifies the purpose for the derived key.</param>
  /// <param name="context">The context containing information related to the derived key.</param>
  /// <param name="derivedKeyLengthInBytes">The length of the derived key, in bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`label` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`derivedKeyLengthInBytes` is negative or larger than the maximum number of bytes that can be derived.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`label` or `context` contains text that cannot be converted to UTF-8.</exception>
  /// <returns>An array containing the derived key.</returns>
  public byte[] DeriveKey(string label, string context, int derivedKeyLengthInBytes);

  /// <summary>Releases all resources used by the current instance of `System.Security.Cryptography.SP800108HmacCounterKdf`.</summary>
  public void Dispose();
}
