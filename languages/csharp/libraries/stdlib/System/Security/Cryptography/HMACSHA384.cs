using System.Security.Cryptography;

/// <summary>Computes a Hash-based Message Authentication Code (HMAC) using the `System.Security.Cryptography.SHA384` hash function.</summary>
public class HMACSHA384 : HMAC {

  /// <summary>The hash size produced by the HMAC SHA-384 algorithm, in bits.</summary>
  public const int HashSizeInBits;

  /// <summary>The hash size produced by the HMAC SHA-384 algorithm, in bytes.</summary>
  public const int HashSizeInBytes;

  /// <summary>Gets or sets the key to use in the HMAC calculation.</summary>
  /// <returns>The key to use in the HMAC calculation.</returns>
  public byte[] Key { get; set; }

  /// <summary>Provides a workaround for the .NET Framework 2.0 implementation of the `System.Security.Cryptography.HMACSHA384` algorithm, which is inconsistent with the .NET Framework 2.0 Service Pack 1 implementation of the algorithm.</summary>
  /// <returns>`true` to enable .NET Framework 2.0 Service Pack 1 applications to interact with .NET Framework 2.0 applications; otherwise, `false`.</returns>
  public bool ProduceLegacyHmacValues { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.HMACSHA384` class by using a randomly generated key.</summary>
  public HMACSHA384();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.HMACSHA384` class by using the specified key data.</summary>
  /// <param name="key">The secret key for HMAC computation. The key can be any length. However, the recommended size is 128 bytes. If the key is more than 128 bytes long, it is hashed (using SHA-384) to derive a 48-byte key.</param>
  /// <exception cref="T:System.ArgumentNullException">The `key` parameter is `null`.</exception>
  public HMACSHA384(byte[] key);

  /// <summary>Computes the HMAC of data using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(byte[] key, byte[] source);

  /// <summary>Computes the HMAC of a stream using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(byte[] key, Stream source);

  /// <summary>Computes the HMAC of a stream using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> key, Stream source);

  /// <summary>Computes the HMAC of a stream using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated HMAC size. The SHA-384 algorithm always produces a 384-bit HMAC, or 48 bytes. -or- `source` does not support reading.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(ReadOnlySpan<byte> key, Stream source, Span<byte> destination);

  /// <summary>Computes the HMAC of data using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source);

  /// <summary>Computes the HMAC of data using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The SHA-384 algorithm always produces a 384-bit HMAC, or 48 bytes.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Asynchronously computes the HMAC of a stream using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static ValueTask<byte[]> HashDataAsync(byte[] key, Stream source, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the HMAC of a stream using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The stream to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The SHA-384 algorithm always produces a 384-bit hash, or 48 bytes. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static ValueTask<int> HashDataAsync(ReadOnlyMemory<byte> key, Stream source, Memory<byte> destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the HMAC of a stream using the SHA-384 algorithm.</summary>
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

  /// <summary>Attempts to compute the HMAC of data using the SHA-384 algorithm.</summary>
  /// <param name="key">The HMAC key.</param>
  /// <param name="source">The data to HMAC.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`.</param>
  /// <returns>`false` if `destination` is too small to hold the calculated hash, `true` otherwise.</returns>
  public static bool TryHashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `HMACSHA384.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(byte[] key, byte[] source, byte[] hash);

  /// <summary>Call `HMACSHA384.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(byte[] key, Stream source, byte[] hash);

  /// <summary>Call `HMACSHA384.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(ReadOnlySpan<byte> key, Stream source, ReadOnlySpan<byte> hash);

  /// <summary>Call `HMACSHA384.Verify(key, source, hash)` to obtain a `bool` value.</summary>
  public static bool Verify(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, ReadOnlySpan<byte> hash);

  /// <summary>Call `HMACSHA384.VerifyAsync(key, source, hash, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyAsync(byte[] key, Stream source, byte[] hash, CancellationToken cancellationToken = default);

  /// <summary>Call `HMACSHA384.VerifyAsync(key, source, hash, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyAsync(ReadOnlyMemory<byte> key, Stream source, ReadOnlyMemory<byte> hash, CancellationToken cancellationToken = default);
}
