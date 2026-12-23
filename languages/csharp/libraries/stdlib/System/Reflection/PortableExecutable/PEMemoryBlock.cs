using System.Reflection.PortableExecutable;

/// <summary>Represents a block of memory in the Portable Executable (PE) image.</summary>
public struct PEMemoryBlock {

  /// <summary>Gets the length of the block.</summary>
  /// <returns>The length of the block.</returns>
  public int Length { get; }

  /// <summary>Gets a pointer to the first byte of the block.</summary>
  /// <returns>A pointer to the first byte of the block.</returns>
  public byte* Pointer { get; }

  /// <summary>Reads the contents of the entire block into an array.</summary>
  /// <returns>An immutable byte array.</returns>
  public ImmutableArray<byte> GetContent();

  /// <summary>Reads the contents of a part of the block into an array.</summary>
  /// <param name="start">The starting position in the block.</param>
  /// <param name="length">The number of bytes to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified range is not contained within the block.</exception>
  /// <returns>An immutable array of bytes.</returns>
  public ImmutableArray<byte> GetContent(int start, int length);

  /// <summary>Creates a `System.Reflection.Metadata.BlobReader` for a blob spanning the entire block.</summary>
  /// <returns>A reader for a blob spanning the entire block.</returns>
  public BlobReader GetReader();

  /// <summary>Creates a `System.Reflection.Metadata.BlobReader` for a blob spanning a part of the block.</summary>
  /// <param name="start">The starting position in the block.</param>
  /// <param name="length">The number of bytes in the portion of the block.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified range is not contained within the block.</exception>
  /// <returns>A reader for a blob spanning a portion of the block.</returns>
  public BlobReader GetReader(int start, int length);
}
