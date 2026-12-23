using System.Security.Cryptography;

/// <summary>Computes a Hash-based Message Authentication Code (HMAC) by using the `System.Security.Cryptography.MD5` hash function.</summary>
public class HMACMD5 : HMAC {

  /// <summary>The hash size produced by the HMAC MD5 algorithm, in bits.</summary>
  public const int HashSizeInBits;

  /// <summary>The hash size produced by the HMAC MD5 algorithm, in bytes.</summary>
  public const int HashSizeInBytes;

  /// <summary>Gets or sets the key to use in the HMAC calculation.</summary>
  /// <returns>The key to use in the HMAC calculation.</returns>
  public byte[] Key { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.HMACMD5` class by using a randomly generated key.</summary>
  public HMACMD5();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.HMACMD5` class by using the specified key.</summary>
  /// <param name="key">The secret key for HMAC computation. The key can be any length, but if it is more than 64 bytes long it will be hashed (using MD5) to derive a 16-byte key. Therefore, the recommended size of the secret key is 64 bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `key` parameter is `null`.</exception>
  public HMACMD5(byte[] key);

  /// <summary>Computes the HMAC of data using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(byte[] key, byte[] source);

  /// <summary>Computes the HMAC of a stream using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(byte[] key, Stream source);

  /// <summary>Computes the HMAC of a stream using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> key, Stream source);

  /// <summary>Computes the HMAC of a stream using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated HMAC size. The MD5 algorithm always produces a 128-bit HMAC, or 16 bytes. -or- `source` does not support reading.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(ReadOnlySpan<byte> key, Stream source, Span<byte> destination);

  /// <summary>Computes the HMAC of data using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source);

  /// <summary>Computes the HMAC of data using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The MD5 algorithm always produces a 128-bit HMAC, or 16 bytes.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Asynchronously computes the HMAC of a stream using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static ValueTask<byte[]> HashDataAsync(byte[] key, Stream source, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the HMAC of a stream using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The MD5 algorithm always produces a 128-bit hash, or 16 bytes. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static ValueTask<int> HashDataAsync(ReadOnlyMemory<byte> key, Stream source, Memory<byte> destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the HMAC of a stream using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static ValueTask<byte[]> HashDataAsync(ReadOnlyMemory<byte> key, Stream source, CancellationToken cancellationToken = default);

  /// <summary>Resets the hash algorithm to its initial state.</summary>
  public void Initialize();

  /// <summary>Attempts to compute the HMAC of data using the MD5 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`.</param>
  /// <returns>`false` if `destination` is too small to hold the calculated hash, `true` otherwise.</returns>
  public static bool TryHashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `HMACMD5.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(byte[] key, byte[] source, byte[] hash);

  /// <summary>Call `HMACMD5.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(byte[] key, Stream source, byte[] hash);

  /// <summary>Call `HMACMD5.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(ReadOnlySpan<byte> key, Stream source, ReadOnlySpan<byte> hash);

  /// <summary>Call `HMACMD5.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, ReadOnlySpan<byte> hash);

  /// <summary>Call `HMACMD5.VerifyAsync(key, source, hash, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyAsync(byte[] key, Stream source, byte[] hash, CancellationToken cancellationToken = default);

  /// <summary>Call `HMACMD5.VerifyAsync(key, source, hash, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyAsync(ReadOnlyMemory<byte> key, Stream source, ReadOnlyMemory<byte> hash, CancellationToken cancellationToken = default);
}
