using System.Reflection.Metadata;

/// <summary>Use `MetadataReaderOptions` from `System.Reflection.Metadata.MetadataReaderOptions`.</summary>
public enum MetadataReaderOptions {

  /// <summary>All options are disabled.</summary>
  None,

  /// <summary>Windows Runtime projections are enabled (on by default).</summary>
  ApplyWindowsRuntimeProjections,

  /// <summary>The options that are used when a `System.Reflection.Metadata.MetadataReader` is obtained via an overload that does not take a `System.Reflection.Metadata.MetadataReaderOptions` argument.</summary>
  Default,
}
