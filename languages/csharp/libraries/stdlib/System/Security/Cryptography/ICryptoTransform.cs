using System.Security.Cryptography;

/// <summary>Defines the basic operations of cryptographic transformations.</summary>
public interface ICryptoTransform {

  /// <summary>Gets a value indicating whether the current transform can be reused.</summary>
  /// <returns>`true` if the current transform can be reused; otherwise, `false`.</returns>
  public bool CanReuseTransform { get; }

  /// <summary>Gets a value indicating whether multiple blocks can be transformed.</summary>
  /// <returns>`true` if multiple blocks can be transformed; otherwise, `false`.</returns>
  public bool CanTransformMultipleBlocks { get; }

  /// <summary>Gets the input block size.</summary>
  /// <returns>The size of the input data blocks in bytes.</returns>
  public int InputBlockSize { get; }

  /// <summary>Gets the output block size.</summary>
  /// <returns>The size of the output data blocks in bytes.</returns>
  public int OutputBlockSize { get; }

  /// <summary>Transforms the specified region of the input byte array and copies the resulting transform to the specified region of the output byte array.</summary>
  /// <param name="inputBuffer">The input for which to compute the transform.</param>
  /// <param name="inputOffset">The offset into the input byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the input byte array to use as data.</param>
  /// <param name="outputBuffer">The output to which to write the transform.</param>
  /// <param name="outputOffset">The offset into the output byte array from which to begin writing data.</param>
  /// <returns>The number of bytes written.</returns>
  public int TransformBlock(byte[] inputBuffer, int inputOffset, int inputCount, byte[] outputBuffer, int outputOffset);

  /// <summary>Transforms the specified region of the specified byte array.</summary>
  /// <param name="inputBuffer">The input for which to compute the transform.</param>
  /// <param name="inputOffset">The offset into the byte array from which to begin using data.</param>
  /// <param name="inputCount">The number of bytes in the byte array to use as data.</param>
  /// <returns>The computed transform.</returns>
  public byte[] TransformFinalBlock(byte[] inputBuffer, int inputOffset, int inputCount);
}
