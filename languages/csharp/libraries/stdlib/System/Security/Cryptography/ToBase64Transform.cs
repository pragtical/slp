using System.Security.Cryptography;

/// <summary>Converts a `System.Security.Cryptography.CryptoStream` to base 64.</summary>
public class ToBase64Transform {

  /// <summary>Gets a value indicating whether the current transform can be reused.</summary>
  /// <returns>Always `true`.</returns>
  public bool CanReuseTransform { get; }

  /// <summary>Gets a value that indicates whether multiple blocks can be transformed.</summary>
  /// <returns>`true` if multiple blocks can be transformed; otherwise, `false`.</returns>
  public bool CanTransformMultipleBlocks { get; }

  /// <summary>Gets the input block size.</summary>
  /// <returns>The size of the input data blocks in bytes.</returns>
  public int InputBlockSize { get; }

  /// <summary>Gets the output block size.</summary>
  /// <returns>The size of the output data blocks in bytes.</returns>
  public int OutputBlockSize { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.ToBase64Transform` class.</summary>
  public ToBase64Transform();

  /// <summary>Releases all resources used by the `System.Security.Cryptography.ToBase64Transform`.</summary>
  public void Clear();

  /// <summary>Releases all resources used by the current instance of the `System.Security.Cryptography.ToBase64Transform` class.</summary>
  public void Dispose();

  /// <summary>Converts the specified region of the input byte array to base 64 and copies the result to the specified region of the output byte array.</summary>
  /// <param name="inputBuffer">The input to compute to base 64.</param>
  /// <param name="inputOffset">The offset into the input byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the input byte array to use as data.</param>
  /// <param name="outputBuffer">The output to which to write the result.</param>
  /// <param name="outputOffset">The offset into the output byte array from which to begin writing data.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current `System.Security.Cryptography.ToBase64Transform` object has already been disposed.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The data size is not valid.</exception>
  /// <exception cref="T:System.ArgumentException">The `inputOffset` parameter contains an invalid offset length. -or- The `inputCount` parameter contains an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `inputBuffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `inputCount` parameter requires a non-negative number and less than or equal to the length of `inputBuffer`.</exception>
  /// <returns>The number of bytes written.</returns>
  public int TransformBlock(byte[] inputBuffer, int inputOffset, int inputCount, byte[] outputBuffer, int outputOffset);

  /// <summary>Converts the specified region of the specified byte array to base 64.</summary>
  /// <param name="inputBuffer">The input to convert to base 64.</param>
  /// <param name="inputOffset">The offset into the byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the byte array to use as data.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current `System.Security.Cryptography.ToBase64Transform` object has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The `inputOffset` parameter contains an invalid offset length. -or- The `inputCount` parameter contains an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `inputBuffer` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `inputCount` parameter requires a non-negative number and less than or equal to the length of `inputBuffer`.</exception>
  /// <returns>The computed base 64 conversion.</returns>
  public byte[] TransformFinalBlock(byte[] inputBuffer, int inputOffset, int inputCount);
}
