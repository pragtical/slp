using System.Reflection.Metadata;

/// <summary>Use `PEReaderExtensions` from `System.Reflection.Metadata.PEReaderExtensions`.</summary>
public class PEReaderExtensions {

  /// <summary>Gets a `System.Reflection.Metadata.MetadataReader` from a `System.Reflection.PortableExecutable.PEReader`.</summary>
  /// <param name="peReader">The current `System.Reflection.PortableExecutable.PEReader` instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`peReader` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is big-endian.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <returns>A metadata reader.</returns>
  public static MetadataReader GetMetadataReader(PEReader peReader);

  /// <summary>Gets a metadata reader with the specified metadata reading configuration from a `System.Reflection.PortableExecutable.PEReader`.</summary>
  /// <param name="peReader">The current `System.Reflection.PortableExecutable.PEReader` instance.</param>
  /// <param name="options">An enumeration value indicating the metadata reading configuration.</param>
  /// <exception cref="T:System.ArgumentNullException">`peReader` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is big-endian.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <returns>A metadata reader with the specified metadata reading configuration.</returns>
  public static MetadataReader GetMetadataReader(PEReader peReader, MetadataReaderOptions options);

  /// <summary>Gets a metadata reader with the specified metadata reading configuration and encoding configuration from a `System.Reflection.PortableExecutable.PEReader`.</summary>
  /// <param name="peReader">The current `System.Reflection.PortableExecutable.PEReader` instance.</param>
  /// <param name="options">An enumeration value indicating the metadata reading configuration.</param>
  /// <param name="utf8Decoder">A metadata string decoder with the encoding configuration.</param>
  /// <exception cref="T:System.ArgumentNullException">`peReader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The encoding of `utf8Decoder` is not `System.Text.UTF8Encoding`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is big-endian.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <returns>&gt;A metadata reader with the specified metadata reading configuration and encoding configuration.</returns>
  public static MetadataReader GetMetadataReader(PEReader peReader, MetadataReaderOptions options, MetadataStringDecoder utf8Decoder);

  /// <summary>Returns a body block of a method with the specified Relative Virtual Address (RVA).</summary>
  /// <param name="peReader">The current `System.Reflection.PortableExecutable.PEReader` instance.</param>
  /// <param name="relativeVirtualAddress">The Relative Virtual Address (RVA).</param>
  /// <exception cref="T:System.ArgumentNullException">`peReader` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">The body is not found in the metadata or is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The section where the method is stored is not available.</exception>
  /// <exception cref="T:System.IO.IOException">IO error occurred while reading from the underlying stream.</exception>
  /// <returns>A method block body instance.</returns>
  public static MethodBodyBlock GetMethodBody(PEReader peReader, int relativeVirtualAddress);
}
