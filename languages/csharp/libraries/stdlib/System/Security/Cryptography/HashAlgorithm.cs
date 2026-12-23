using System.Security.Cryptography;

/// <summary>Represents the base class from which all implementations of cryptographic hash algorithms must derive.</summary>
public class HashAlgorithm {

  /// <summary>Gets a value indicating whether the current transform can be reused.</summary>
  /// <returns>Always `true`.</returns>
  public bool CanReuseTransform { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether multiple blocks can be transformed.</summary>
  /// <returns>`true` if multiple blocks can be transformed; otherwise, `false`.</returns>
  public bool CanTransformMultipleBlocks { get; }

  /// <summary>Gets the value of the computed hash code.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicUnexpectedOperationException">`System.Security.Cryptography.HashAlgorithm.HashValue` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The current value of the computed hash code.</returns>
  public byte[] Hash { get; }

  /// <summary>Gets the size, in bits, of the computed hash code.</summary>
  /// <returns>The size, in bits, of the computed hash code.</returns>
  public int HashSize { get; }

  /// <summary>When overridden in a derived class, gets the input block size.</summary>
  /// <returns>The input block size.</returns>
  public int InputBlockSize { get; }

  /// <summary>When overridden in a derived class, gets the output block size.</summary>
  /// <returns>The output block size.</returns>
  public int OutputBlockSize { get; }

  /// <summary>Releases all resources used by the `System.Security.Cryptography.HashAlgorithm` class.</summary>
  public void Clear();

  /// <summary>Computes the hash value for the specified byte array.</summary>
  /// <param name="buffer">The input to compute the hash code for.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash code.</returns>
  public byte[] ComputeHash(byte[] buffer);

  /// <summary>Computes the hash value for the specified region of the specified byte array.</summary>
  /// <param name="buffer">The input to compute the hash code for.</param>
  /// <param name="offset">The offset into the byte array from which to begin using data.</param>
  /// <param name="count">The number of bytes in the array to use as data.</param>
  /// <exception cref="T:System.ArgumentException">`count` is an invalid value. -or- `buffer` length is invalid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is out of range. This parameter requires a non-negative number.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash code.</returns>
  public byte[] ComputeHash(byte[] buffer, int offset, int count);

  /// <summary>Computes the hash value for the specified `System.IO.Stream` object.</summary>
  /// <param name="inputStream">The input to compute the hash code for.</param>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The computed hash code.</returns>
  public byte[] ComputeHash(Stream inputStream);

  /// <summary>Asynchronously computes the hash value for the specified `System.IO.Stream` object.</summary>
  /// <param name="inputStream">The input to compute the hash code for.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous compute hash operation and wraps the computed hash code.</returns>
  public Task<byte[]> ComputeHashAsync(Stream inputStream, CancellationToken cancellationToken = default);

  /// <summary>Creates an instance of the default implementation of a hash algorithm.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core 2.0 - 3.1 and .NET 5 and later: In all cases.</exception>
  /// <returns>A new `System.Security.Cryptography.SHA1CryptoServiceProvider` instance, unless the default settings have been changed using the .</returns>
  public static HashAlgorithm Create();

  /// <summary>Creates an instance of the specified implementation of a hash algorithm.</summary>
  /// <param name="hashName">The hash algorithm implementation to use. The following table shows the valid values for the `hashName` parameter and the algorithms they map to. ``` Parameter value`` Implements```` SHA```System.Security.Cryptography.SHA1CryptoServiceProvider````` SHA1```System.Security.Cryptography.SHA1CryptoServiceProvider````` System.Security.Cryptography.SHA1```System.Security.Cryptography.SHA1CryptoServiceProvider````` System.Security.Cryptography.HashAlgorithm```System.Security.Cryptography.SHA1CryptoServiceProvider````` MD5```System.Security.Cryptography.MD5CryptoServiceProvider````` System.Security.Cryptography.MD5```System.Security.Cryptography.MD5CryptoServiceProvider````` SHA256```System.Security.Cryptography.SHA256Managed````` SHA-256```System.Security.Cryptography.SHA256Managed````` System.Security.Cryptography.SHA256```System.Security.Cryptography.SHA256Managed````` SHA384```System.Security.Cryptography.SHA384Managed````` SHA-384```System.Security.Cryptography.SHA384Managed````` System.Security.Cryptography.SHA384```System.Security.Cryptography.SHA384Managed````` SHA512```System.Security.Cryptography.SHA512Managed````` SHA-512```System.Security.Cryptography.SHA512Managed````` System.Security.Cryptography.SHA512```System.Security.Cryptography.SHA512Managed````</param>
  /// <returns>A new instance of the specified hash algorithm, or `null` if `hashName` is not a valid hash algorithm.</returns>
  public static HashAlgorithm Create(string hashName);

  /// <summary>Releases all resources used by the current instance of the `System.Security.Cryptography.HashAlgorithm` class.</summary>
  public void Dispose();

  /// <summary>Resets the hash algorithm to its initial state.</summary>
  public void Initialize();

  /// <summary>Computes the hash value for the specified region of the input byte array and copies the specified region of the input byte array to the specified region of the output byte array.</summary>
  /// <param name="inputBuffer">The input to compute the hash code for.</param>
  /// <param name="inputOffset">The offset into the input byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the input byte array to use as data.</param>
  /// <param name="outputBuffer">A copy of the part of the input array used to compute the hash code.</param>
  /// <param name="outputOffset">The offset into the output byte array from which to begin writing data.</param>
  /// <exception cref="T:System.ArgumentException">`inputCount` uses an invalid value. -or- `inputBuffer` has an invalid length.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputBuffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inputOffset` is out of range. This parameter requires a non-negative number.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The number of bytes written.</returns>
  public int TransformBlock(byte[] inputBuffer, int inputOffset, int inputCount, byte[] outputBuffer, int outputOffset);

  /// <summary>Computes the hash value for the specified region of the specified byte array.</summary>
  /// <param name="inputBuffer">The input to compute the hash code for.</param>
  /// <param name="inputOffset">The offset into the byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the byte array to use as data.</param>
  /// <exception cref="T:System.ArgumentException">`inputCount` uses an invalid value. -or- `inputBuffer` has an invalid offset length.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputBuffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inputOffset` is out of range. This parameter requires a non-negative number.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>An array that is a copy of the part of the input that is hashed.</returns>
  public byte[] TransformFinalBlock(byte[] inputBuffer, int inputOffset, int inputCount);

  /// <summary>Attempts to compute the hash value for the specified byte array.</summary>
  /// <param name="source">The input to compute the hash code for.</param>
  /// <param name="destination">The buffer to receive the hash value.</param>
  /// <param name="bytesWritten">When this method returns, contains the total number of bytes written into `destination`. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `destination` is long enough to receive the hash value; otherwise, `false`.</returns>
  public bool TryComputeHash(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);
}
