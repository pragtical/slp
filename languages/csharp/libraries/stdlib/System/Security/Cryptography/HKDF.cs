using System.Security.Cryptography;

/// <summary>RFC5869 HMAC-based Extract-and-Expand Key Derivation (HKDF)</summary>
public class HKDF {

  /// <summary>Performs the key derivation HKDF Expand and Extract functions.</summary>
  /// <param name="hashAlgorithmName">The hash algorithm used for HMAC operations.</param>
  /// <param name="ikm">The input keying material.</param>
  /// <param name="outputLength">The length of the output keying material.</param>
  /// <param name="salt">The optional salt value (a non-secret random value). If not provided, it defaults to a byte array of the same length as the output of the specified hash algorithm.</param>
  /// <param name="info">The optional context and application specific information.</param>
  /// <exception cref="T:System.ArgumentNullException">`ikm`is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is less than 1.</exception>
  /// <returns>The output keying material.</returns>
  public static byte[] DeriveKey(HashAlgorithmName hashAlgorithmName, byte[] ikm, int outputLength, byte[] salt = default, byte[] info = default);

  /// <summary>Performs the key derivation HKDF Expand and Extract functions.</summary>
  /// <param name="hashAlgorithmName">The hash algorithm used for HMAC operations.</param>
  /// <param name="ikm">The input keying material.</param>
  /// <param name="output">The output buffer that represents output keying material.</param>
  /// <param name="salt">The salt value (a non-secret random value).</param>
  /// <param name="info">The context and application specific information (can be an empty span).</param>
  /// <exception cref="T:System.ArgumentException">`output` is empty, or is larger than the maximum allowed length.</exception>
  public static void DeriveKey(HashAlgorithmName hashAlgorithmName, ReadOnlySpan<byte> ikm, Span<byte> output, ReadOnlySpan<byte> salt, ReadOnlySpan<byte> info);

  /// <summary>Performs the HKDF-Expand function See section 2.3 of RFC5869.</summary>
  /// <param name="hashAlgorithmName">The hash algorithm used for HMAC operations.</param>
  /// <param name="prk">The pseudorandom key that is at least as long as the output byte array of the specified hash algorithm (usually the output from the Extract step).</param>
  /// <param name="outputLength">The length of the output keying material.</param>
  /// <param name="info">The optional context and application specific information.</param>
  /// <exception cref="T:System.ArgumentNullException">`prk`is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is less than 1.</exception>
  /// <returns>The output keying material.</returns>
  public static byte[] Expand(HashAlgorithmName hashAlgorithmName, byte[] prk, int outputLength, byte[] info = default);

  /// <summary>Performs the HKDF-Expand function. See section 2.3 of RFC5869.</summary>
  /// <param name="hashAlgorithmName">The hash algorithm used for HMAC operations.</param>
  /// <param name="prk">The pseudorandom key that is at least as long as as the output byte array of the specified hash algorithm (usually the output from the Extract step).</param>
  /// <param name="output">The destination buffer to receive the output keying material.</param>
  /// <param name="info">The context and application specific information (can be an empty span).</param>
  /// <exception cref="T:System.ArgumentException">`output` is empty, or is larger than the maximum allowed length.</exception>
  public static void Expand(HashAlgorithmName hashAlgorithmName, ReadOnlySpan<byte> prk, Span<byte> output, ReadOnlySpan<byte> info);

  /// <summary>Performs the HKDF-Extract function. See section 2.2 of RFC5869.</summary>
  /// <param name="hashAlgorithmName">The hash algorithm used for HMAC operations.</param>
  /// <param name="ikm">The input keying material.</param>
  /// <param name="salt">The optional salt value (a non-secret random value). If not provided it defaults to a byte array of the same length as the output of the specified hash algorithm.</param>
  /// <returns>The pseudorandom key (prk).</returns>
  public static byte[] Extract(HashAlgorithmName hashAlgorithmName, byte[] ikm, byte[] salt = default);

  /// <summary>Performs the HKDF-Extract function. See section 2.2 of RFC5869.</summary>
  /// <param name="hashAlgorithmName">The hash algorithm used for HMAC operations.</param>
  /// <param name="ikm">The input keying material.</param>
  /// <param name="salt">The salt value (a non-secret random value).</param>
  /// <param name="prk">The destination buffer to receive the pseudorandom key (prk).</param>
  /// <returns>The number of bytes written to the `prk` buffer.</returns>
  public static int Extract(HashAlgorithmName hashAlgorithmName, ReadOnlySpan<byte> ikm, ReadOnlySpan<byte> salt, Span<byte> prk);
}
