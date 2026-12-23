using System.Security.Cryptography;

/// <summary>Computes the KMACXOF128 MAC for the input data.</summary>
public class KmacXof128 {

  /// <summary>Gets a value that indicates whether the algorithm is supported on the current platform.</summary>
  /// <returns>`true` if the algorithm is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.KmacXof128` class.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred creating an instance of the algorithm.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  public KmacXof128(byte[] key, byte[] customizationString = default);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.KmacXof128` class.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred creating an instance of the algorithm.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  public KmacXof128(ReadOnlySpan<byte> key, ReadOnlySpan<byte> customizationString = default);

  /// <summary>Appends the specified data to the data already processed in the hash.</summary>
  /// <param name="data">The data to process.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void AppendData(byte[] data);

  /// <summary>Appends the specified data to the data already processed in the hash.</summary>
  /// <param name="data">The data to process.</param>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void AppendData(ReadOnlySpan<byte> data);

  /// <summary>Creates a new instance of `System.Security.Cryptography.KmacXof128` with the existing appended data preserved.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>A clone of the current instance.</returns>
  public KmacXof128 Clone();

  /// <summary>Release all resources used by the current instance of the `System.Security.Cryptography.KmacXof128` class.</summary>
  public void Dispose();

  /// <summary>Retrieves the hash for the data accumulated from prior calls to the `AppendData` methods, without resetting the object to its initial state.</summary>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash.</returns>
  public byte[] GetCurrentHash(int outputLength);

  /// <summary>Fills the buffer with the hash for the data accumulated from prior calls to the `AppendData` methods, without resetting the object to its initial state.</summary>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void GetCurrentHash(Span<byte> destination);

  /// <summary>Retrieves the hash for the data accumulated from prior calls to the `AppendData` methods, and resets the object to its initial state.</summary>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash.</returns>
  public byte[] GetHashAndReset(int outputLength);

  /// <summary>Fills the buffer with the hash for the data accumulated from prior calls to the `AppendData` methods, and resets the object to its initial state.</summary>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void GetHashAndReset(Span<byte> destination);

  /// <summary>Computes the hash of data using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The data to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(byte[] key, byte[] source, int outputLength, byte[] customizationString = default);

  /// <summary>Computes the hash of a stream using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(byte[] key, Stream source, int outputLength, byte[] customizationString = default);

  /// <summary>Computes the hash of a stream using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> key, Stream source, int outputLength, ReadOnlySpan<byte> customizationString = default);

  /// <summary>Computes the hash of a stream using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  public static void HashData(ReadOnlySpan<byte> key, Stream source, Span<byte> destination, ReadOnlySpan<byte> customizationString = default);

  /// <summary>Computes the hash of data using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The data to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, int outputLength, ReadOnlySpan<byte> customizationString = default);

  /// <summary>Computes the hash of data using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  public static void HashData(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, Span<byte> destination, ReadOnlySpan<byte> customizationString = default);

  /// <summary>Asynchronously computes the hash of a stream using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that completes with the computed hash.</returns>
  public static ValueTask<byte[]> HashDataAsync(byte[] key, Stream source, int outputLength, byte[] customizationString = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the hash of a stream using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that completes with the computed hash.</returns>
  public static ValueTask<byte[]> HashDataAsync(ReadOnlyMemory<byte> key, Stream source, int outputLength, ReadOnlyMemory<byte> customizationString = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the hash of a stream using the KMACXOF128 algorithm.</summary>
  /// <param name="key">The KMAC key.</param>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <param name="customizationString">An optional customization string. The default is no customization string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support KMACXOF128. Callers can use the `System.Security.Cryptography.KmacXof128.IsSupported` property to determine if the platform supports KMACXOF128.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous operation.</returns>
  public static ValueTask HashDataAsync(ReadOnlyMemory<byte> key, Stream source, Memory<byte> destination, ReadOnlyMemory<byte> customizationString = default, CancellationToken cancellationToken = default);

  /// <summary>Call `KmacXof128.Verify(key, source, hash, customizationString)` to obtain a `bool` value.</summary>
  public static bool Verify(byte[] key, byte[] source, byte[] hash, byte[] customizationString = default);

  /// <summary>Call `KmacXof128.Verify(key, source, hash, customizationString)` to obtain a `bool` value.</summary>
  public static bool Verify(byte[] key, Stream source, byte[] hash, byte[] customizationString = default);

  /// <summary>Call `KmacXof128.Verify(key, source, hash, customizationString)` to obtain a `bool` value.</summary>
  public static bool Verify(ReadOnlySpan<byte> key, Stream source, ReadOnlySpan<byte> hash, ReadOnlySpan<byte> customizationString = default);

  /// <summary>Call `KmacXof128.Verify(key, source, hash, customizationString)` to obtain a `bool` value.</summary>
  public static bool Verify(ReadOnlySpan<byte> key, ReadOnlySpan<byte> source, ReadOnlySpan<byte> hash, ReadOnlySpan<byte> customizationString = default);

  /// <summary>Call `KmacXof128.VerifyAsync(key, source, hash, customizationString, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyAsync(byte[] key, Stream source, byte[] hash, byte[] customizationString = default, CancellationToken cancellationToken = default);

  /// <summary>Call `KmacXof128.VerifyAsync(key, source, hash, customizationString, cancellationToken)` to obtain a `ValueTask&lt;bool&gt;` value.</summary>
  public static ValueTask<bool> VerifyAsync(ReadOnlyMemory<byte> key, Stream source, ReadOnlyMemory<byte> hash, ReadOnlyMemory<byte> customizationString = default, CancellationToken cancellationToken = default);

  /// <summary>Call `VerifyCurrentHash(hash)` to obtain a `bool` value.</summary>
  public bool VerifyCurrentHash(byte[] hash);

  /// <summary>Call `VerifyCurrentHash(hash)` to obtain a `bool` value.</summary>
  public bool VerifyCurrentHash(ReadOnlySpan<byte> hash);

  /// <summary>Call `VerifyHashAndReset(hash)` to obtain a `bool` value.</summary>
  public bool VerifyHashAndReset(byte[] hash);

  /// <summary>Call `VerifyHashAndReset(hash)` to obtain a `bool` value.</summary>
  public bool VerifyHashAndReset(ReadOnlySpan<byte> hash);
}
