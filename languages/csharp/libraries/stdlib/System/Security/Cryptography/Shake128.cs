using System.Security.Cryptography;

/// <summary>Computes the SHAKE128 hash for the input data.</summary>
public class Shake128 {

  /// <summary>Gets a value that indicates whether the algorithm is supported on the current platform.</summary>
  /// <returns>`true` if the algorithm is supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Shake128` class.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  public Shake128();

  /// <summary>Appends the specified data to the data already processed in the hash.</summary>
  /// <param name="data">The data to process.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void AppendData(byte[] data);

  /// <summary>Appends the specified data to the data already processed in the hash.</summary>
  /// <param name="data">The data to process.</param>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void AppendData(ReadOnlySpan<byte> data);

  /// <summary>Creates a new instance of `System.Security.Cryptography.Shake128` with the existing appended data preserved.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is being read from and cannot be cloned.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>A clone of the current instance.</returns>
  public Shake128 Clone();

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
  public void Dispose();

  /// <summary>Retrieves the hash for the data accumulated from prior calls to the `AppendData` methods, without resetting the object to its initial state.</summary>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash.</returns>
  public byte[] GetCurrentHash(int outputLength);

  /// <summary>Fills the buffer with the hash for the data accumulated from prior calls to the `AppendData` methods, without resetting the object to its initial state.</summary>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void GetCurrentHash(Span<byte> destination);

  /// <summary>Retrieves the hash for the data accumulated from prior calls to the `AppendData` methods, and resets the object to its initial state.</summary>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash.</returns>
  public byte[] GetHashAndReset(int outputLength);

  /// <summary>Fills the buffer with the hash for the data accumulated from prior calls to the `AppendData` methods, and resets the object to its initial state.</summary>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void GetHashAndReset(Span<byte> destination);

  /// <summary>Computes the hash of data using the SHAKE128 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(byte[] source, int outputLength);

  /// <summary>Computes the hash of a stream using the SHAKE128 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(Stream source, int outputLength);

  /// <summary>Computes the hash of a stream using the SHAKE128 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  public static void HashData(Stream source, Span<byte> destination);

  /// <summary>Computes the hash of data using the SHAKE128 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  /// <returns>The hash of the data.</returns>
  public static byte[] HashData(ReadOnlySpan<byte> source, int outputLength);

  /// <summary>Computes the hash of data using the SHAKE128 algorithm.</summary>
  /// <param name="source">The data to hash.</param>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  public static void HashData(ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Asynchronously computes the hash of a stream using the SHAKE128 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that completes with the computed hash.</returns>
  public static ValueTask<byte[]> HashDataAsync(Stream source, int outputLength, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously computes the hash of a stream using the SHAKE128 algorithm.</summary>
  /// <param name="source">The stream to hash.</param>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` does not support reading.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support SHAKE128. Callers can use the `System.Security.Cryptography.Shake128.IsSupported` property to determine if the platform supports SHAKE128.</exception>
  /// <returns>A `System.Threading.Tasks.ValueTask` that represents the asynchronous operation.</returns>
  public static ValueTask HashDataAsync(Stream source, Memory<byte> destination, CancellationToken cancellationToken = default);

  /// <summary>Retrieves the hash for the data accumulated from prior calls to the `AppendData` methods without resetting the object to its initial state and allowing additional calls to continue retrieving the hash.</summary>
  /// <param name="outputLength">The size of the hash to produce.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`outputLength` is negative.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support multiple reads of the hash. `System.Security.Cryptography.Shake128.GetHashAndReset(System.Int32)` can be used to perform a single operation.</exception>
  /// <returns>The computed hash.</returns>
  public byte[] Read(int outputLength);

  /// <summary>Fills the buffer with the hash for the data accumulated from prior calls to the `AppendData` methods without resetting the object to its initial state and allowing additional calls to continue retrieving the hash.</summary>
  /// <param name="destination">The buffer to fill with the hash.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The platform does not support multiple reads of the hash. `System.Security.Cryptography.Shake128.GetHashAndReset(System.Span{System.Byte})` can be used to perform a single operation.</exception>
  public void Read(Span<byte> destination);

  /// <summary>Resets the instance back to its initial state.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void Reset();
}
