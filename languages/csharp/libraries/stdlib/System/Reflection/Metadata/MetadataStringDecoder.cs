using System.Reflection.Metadata;

/// <summary>Provides the `System.Reflection.Metadata.MetadataReader` with a custom mechanism for decoding byte sequences in metadata that represent text.</summary>
public class MetadataStringDecoder {

  /// <summary>Gets the default decoder used by `System.Reflection.Metadata.MetadataReader` to decode UTF-8 when no decoder is provided to the constructor.</summary>
  /// <returns>The default decoder used by `System.Reflection.Metadata.MetadataReader` to decode UTF-8.</returns>
  public static MetadataStringDecoder DefaultUTF8 { get; }

  /// <summary>Gets the encoding used by this instance.</summary>
  /// <returns>The encoding used by this instance.</returns>
  public Encoding Encoding { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.MetadataStringDecoder` class using the given encoding.</summary>
  /// <param name="encoding">The encoding to use.</param>
  public MetadataStringDecoder(Encoding encoding);

  /// <summary>Obtains strings for byte sequences in metadata. Override this to cache strings if required. Otherwise, it is implemented by forwarding straight to `System.Reflection.Metadata.MetadataStringDecoder.Encoding` and every call will allocate a new string.</summary>
  /// <param name="bytes">Pointer to bytes to decode.</param>
  /// <param name="byteCount">Number of bytes to decode.</param>
  /// <returns>The decoded string.</returns>
  public string GetString(byte* bytes, int byteCount);
}
