using System.Reflection.Metadata;

/// <summary>Use `MetadataStreamOptions` from `System.Reflection.Metadata.MetadataStreamOptions`.</summary>
public enum MetadataStreamOptions {

  /// <summary>By default, the stream is disposed when `System.Reflection.Metadata.MetadataReaderProvider` is disposed and sections of the PE image are read lazily.</summary>
  Default,

  /// <summary>Keeps the stream open when the `System.Reflection.Metadata.MetadataReaderProvider` is disposed.</summary>
  LeaveOpen,

  /// <summary>Reads PDB metadata into memory right away. The underlying file may be closed and even deleted after the `System.Reflection.Metadata.MetadataReaderProvider` is constructed. `System.Reflection.Metadata.MetadataReaderProvider` closes the stream automatically by the time the constructor returns unless `System.Reflection.Metadata.MetadataStreamOptions.LeaveOpen` is specified.</summary>
  PrefetchMetadata,
}
