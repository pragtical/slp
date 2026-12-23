using System.Security.Cryptography;

/// <summary>Provides methods for common cryptographic operations and reducing side-channel information leakage.</summary>
public class CryptographicOperations {

  /// <summary>Call `CryptographicOperations.FixedTimeEquals(source, value)` to obtain a `bool` value.</summary>
  public static bool FixedTimeEquals(ReadOnlySpan<byte> source, byte value);

  /// <summary>Determines the equality of two byte sequences in an amount of time that depends on the length of the sequences, but not their values.</summary>
  /// <param name="left">The first buffer to compare.</param>
  /// <param name="right">The second buffer to compare.</param>
  /// <returns>`true` if `left` and `right` have the same values for `System.ReadOnlySpan.Length` and the same contents; otherwise, `false`.</returns>
  public static bool FixedTimeEquals(ReadOnlySpan<byte> left, ReadOnlySpan<byte> right);

  /// <summary>Computes the hash of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The data to hash.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(HashAlgorithmName hashAlgorithm, byte[] source);

  /// <summary>Computes the hash of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The stream to hash.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(HashAlgorithmName hashAlgorithm, Stream source);

  /// <summary>Computes the hash of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(HashAlgorithmName hashAlgorithm, Stream source, Span<byte> destination);

  /// <summary>Computes the hash of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The data to hash.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> source);

  /// <summary>Computes the hash of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HashData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Asynchronously computes the hash of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static ValueTask<int> HashDataAsync(HashAlgorithmName hashAlgorithm, Stream source, Memory<byte> destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the hash of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <returns>The hash of the data.</returns>
  public static ValueTask<byte[]> HashDataAsync(HashAlgorithmName hashAlgorithm, Stream source, CancellationToken cancellationToken = default);

  /// <summary>Computes the HMAC of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The data to compute the HMAC over.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HmacData(HashAlgorithmName hashAlgorithm, byte[] key, byte[] source);

  /// <summary>Computes the HMAC of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The data to compute the HMAC over.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HmacData(HashAlgorithmName hashAlgorithm, byte[] key, Stream source);

  /// <summary>Computes the HMAC of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The data to compute the HMAC over.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HmacData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key, Stream source);

  /// <summary>Computes the HMAC of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The data to compute the HMAC over.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading. -or- The buffer in `destination` is too small to hold the calculated HMAC size.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HmacData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key, Stream source, Span<byte> destination);

  /// <summary>Computes the HMAC of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The data to compute the HMAC over.</param>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static byte[] HmacData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key, ReadOnlySpan<byte> source);

  /// <summary>Computes the HMAC of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The data to compute the HMAC over.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated hash size. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static int HmacData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Asynchronously computes the HMAC of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The stream to compute the HMAC over.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static ValueTask<byte[]> HmacDataAsync(HashAlgorithmName hashAlgorithm, byte[] key, Stream source, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the HMAC of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The stream to compute the HMAC over.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the calculated HMAC size. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <returns>The total number of bytes written to `destination`.</returns>
  public static ValueTask<int> HmacDataAsync(HashAlgorithmName hashAlgorithm, ReadOnlyMemory<byte> key, Stream source, Memory<byte> destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the HMAC of a stream.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The stream to compute the HMAC over.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <returns>The HMAC of the data.</returns>
  public static ValueTask<byte[]> HmacDataAsync(HashAlgorithmName hashAlgorithm, ReadOnlyMemory<byte> key, Stream source, CancellationToken cancellationToken = default);

  /// <summary>Attempts to compute the hash of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the hash.</param>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>`false` if `destination` is too small to hold the calculated hash, `true` otherwise.</returns>
  public static bool TryHashData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to compute the HMAC of data.</summary>
  /// <param name="hashAlgorithm">The algorithm used to compute the HMAC.</param>
  /// <param name="key">The secret key. The key can be any length.</param>
  /// <param name="source">The data to compute the HMAC over.</param>
  /// <param name="destination">The buffer to receive the HMAC value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hashAlgorithm` has a `System.Security.Cryptography.HashAlgorithmName.Name` that is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`hashAlgorithm` specifies a hash algorithm not supported by the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` specifies an unknown hash algorithm.</exception>
  /// <returns>`false` if `destination` is too small to hold the calculated HMAC, `true` otherwise.</returns>
  public static bool TryHmacData(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `CryptographicOperations.VerifyHmac(hashAlgorithm, key, source, hash)` to obtain a `bool` value.</summary>
  public static bool VerifyHmac(HashAlgorithmName hashAlgorithm, byte[] key, byte[] source, byte[] hash);

  /// <summary>Call `CryptographicOperations.VerifyHmac(hashAlgorithm, key, source, hash)` to obtain a `bool` value.</summary>
  public static bool VerifyHmac(HashAlgorithmName hashAlgorithm, byte[] key, Stream source, byte[] hash);

  /// <summary>Call `CryptographicOperations.VerifyHmac(hashAlgorithm, key, source, hash)` to obtain a `bool` value.</summary>
  public static bool VerifyHmac(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key, Stream source, ReadOnlySpan<byte> hash);

  /// <summary>Call `CryptographicOperations.VerifyHmac(hashAlgorithm, key, source, hash)` to obtain a `bool` value.</summary>
  public static bool VerifyHmac(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, ReadOnlySpan<byte> hash);

  /// <summary>Call `CryptographicOperations.VerifyHmacAsync(hashAlgorithm, key, source, hash, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyHmacAsync(HashAlgorithmName hashAlgorithm, byte[] key, Stream source, byte[] hash, CancellationToken cancellationToken = default);

  /// <summary>Call `CryptographicOperations.VerifyHmacAsync(hashAlgorithm, key, source, hash, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyHmacAsync(HashAlgorithmName hashAlgorithm, ReadOnlyMemory<byte> key, Stream source, ReadOnlyMemory<byte> hash, CancellationToken cancellationToken = default);

  /// <summary>Fills the provided buffer with zeros.</summary>
  /// <param name="buffer">The buffer to fill with zeros.</param>
  public static void ZeroMemory(Span<byte> buffer);
}
