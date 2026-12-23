using System.Security.Cryptography;

/// <summary>Represents the abstract class from which all implementations of the `System.Security.Cryptography.MD5` hash algorithm inherit.</summary>
public class MD5 : HashAlgorithm {

  /// <summary>The hash size produced by the MD5 algorithm, in bits.</summary>
  public const int HashSizeInBits;

  /// <summary>The hash size produced by the MD5 algorithm, in bytes.</summary>
  public const int HashSizeInBytes;

  /// <summary>Creates an instance of the default implementation of the `System.Security.Cryptography.MD5` hash algorithm.</summary>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The algorithm was used with Federal Information Processing Standards (FIPS) mode enabled, but is not FIPS compatible.</exception>
  /// <returns>A new instance of the `System.Security.Cryptography.MD5` hash algorithm.</returns>
  public static MD5 Create();

  /// <summary>Creates an instance of the specified implementation of the `System.Security.Cryptography.MD5` hash algorithm.</summary>
  /// <param name="algName">The name of the specific implementation of `System.Security.Cryptography.MD5` to use.</param>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The algorithm described by the `algName` parameter was used with Federal Information Processing Standards (FIPS) mode enabled, but is not FIPS compatible.</exception>
  /// <returns>A new instance of the specified implementation of `System.Security.Cryptography.MD5`.</returns>
  public static MD5 Create(string algName);

  /// <summary>Computes the hash of data using the MD5 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(byte[] source);

  /// <summary>Computes the hash of a stream using the MD5 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(Stream source);

  /// <summary>Computes the hash of a stream using the MD5 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The MD5 algorithm always produces a 128-bit hash, or 16 bytes. -or- `source` does not support reading.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(Stream source, Span<byte> destination);

  /// <summary>Computes the hash of data using the MD5 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> source);

  /// <summary>Computes the hash of data using the MD5 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The MD5 algorithm always produces a 128-bit hash, or 16 bytes.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Asynchronously computes the hash of a stream using the MD5 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. The MD5 algorithm always produces a 128-bit hash, or 16 bytes. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static ValueTask<int> HashDataAsync(Stream source, Memory<byte> destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the hash of a stream using the MD5 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The hash of the data.</returns>
  public static ValueTask<byte[]> HashDataAsync(Stream source, CancellationToken cancellationToken = default);

  /// <summary>Attempts to compute the hash of data using the MD5 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`.</param>
  /// <returns>`false` if `destination` is too small to hold the calculated hash, `true` otherwise.</returns>
  public static bool TryHashData(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);
}
