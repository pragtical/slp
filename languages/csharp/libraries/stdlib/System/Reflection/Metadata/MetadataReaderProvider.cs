using System.Reflection.Metadata;

/// <summary>Provides a `System.Reflection.Metadata.MetadataReader` for metadata stored in an array of bytes, a memory block, or a stream.</summary>
public class MetadataReaderProvider {

  /// <summary>Disposes all memory allocated by the reader.</summary>
  public void Dispose();

  /// <summary>Creates a metadata provider over an image stored in memory.</summary>
  /// <param name="start">Pointer to the start of the metadata blob.</param>
  /// <param name="size">The size of the metadata blob.</param>
  /// <exception cref="T:System.ArgumentNullException">`start` is `System.IntPtr.Zero`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is negative.</exception>
  /// <returns>The new metadata provider.</returns>
  public static MetadataReaderProvider FromMetadataImage(byte* start, int size);

  /// <summary>Creates a provider over a byte array.</summary>
  /// <param name="image">Metadata image.</param>
  /// <exception cref="T:System.ArgumentNullException">`image` is `null`.</exception>
  /// <returns>The new provider.</returns>
  public static MetadataReaderProvider FromMetadataImage(ImmutableArray<byte> image);

  /// <summary>Creates a provider for a stream of the specified size beginning at its current position.</summary>
  /// <param name="stream">A `System.IO.Stream` instance.</param>
  /// <param name="options">Options specifying how sections of the image are read from the stream.</param>
  /// <param name="size">Size of the metadata blob in the stream. If not specified, the metadata blob is assumed to span to the end of the stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` doesn't support read and seek operations.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Size is negative or extends past the end of the stream.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the stream (only when `System.Reflection.Metadata.MetadataStreamOptions.PrefetchMetadata` is specified).</exception>
  /// <returns>The new provider.</returns>
  public static MetadataReaderProvider FromMetadataStream(Stream stream, MetadataStreamOptions options = 0, int size = 0);

  /// <summary>Creates a portable PDB metadata provider over a blob stored in memory.</summary>
  /// <param name="start">Pointer to the start of the portable PDB blob.</param>
  /// <param name="size">The size of the portable PDB blob.</param>
  /// <exception cref="T:System.ArgumentNullException">`start` is `System.IntPtr.Zero`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is negative.</exception>
  /// <returns>The new portable PDB metadata provider.</returns>
  public static MetadataReaderProvider FromPortablePdbImage(byte* start, int size);

  /// <summary>Creates a portable PDB metadata provider over a byte array.</summary>
  /// <param name="image">A portable PDB image.</param>
  /// <exception cref="T:System.ArgumentNullException">`image` is `null`.</exception>
  /// <returns>The new portable PDB metadata provider .</returns>
  public static MetadataReaderProvider FromPortablePdbImage(ImmutableArray<byte> image);

  /// <summary>Creates a provider for a stream of the specified size beginning at its current position.</summary>
  /// <param name="stream">The stream.</param>
  /// <param name="options">Options specifying how sections of the image are read from the stream.</param>
  /// <param name="size">Size of the metadata blob in the stream. If not specified, the metadata blob is assumed to span to the end of the stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`stream` doesn't support read and seek operations.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Size is negative or extends past the end of the stream.</exception>
  /// <returns>A `System.Reflection.Metadata.MetadataReaderProvider` instance.</returns>
  public static MetadataReaderProvider FromPortablePdbStream(Stream stream, MetadataStreamOptions options = 0, int size = 0);

  /// <summary>Gets a `System.Reflection.Metadata.MetadataReader` from a `System.Reflection.Metadata.MetadataReaderProvider`.</summary>
  /// <param name="options">A bitwise combination of the enumeration values that represent the configuration when reading the metadata.</param>
  /// <param name="utf8Decoder">The encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">The encoding of `utf8Decoder` is not `System.Text.UTF8Encoding`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is big-endian.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Provider has been disposed.</exception>
  /// <returns>A `System.Reflection.Metadata.MetadataReader` instance.</returns>
  public MetadataReader GetMetadataReader(MetadataReaderOptions options = 1, MetadataStringDecoder utf8Decoder = default);
}
