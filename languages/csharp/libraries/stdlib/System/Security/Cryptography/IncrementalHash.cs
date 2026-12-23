using System.Security.Cryptography;

/// <summary>Provides support for computing a hash or HMAC value incrementally across several segments.</summary>
public class IncrementalHash {

  /// <summary>Get the name of the algorithm being performed.</summary>
  /// <returns>The name of the algorithm being performed.</returns>
  public HashAlgorithmName AlgorithmName { get; }

  /// <summary>Gets the output size of this hash or HMAC algorithm, in bytes.</summary>
  /// <returns>The output size of this hash or HMAC algorithm, in bytes.</returns>
  public int HashLengthInBytes { get; }

  /// <summary>Append the entire contents of `data` to the data already processed in the hash or HMAC.</summary>
  /// <param name="data">The data to process.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void AppendData(byte[] data);

  /// <summary>Append `count` bytes of `data`, starting at `offset`, to the data already processed in the hash or HMAC.</summary>
  /// <param name="data">The data to process.</param>
  /// <param name="offset">The offset into the byte array from which to begin using data.</param>
  /// <param name="count">The number of bytes in the array to use as data.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is out of range. This parameter requires a non-negative number less than the `System.Array.Length` value of `data`.</exception>
  /// <exception cref="T:System.ArgumentException">`count` is greater than `data`.`System.Array.Length` - `offset`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void AppendData(byte[] data, int offset, int count);

  /// <summary>Appends the specified data to the data already processed in the hash or Hash-based Message Authentication Code (HMAC).</summary>
  /// <param name="data">The data to process.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Security.Cryptography.IncrementalHash` object has already been disposed.</exception>
  public void AppendData(ReadOnlySpan<byte> data);

  /// <summary>Creates a new instance of `System.Security.Cryptography.IncrementalHash` with the existing appended data preserved.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error has occurred during the operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>A clone of the current instance.</returns>
  public IncrementalHash Clone();

  /// <summary>Create an `System.Security.Cryptography.IncrementalHash` for the algorithm specified by `hashAlgorithm`.</summary>
  /// <param name="hashAlgorithm">The name of the hash algorithm to perform.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null`, or the empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known hash algorithm.</exception>
  /// <returns>An `System.Security.Cryptography.IncrementalHash` instance ready to compute the hash algorithm specified by `hashAlgorithm`.</returns>
  public static IncrementalHash CreateHash(HashAlgorithmName hashAlgorithm);

  /// <summary>Create an `System.Security.Cryptography.IncrementalHash` for the Hash-based Message Authentication Code (HMAC) algorithm utilizing the hash algorithm specified by `hashAlgorithm`, and a key specified by `key`.</summary>
  /// <param name="hashAlgorithm">The name of the hash algorithm to perform within the HMAC.</param>
  /// <param name="key">The secret key for the HMAC. The key can be any length, but a key longer than the output size of the hash algorithm specified by `hashAlgorithm` will be hashed (using the algorithm specified by `hashAlgorithm`) to derive a correctly-sized key. Therefore, the recommended size of the secret key is the output size of the hash specified by `hashAlgorithm`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null`, or the empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known hash algorithm.</exception>
  /// <returns>An `System.Security.Cryptography.IncrementalHash` instance ready to compute the hash algorithm specified by `hashAlgorithm`.</returns>
  public static IncrementalHash CreateHMAC(HashAlgorithmName hashAlgorithm, byte[] key);

  /// <summary>Create an `System.Security.Cryptography.IncrementalHash` for the Hash-based Message Authentication Code (HMAC) algorithm utilizing the hash algorithm specified by `hashAlgorithm`, and a key specified by `key`.</summary>
  /// <param name="hashAlgorithm">The name of the hash algorithm to perform within the HMAC.</param>
  /// <param name="key">The secret key for the HMAC.</param>
  /// <exception cref="T:System.ArgumentException">`hashAlgorithm`.`System.Security.Cryptography.HashAlgorithmName.Name` is `null` or the empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`hashAlgorithm` is not a known hash algorithm.</exception>
  /// <returns>A hash instance to compute the hash algorithm specified by `hashAlgorithm`.</returns>
  public static IncrementalHash CreateHMAC(HashAlgorithmName hashAlgorithm, ReadOnlySpan<byte> key);

  /// <summary>Release all resources used by the current instance of the `System.Security.Cryptography.IncrementalHash` class.</summary>
  public void Dispose();

  /// <summary>Retrieves the hash or Hash-based Message Authentication Code (HMAC) for the data accumulated from prior calls to the `System.Security.Cryptography.IncrementalHash.AppendData(System.ReadOnlySpan{System.Byte})` methods, without resetting the object to its initial state.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash or HMAC.</returns>
  public byte[] GetCurrentHash();

  /// <summary>Retrieves the hash or Hash-based Message Authentication Code (HMAC) for the data accumulated from prior calls to the `System.Security.Cryptography.IncrementalHash.AppendData(System.ReadOnlySpan{System.Byte})` methods, without resetting the object to its initial state.</summary>
  /// <param name="destination">The buffer to receive the hash or HMAC value.</param>
  /// <exception cref="T:System.ArgumentException">`destination` has a `System.Span.Length` value less than `System.Security.Cryptography.IncrementalHash.HashLengthInBytes`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int GetCurrentHash(Span<byte> destination);

  /// <summary>Retrieve the hash or HMAC for the data accumulated from prior calls to `System.Security.Cryptography.IncrementalHash.AppendData(System.Byte[])`, and return to the state the object was in at construction.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash or HMAC.</returns>
  public byte[] GetHashAndReset();

  /// <summary>Retrieves the hash or Hash-based Message Authentication Code (HMAC) for the data accumulated from prior calls to the `System.Security.Cryptography.IncrementalHash.AppendData(System.ReadOnlySpan{System.Byte})` methods, and resets the object to its initial state.</summary>
  /// <param name="destination">The buffer to receive the hash or HMAC value.</param>
  /// <exception cref="T:System.ArgumentException">`destination` has a `System.Span.Length` value less than `System.Security.Cryptography.IncrementalHash.HashLengthInBytes`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int GetHashAndReset(Span<byte> destination);

  /// <summary>Attempts to retrieve the hash or Hash-based Message Authentication Code (HMAC) for the data accumulated from prior calls to the `System.Security.Cryptography.IncrementalHash.AppendData(System.ReadOnlySpan{System.Byte})` methods, without resetting the object to its initial state.</summary>
  /// <param name="destination">The buffer to receive the hash or HMAC value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>`true` if `destination` is long enough to receive the hash or HMAC value; otherwise, `false`.</returns>
  public bool TryGetCurrentHash(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to finalize the hash computation after the last data is processed by the hash algorithm.</summary>
  /// <param name="destination">The buffer to receive the hash or Hash-Based Message Authentication Code (HMAC) value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Security.Cryptography.IncrementalHash` object has already been disposed.</exception>
  /// <returns>`true` if `destination` is long enough to receive the hash or HMAC value; otherwise, `false`.</returns>
  public bool TryGetHashAndReset(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `VerifyCurrentHash(hash)` to obtain a `bool` value.</summary>
  public bool VerifyCurrentHash(byte[] hash);

  /// <summary>Call `VerifyCurrentHash(hash)` to obtain a `bool` value.</summary>
  public bool VerifyCurrentHash(ReadOnlySpan<byte> hash);

  /// <summary>Call `VerifyHashAndReset(hash)` to obtain a `bool` value.</summary>
  public bool VerifyHashAndReset(byte[] hash);

  /// <summary>Call `VerifyHashAndReset(hash)` to obtain a `bool` value.</summary>
  public bool VerifyHashAndReset(ReadOnlySpan<byte> hash);
}
