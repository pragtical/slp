using System.Security.Cryptography;

/// <summary>Computes the SHA-3-256 hash for the input data.</summary>
public class SHA3_256 : HashAlgorithm {

  /// <summary>The hash size produced by the SHA-3-256 algorithm, in bits.</summary>
  public const int HashSizeInBits;

  /// <summary>The hash size produced by the SHA-3-256 algorithm, in bytes.</summary>
  public const int HashSizeInBytes;

  /// <summary>Gets a value that indicates whether the algorithm is supported on the current platform.</summary>
  /// <returns>`true` if the algorithm is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Creates an instance of the default implementation of `System.Security.Cryptography.SHA3_256`.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <returns>A new instance of `System.Security.Cryptography.SHA3_256`.</returns>
  public static SHA3_256 Create();

  /// <summary>Computes the hash of data using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(byte[] source);

  /// <summary>Computes the hash of a stream using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(Stream source);

  /// <summary>Computes the hash of a stream using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">` The buffer in `destination` is too small to hold the calculated hash size. The SHA-3-256 algorithm always produces a 256-bit hash, or 32 bytes.``-or-```source` does not support reading.`</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(Stream source, Span<byte> destination);

  /// <summary>Computes the hash of data using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> source);

  /// <summary>Computes the hash of data using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The SHA-3-256 algorithm always produces a 256-bit hash, or 32 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Asynchronously computes the hash of a stream using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">` The buffer in `destination` is too small to hold the calculated hash size. The SHA-3-256 algorithm always produces a 256-bit hash, or 32 bytes.``-or-```source` does not support reading.`</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static ValueTask<int> HashDataAsync(Stream source, Memory<byte> destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the hash of a stream using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The hash of the data.</returns>
  public static ValueTask<byte[]> HashDataAsync(Stream source, CancellationToken cancellationToken = default);

  /// <summary>Attempts to compute the hash of data using the SHA-3-256 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHA-3-256.</exception>
  /// <returns>`false` if `destination` is too small to hold the calculated hash, `true` otherwise.</returns>
  public static bool TryHashData(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);
}
