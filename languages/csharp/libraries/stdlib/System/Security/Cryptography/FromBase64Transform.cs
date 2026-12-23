using System.Security.Cryptography;

/// <summary>Converts a `System.Security.Cryptography.CryptoStream` from base 64.</summary>
public class FromBase64Transform {

  /// <summary>Gets a value indicating whether the current transform can be reused.</summary>
  /// <returns>Always `true`.</returns>
  public bool CanReuseTransform { get; }

  /// <summary>Gets a value that indicates whether multiple blocks can be transformed.</summary>
  /// <returns>A value that indicates whether multiple blocks can be transformed.</returns>
  public bool CanTransformMultipleBlocks { get; }

  /// <summary>Gets the input block size.</summary>
  /// <returns>The size of the input data blocks in bytes.</returns>
  public int InputBlockSize { get; }

  /// <summary>Gets the output block size.</summary>
  /// <returns>The size of the output data blocks in bytes.</returns>
  public int OutputBlockSize { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.FromBase64Transform` class.</summary>
  public FromBase64Transform();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.FromBase64Transform` class with the specified transformation mode.</summary>
  /// <param name="whitespaces">One of the `System.Security.Cryptography.FromBase64Transform` values.</param>
  public FromBase64Transform(FromBase64TransformMode whitespaces);

  /// <summary>Releases all resources used by the `System.Security.Cryptography.FromBase64Transform`.</summary>
  public void Clear();

  /// <summary>Releases all resources used by the current instance of the `System.Security.Cryptography.FromBase64Transform` class.</summary>
  public void Dispose();

  /// <summary>Converts the specified region of the input byte array from base 64 and copies the result to the specified region of the output byte array.</summary>
  /// <param name="inputBuffer">The input to compute from base 64.</param>
  /// <param name="inputOffset">The offset into the input byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the input byte array to use as data.</param>
  /// <param name="outputBuffer">The output to which to write the result.</param>
  /// <param name="outputOffset">The offset into the output byte array from which to begin writing data.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current `System.Security.Cryptography.FromBase64Transform` object has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">`inputCount` uses an invalid value. -or- `inputBuffer` has an invalid offset length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inputOffset` is out of range. This parameter requires a non-negative number.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputBuffer` is `null`.</exception>
  /// <returns>The number of bytes written.</returns>
  public int TransformBlock(byte[] inputBuffer, int inputOffset, int inputCount, byte[] outputBuffer, int outputOffset);

  /// <summary>Converts the specified region of the specified byte array from base 64.</summary>
  /// <param name="inputBuffer">The input to convert from base 64.</param>
  /// <param name="inputOffset">The offset into the byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the byte array to use as data.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current `System.Security.Cryptography.FromBase64Transform` object has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">`inputBuffer` has an invalid offset length. -or- `inputCount` has an invalid value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inputOffset` is out of range. This parameter requires a non-negative number.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputBuffer` is `null`.</exception>
  /// <returns>The computed conversion.</returns>
  public byte[] TransformFinalBlock(byte[] inputBuffer, int inputOffset, int inputCount);
}
